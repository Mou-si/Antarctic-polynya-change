% FigS18: Atmospheric moisture budget
% Original: Script/MoistureAnalysis.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
% Original script follows.

clear; close all; clc;

TimeMo = datetime('2003-01-01') : calmonths(1) : datetime('2022-12-31');
% MMDD = str2double(string(datestr(TimeMo, 'mmdd')));
% TimeMo = TimeMo(MMDD >= 0401 & MMDD <= 1031);
% clear MMDD

ERA5Lon = ncread('G:\ERA5_Energy\ERA5Energy197901.nc', 'longitude');
ERA5Lat = ncread('G:\ERA5_Energy\ERA5Energy197901.nc', 'latitude');
[ERA5Lon, ERA5Lat] = meshgrid(ERA5Lon, ERA5Lat');
ERA5Lon = double(ERA5Lon');
ERA5Lat = double(ERA5Lat');

EvaporationMo = zeros(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
PrecipitationtempMo = zeros(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
tcwMo = zeros(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
vimdfMo = zeros(size(ERA5Lon, 1), size(ERA5Lon, 2), length(TimeMo));
for i = 1 : length(TimeMo)
    Pathtemp = dir(['G:\ERA5moisture\ERA5moisture_', datestr(TimeMo(i), 'yyyymm'), '.nc']);
    Pathtemp = Pathtemp.name;
    Evaporationtemp = ncread(['G:\ERA5moisture\', Pathtemp], 'avg_ie');
    Evaporationtemp = nanmean(Evaporationtemp, 3);
    EvaporationMo(:, :, i) = Evaporationtemp;
    Precipitationtemp = ncread(['G:\ERA5moisture\', Pathtemp], 'avg_tprate');
    Precipitationtemp = nanmean(Precipitationtemp, 3);
    PrecipitationtempMo(:, :, i) = Precipitationtemp;
    vimdftemp = ncread(['G:\ERA5moisture\', Pathtemp], 'avg_vimdf');
    vimdftemp = nanmean(vimdftemp, 3);
    vimdfMo(:, :, i) = vimdftemp;
    
    Pathtemp = dir(['G:\ERA5moisture\ERA5tcw_', datestr(TimeMo(i), 'yyyymm'), '.nc']);
    Pathtemp = Pathtemp.name;
    tcwtemp = ncread(['G:\ERA5moisture\', Pathtemp], 'tcw');
    tcwtemp = nanmean(tcwtemp, 3);
    tcwMo(:, :, i) = tcwtemp;
end

%%
DEEPPath = 'G:\DEEP-AAShare\SIC60_6.25km_20d\';
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
    'PolynyaFrequency')
PolynyaFrequencyMaskS = PolynyaFrequency > 0.05;

RegionMask = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask = fliplr(RegionMask)';
RegionMask = double(cat(3, RegionMask == 4 | RegionMask == 5, ...
    RegionMask == 1 | RegionMask == 2 | RegionMask == 3));

for i = 1 : length(TimeMo)
    temp = EvaporationMo(:, :, i);
    temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
    EvaporationCoastalMo(i) = nanmean(temp(PolynyaFrequencyMaskS));
    EvaporationCoastalMo_Region(i, 1) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 1)));
    EvaporationCoastalMo_Region(i, 2) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 2)));
    
    temp = PrecipitationtempMo(:, :, i);
    temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
    PrecipitationCoastalMo(i) = nanmean(temp(PolynyaFrequencyMaskS));
    PrecipitationCoastalMo_Region(i, 1) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 1)));
    PrecipitationCoastalMo_Region(i, 2) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 2)));
    
    temp = vimdfMo(:, :, i);
    temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
    vimdCoastalMo(i) = nanmean(temp(PolynyaFrequencyMaskS));
    vimdCoastalMo_Region(i, 1) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 1)));
    vimdCoastalMo_Region(i, 2) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 2)));
    
    temp = tcwMo(:, :, i);
    temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
    tcwCoastalMo(i) = nanmean(temp(PolynyaFrequencyMaskS));
    tcwCoastalMo_Region(i, 1) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 1)));
    tcwCoastalMo_Region(i, 2) = nanmean(temp(PolynyaFrequencyMaskS & RegionMask(:, :, 2)));
    
end

%%
figure

subplot(2, 2, 1)
temp = tcwCoastalMo_Region(:, 1);
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = area(2003 : 2022, temp);
set(h, 'LineStyle', 'None', 'FaceColor', [0.6, 0.6, 0.6])
hold on
h = plot(2003 : 2022, temp);
set(h, 'LineStyle', '-', 'LineWidth', 1.5, 'Color', 'k')
set(gca, 'XLim', [2002.5, 2022.5])

subplot(2, 2, 3)
temp = PrecipitationCoastalMo_Region(:, 1) + EvaporationCoastalMo_Region(:, 1);
temp = temp .* eomday(year(TimeMo), month(TimeMo))' .* 3600 .* 24;
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = plot(2003 : 2022, -temp);
set(h, 'LineStyle', '-', 'LineWidth', 1, 'Color', [0.7, 0, 0])
hold on

temp = vimdCoastalMo_Region(:, 1);
temp = temp .* eomday(year(TimeMo), month(TimeMo))' .* 3600 .* 24;
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = plot(2003 : 2022, -temp);
set(h, 'LineStyle', '-', 'LineWidth', 1, 'Color', [0, 0, 0.7])
set(gca, 'XLim', [2002.5, 2022.5])

subplot(2, 2, 2)
temp = tcwCoastalMo_Region(:, 2);
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = area(2003 : 2022, temp);
set(h, 'LineStyle', 'None', 'FaceColor', [0.6, 0.6, 0.6])
hold on
h = plot(2003 : 2022, temp);
set(h, 'LineStyle', '-', 'LineWidth', 1.5, 'Color', 'k')
set(gca, 'XLim', [2002.5, 2022.5])

subplot(2, 2, 4)
temp = PrecipitationCoastalMo_Region(:, 2) + EvaporationCoastalMo_Region(:, 2);
temp = temp .* eomday(year(TimeMo), month(TimeMo))' .* 3600 .* 24;
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = plot(2003 : 2022, -temp);
set(h, 'LineStyle', '-', 'LineWidth', 1, 'Color', [0.7, 0, 0])
hold on

temp = vimdCoastalMo_Region(:, 2);
temp = temp .* eomday(year(TimeMo), month(TimeMo))' .* 3600 .* 24;
temp = reshape(temp, 12, 20);
temp = temp(4 : 10, :);
temp = nanmean(temp, 1) - nanmean(temp, 'all');
h = plot(2003 : 2022, -temp);
set(h, 'LineStyle', '-', 'LineWidth', 1, 'Color', [0, 0, 0.7])
set(gca, 'XLim', [2002.5, 2022.5])