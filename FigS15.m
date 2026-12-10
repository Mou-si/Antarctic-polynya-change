% FigS15: Summer heat flux and sea ice; may be data processing
% Original: Script/SummerHeatFlux.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   None found by static scan; inspect other input methods.
% Original script follows.

clear; close all; clc;

TimeMo = datetime('2002-11-01') : calmonths(1) : datetime('2022-10-31');
% MMDD = str2double(string(datestr(TimeMo, 'mmdd')));
% TimeMo = TimeMo(MMDD < 0401 | MMDD > 1130);
% clear MMDD

ERA5Lon = ncread('G:\ERA5_Energy\ERA5Energy197901.nc', 'longitude');
ERA5Lat = ncread('G:\ERA5_Energy\ERA5Energy197901.nc', 'latitude');
[ERA5Lon, ERA5Lat] = meshgrid(ERA5Lon, ERA5Lat');
ERA5Lon = double(ERA5Lon');
ERA5Lon2 = ERA5Lon(720 : 721, :);
ERA5Lon(ERA5Lon < 0) = ERA5Lon(ERA5Lon < 0) + 360;
ERA5Lat = double(ERA5Lat');
ERA5Lat2 = ERA5Lat(720 : 721, :);

mslhfMo = nan(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
msnlwrfMo = nan(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
msnswrfMo = nan(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
msshfMo = nan(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
msdswrfMo = nan(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
for i = 1 : length(TimeMo)
    Pathtemp = dir(['G:\ERA5_Energy\ERA5Energy', datestr(TimeMo(i), 'yyyymm'), '.nc']);
    Pathtemp = Pathtemp.name;
    
    mslhftemp = ncread(['G:\ERA5_Energy\', Pathtemp], 'mslhf');
    mslhftemp = nanmean(mslhftemp, 3);
    mslhfMo(:, :, i) = mslhftemp;
    
    msnlwrftemp = ncread(['G:\ERA5_Energy\', Pathtemp], 'msnlwrf');
    msnlwrftemp = nanmean(msnlwrftemp, 3);
    msnlwrfMo(:, :, i) = msnlwrftemp;
    
    msnswrftemp = ncread(['G:\ERA5_Energy\', Pathtemp], 'msnswrf');
    msnswrftemp = nanmean(msnswrftemp, 3);
    msnswrfMo(:, :, i) = msnswrftemp;
    
    msshftemp = ncread(['G:\ERA5_Energy\', Pathtemp], 'msshf');
    msshftemp = nanmean(msshftemp, 3);
    msshfMo(:, :, i) = msshftemp;
    
    msdswrftemp = ncread(['G:\ERA5msdswrf\ERA5msdswrf_', datestr(TimeMo(i), 'yyyymm'), '.nc'], ...
        'avg_sdswrf');
    msdswrftemp = nanmean(msdswrftemp, 3);
    msdswrfMo(:, :, i) = msdswrftemp;
end
mslhfMo = reshape(mslhfMo, size(ERA5Lon, 1), size(ERA5Lon, 2), 12, []);
msnlwrfMo = reshape(msnlwrfMo, size(ERA5Lon, 1), size(ERA5Lon, 2), 12, []);
msnswrfMo = reshape(msnswrfMo, size(ERA5Lon, 1), size(ERA5Lon, 2), 12, []);
msshfMo = reshape(msshfMo, size(ERA5Lon, 1), size(ERA5Lon, 2), 12, []);
msdswrfMo = reshape(msdswrfMo, size(ERA5Lon, 1), size(ERA5Lon, 2), 12, []);

mslhfSummer = squeeze(nanmean(mslhfMo(:, :, 1 : 5, :), 3));
msnlwrfSummer = squeeze(nanmean(msnlwrfMo(:, :, 1 : 5, :), 3));
msnswrfSummer = squeeze(nanmean(msnswrfMo(:, :, 1 : 5, :), 3));
msshfSummer = squeeze(nanmean(msshfMo(:, :, 1 : 5, :), 3));
msdswrfSummer = squeeze(nanmean(msdswrfMo(:, :, 1 : 5, :), 3));

%%
DEEPPath = 'G:\DEEP-AAShare\SIC60_6.25km_20d\';
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLon2 = DEEPLon;
DEEPLon2(DEEPLon2 > 180) = DEEPLon2(DEEPLon2 > 180) - 360;
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));

LandMask = ncread('G:\Antaratica_ASI_SIC_6250\LandMaskAMSR6250.nc', 'LandMask');
LandMask = bwselect(LandMask, 600, 600);
LandMask = double(LandMask);
CoastalWidth = 200;
se = strel('disk', ceil(CoastalWidth / 6.25));
CoastalMask = imdilate(LandMask, se);
LandMask1 = griddata(DEEPLon, DEEPLat, LandMask, ERA5Lon, ERA5Lat);
LandMask2 = griddata(DEEPLon2, DEEPLat, LandMask, ERA5Lon2, ERA5Lat2);
LandMask = LandMask1;
LandMask([1, end], :) = LandMask2([end, 1], :);
LandMask(isnan(LandMask)) = 1;
LandMask = LandMask > 0.5;
CoastalMask1 = griddata(DEEPLon, DEEPLat, CoastalMask, ERA5Lon, ERA5Lat);
CoastalMask2 = griddata(DEEPLon2, DEEPLat, CoastalMask, ERA5Lon2, ERA5Lat2);
CoastalMask = CoastalMask1;
CoastalMask([1, end], :) = CoastalMask2([end, 1], :);
CoastalMask(isnan(CoastalMask)) = 1;
CoastalMask = CoastalMask > 0.5;
clear LandMask1 LandMask2 se

ERA5Area = cdtarea(ERA5Lat, ERA5Lon);
CoastalArea = ERA5Area(ERA5Lat <= -60 & ~LandMask);
for i = 1 : 20
    temp = mslhfSummer(:, :, i) .* ERA5Area;
    temp = temp(ERA5Lat <= -60 & ~LandMask);
    mslhfCoastalSummer(i) = nanmean(temp);
    mslhfCoastalSummer(i) = mslhfCoastalSummer(i) ./ nanmean(CoastalArea);
    temp = msnlwrfSummer(:, :, i) .* ERA5Area;
    temp = temp(ERA5Lat <= -60 & ~LandMask);
    msnlwrfCoastalSummer(i) = nanmean(temp);
    msnlwrfCoastalSummer(i) = msnlwrfCoastalSummer(i) ./ nanmean(CoastalArea);
    temp = msnswrfSummer(:, :, i) .* ERA5Area;
    temp = temp(ERA5Lat <= -60 & ~LandMask);
    msnswrfCoastalSummer(i) = nanmean(temp);
    msnswrfCoastalSummer(i) = msnswrfCoastalSummer(i) ./ nanmean(CoastalArea);
    temp = msshfSummer(:, :, i) .* ERA5Area;
    temp = temp(ERA5Lat <= -60 & ~LandMask);
    msshfCoastalSummer(i) = nanmean(temp);
    msshfCoastalSummer(i) = msshfCoastalSummer(i) ./ nanmean(CoastalArea);
    temp = msdswrfSummer(:, :, i) .* ERA5Area;
    temp = temp(ERA5Lat <= -60 & ~LandMask);
    msdswrfCoastalSummer(i) = nanmean(temp);
    msdswrfCoastalSummer(i) = msdswrfCoastalSummer(i) ./ nanmean(CoastalArea);
end

HeatFluxSummer = ...
    mslhfSummer + msnlwrfSummer + msnswrfSummer + msshfSummer;
HeatFluxCoastalSummer = ...
    mslhfCoastalSummer + msnlwrfCoastalSummer + msnswrfCoastalSummer + msshfCoastalSummer;

for i = 1 : 20
    for j = 1 : 12
        temp = mslhfMo(:, :, j, i) .* ERA5Area;
        temp = temp(ERA5Lat <= -60 & ~LandMask);
        mslhfCoastalMo(j, i) = nanmean(temp);
        mslhfCoastalMo(j, i) = mslhfCoastalMo(j, i) ./ nanmean(CoastalArea);
        temp = msnlwrfMo(:, :, j, i) .* ERA5Area;
        temp = temp(ERA5Lat <= -60 & ~LandMask);
        msnlwrfCoastalMo(j, i) = nanmean(temp);
        msnlwrfCoastalMo(j, i) = msnlwrfCoastalMo(j, i) ./ nanmean(CoastalArea);
        temp = msnswrfMo(:, :, j, i) .* ERA5Area;
        temp = temp(ERA5Lat <= -60 & ~LandMask);
        msnswrfCoastalMo(j, i) = nanmean(temp);
        msnswrfCoastalMo(j, i) = msnswrfCoastalMo(j, i) ./ nanmean(CoastalArea);
        temp = msshfMo(:, :, j, i) .* ERA5Area;
        temp = temp(ERA5Lat <= -60 & ~LandMask);
        msshfCoastalMo(j, i) = nanmean(temp);
        msshfCoastalMo(j, i) = msshfCoastalMo(j, i) ./ nanmean(CoastalArea);
        temp = msdswrfMo(:, :, j, i) .* ERA5Area;
        temp = temp(ERA5Lat <= -60 & ~LandMask);
        msdswrfCoastalMo(j, i) = nanmean(temp);
        msdswrfCoastalMo(j, i) = msdswrfCoastalMo(j, i) ./ nanmean(CoastalArea);
    end
end
HeatFluxCoastalMo = ...
    mslhfCoastalMo + msnlwrfCoastalMo + msnswrfCoastalMo + msshfCoastalMo;

for i = 1 : size(HeatFluxSummer, 1)
    for j = 1 : size(HeatFluxSummer, 2)
        temp = polyfit(1 : 20, squeeze(HeatFluxSummer(i, j, :)), 1);
        HeatFluxSummerTrend(i, j) = temp(1);
        [~, temp] = corrcoef(squeeze(HeatFluxSummer(i, j, :)), 1 : 20);
        HeatFluxSummerTrendp(i, j) = temp(2);
    end
end

%%
Time = datetime('2002-11-01') : datetime('2022-10-31');
MMDD = str2double(string(datestr(Time, 'mmdd')));
Time = Time(MMDD ~= 0229);

RegionMask = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask = fliplr(RegionMask)';
RegionMask = cat(3, RegionMask == 4 | RegionMask == 5, ...
    RegionMask == 1 | RegionMask == 2 | RegionMask == 3);

SIE = nan(length(Time), 1);
SIERegion = nan(length(Time), 2);
for i = 1 : length(Time)
    Pathtemp = dir(['G:\Antaratica_ASI_SIC_6250\*', datestr(Time(i), 'yyyymmdd'), '*']);
    if isempty(Pathtemp)
        continue
    end
    Pathtemp = cat(1, Pathtemp.name);
    SICtemp = hdfread(['G:\Antaratica_ASI_SIC_6250\', Pathtemp], ...
        'ASI Ice Concentration');
    SICtemp = double(SICtemp);
    SICtemp(SICtemp > 100) = NaN;
    SICtemp = SICtemp ./ 100; % [0, 100] -> [0, 1]
    LandMask = isnan(SICtemp);
    SICtemp(LandMask) = 1;
    SICtemp = imfill(SICtemp);
    SICtemp(LandMask) = NaN;
    SICtemp(DEEPLat > -60) = NaN;
    SICtemp = double(SICtemp > 0.15);
    SIE(i) = nansum(SICtemp(:)) .* 6.25 .* 6.25;
    temp = double(SICtemp);
    temp(~RegionMask(:, :, 1)) = NaN;
    SIERegion(i, 1) = nansum(temp(:)) .* 6.25 .* 6.25;
    temp = double(SICtemp);
    temp(~RegionMask(:, :, 2)) = NaN;
    SIERegion(i, 2) = nansum(temp(:)) .* 6.25 .* 6.25;
end
SIE = reshape(SIE, 365, []);
SIERegion = reshape(SIERegion, 365, 20, 2);

YYYYMM = str2double(string(datestr(Time, 'yyyymm')));
YYYYMMUniq = unique(YYYYMM);
for i = 1 : length(YYYYMMUniq)
    SIEMo(i) = nanmean(SIE(YYYYMM == YYYYMMUniq(i)));
end

save('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat')