% FigS12: Temperature evaluation
% Original: Script/ERA5TemperatureEvaluate.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3JRA.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
% Original script follows.

close all; clear; clc;

AWSLoc = shaperead('G:\AntAWS\Shp\267AWS.shp');
Path = 'G:\AntAWS\Daily_25%\Daily_25%\';

Time = datetime('2003-01-01') : datetime('2022-12-31');
MMDD = str2double(string(datestr(Time, 'mmdd')));
Time = Time(MMDD >= 0401 & MMDD <= 1031);
T2m = nan(length(Time), length(AWSLoc));
WindSpeed = nan(length(Time), length(AWSLoc));
WindDir = nan(length(Time), length(AWSLoc));
warning off
for i = 1 : length(AWSLoc)
    try
        data = readtable([Path, AWSLoc(i).zhandian, '_day.csv'], ...
            'TreatAsEmpty', 'NA');
    catch
        disp([AWSLoc(i).zhandian, '   miss'])
        continue
    end
    data = data(data.Year >= 2003 & data.Year <= 2022 & data.Month >= 4 & data.Month <= 10, :);
    dataTime = datetime(data.Year, data.Month, data.Day);
    [dataTime, UniqueData, ~] = unique(dataTime);
    data = data(UniqueData, :);
    T2m(ismember(Time, dataTime), i) = table2array(data(:, 4));
    WindSpeed(ismember(Time, dataTime), i) = table2array(data(:, 8));
    WindDir(ismember(Time, dataTime), i) = table2array(data(:, 10));
end
warning on
AWSLoc = [AWSLoc.lon; AWSLoc.lat]';
AWSLoc(AWSLoc(:, 1) < 0, 1) = AWSLoc(AWSLoc(:, 1) < 0, 1) + 360;

%%
DEEPPath = 'G:\DEEP-AAShare\SIC60_6.25km_20d\';
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));
DEEPtemp = ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\DEEP_s6250_AMSR_SIC_20030401_v1.0.nc', 'Map');
LandMask = isnan(DEEPtemp);
LandMask = ~LandMask;
LandMask = imdilate(LandMask, ones(round(100 ./ 6.25) .* 2 + 1));
% AWSLoc(:, 3) = griddata(DEEPLon, DEEPLat, double(LandMask), AWSLoc(:, 1), AWSLoc(:, 2));
% T2m = T2m(:, AWSLoc(:, 3) > 0.5);
% WindSpeed = WindSpeed(:, AWSLoc(:, 3) > 0.5);
% WindDir = WindDir(:, AWSLoc(:, 3) > 0.5);
% AWSLoc = AWSLoc(AWSLoc(:, 3) > 0.5, 1 : 2);

%%
T2m = reshape(T2m, 214, 20, size(T2m, 2));
WindSpeed = reshape(WindSpeed, 214, 20, size(WindSpeed, 2));
WindDir = reshape(WindDir, 214, 20, size(WindDir, 2));
T2m = squeeze(nanmean(T2m, 1));
WindSpeed = squeeze(nanmean(WindSpeed, 1));
WindDir = squeeze(nanmean(WindDir, 1));

%%
Year = 2003 : 2022;
[T2mTrend, T2mTrendp, T2mLoc] = CalTrend(Year, T2m, AWSLoc);
[WindSpeedTrend, WindSpeedTrendp, WindSpeedLoc] = CalTrend(Year, WindSpeed, AWSLoc);
[WindDirTrend, WindDirTrendp, WindDirLoc] = CalTrend(Year, WindDir, AWSLoc);

%%
ERA5 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3.mat', ...
    'ERA5Lon', 'ERA5Lat', 'T2mYearly');
ERA5Lon = ERA5.ERA5Lon;
ERA5Lat = ERA5.ERA5Lat;
ERAT2mYearly = ERA5.T2mYearly;
Year = 2003 : 2022;
ERA5T2mYearlyTrend = nan(size(ERAT2mYearly, 1), size(ERAT2mYearly, 2));
ETRA5T2mYearlyTrendp = nan(size(ERAT2mYearly, 1), size(ERAT2mYearly, 2));
for i = 1 : size(ERAT2mYearly, 1)
    for j = 1 : size(ERAT2mYearly, 2)
        if any(isnan(squeeze(ERAT2mYearly(i, j, :))))
            continue
        end
        p = polyfit(Year, squeeze(ERAT2mYearly(i, j, :)), 1);
        ERA5T2mYearlyTrend(i, j) = p(1);
        [~, p] = corrcoef(Year, squeeze(ERAT2mYearly(i, j, :)));
        ETRA5T2mYearlyTrendp(i, j) = p(2);
    end
end

%%
figure
subplot(2, 2, 1)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
% h = m_pcolor(ERA5Lon, ERA5Lat, ERA5T2mYearlyTrend);
% set(h, 'LineStyle', 'None');
% h = m_contourf(ERA5Lon, ERA5Lat, ETRA5T2mYearlyTrendp, [0, 0.05]);
set(gca, 'CLim', [-0.5, 0.5])
hold on
m_gshhs_h('Color', 'k', 'LineWidth', 1);
hold on
h = m_scatter(T2mLoc(T2mTrendp > 0.05, 1), T2mLoc(T2mTrendp > 0.05, 2), ...
    ones(sum(T2mTrendp > 0.05), 1) .* 20, T2mTrend(T2mTrendp > 0.05), ...
    'fill');
set(h, 'MarkerEdgeColor', [0.7, 0.7, 0.7], 'LineWidth', 1)
colormap(bwr)
colorbar('southoutside')
Keep0White;
hold on
h = m_scatter(T2mLoc(T2mTrendp < 0.05, 1), T2mLoc(T2mTrendp < 0.05, 2), ...
    ones(sum(T2mTrendp < 0.05), 1) .* 20, T2mTrend(T2mTrendp < 0.05), ...
    'fill');
set(h, 'MarkerEdgeColor', 'k', 'LineWidth', 1)
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'ytick', [], 'xtick', [], 'box', 'off')

%%
% Time_NOAA = ncread( ...
%     'G:\ReconstructedAntarcticSAT\NOAAGlobalTemp_v5.1.0_gridded_s185001_e202312_c20240108T150239.nc', ...
%     'time');
% Lon_NOAA = ncread( ...
%     'G:\ReconstructedAntarcticSAT\NOAAGlobalTemp_v5.1.0_gridded_s185001_e202312_c20240108T150239.nc', ...
%     'lon');
% Lat_NOAA  = ncread( ...
%     'G:\ReconstructedAntarcticSAT\NOAAGlobalTemp_v5.1.0_gridded_s185001_e202312_c20240108T150239.nc', ...
%     'lat');
% Time_NOAA = days(Time_NOAA) + datetime('1800-01-01 00:00:00');
% [Lon_NOAA, Lat_NOAA] = meshgrid(Lon_NOAA, Lat_NOAA);
% Lon_NOAA = Lon_NOAA';
% Lat_NOAA = Lat_NOAA';
% 
% SAT_NOAA = ncread( ...
%     'G:\ReconstructedAntarcticSAT\NOAAGlobalTemp_v5.1.0_gridded_s185001_e202312_c20240108T150239.nc', ...
%     'anom');
% 
% SAT_NOAA = SAT_NOAA(:, :, Time_NOAA < datetime('2023-01-01') & Time_NOAA > datetime('2002-12-31'));
% SAT_NOAA = reshape(SAT_NOAA, size(SAT_NOAA, 1), size(SAT_NOAA, 2), 12, 20);
% SAT_NOAA = SAT_NOAA(:, :, 4 : 10, :);
% SAT_NOAA = squeeze(nanmean(SAT_NOAA, 3));
% 
% [SAT_NOAATrend, SAT_NOAATrendp] = CalTrend2(SAT_NOAA);

%%
Time_Berkeley = ncread( ...
    'G:\ReconstructedAntarcticSAT\Land_and_Ocean_LatLong1.nc', ...
    'time');
Lon_Berkeley = ncread( ...
    'G:\ReconstructedAntarcticSAT\Land_and_Ocean_LatLong1.nc', ...
    'longitude');
Lat_Berkeley = ncread( ...
    'G:\ReconstructedAntarcticSAT\Land_and_Ocean_LatLong1.nc', ...
    'latitude');
[Lon_Berkeley, Lat_Berkeley] = meshgrid(Lon_Berkeley, Lat_Berkeley);
Lon_Berkeley = Lon_Berkeley';
Lat_Berkeley = Lat_Berkeley';

SAT_Berkeley = ncread( ...
    'G:\ReconstructedAntarcticSAT\Land_and_Ocean_LatLong1.nc', ...
    'temperature');

SAT_Berkeley = SAT_Berkeley(:, :, Time_Berkeley < 2023 & Time_Berkeley >= 2003);
SAT_Berkeley = reshape(SAT_Berkeley, size(SAT_Berkeley, 1), size(SAT_Berkeley, 2), 12, 20);
SAT_Berkeley = SAT_Berkeley(:, :, 4 : 10, :);
SAT_Berkeley = squeeze(nanmean(SAT_Berkeley, 3));

[SAT_BerkeleyTrend, SAT_BerkeleyTrendp] = CalTrend2(SAT_Berkeley);

%%
subplot(2, 2, 2)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
% h = m_pcolor(Lon_Berkeley, Lat_Berkeley, SAT_BerkeleyTrend);
% set(h, 'LineStyle', 'None');
% h = m_contourf(Lon_Berkeley, Lat_Berkeley, SAT_BerkeleyTrendp, [0, 0.05]);
set(gca, 'CLim', [-0.5, 0.5])
hold on
m_gshhs_h('Color', 'k', 'LineWidth', 1);
colormap(bwr)
colorbar('southoutside')
Keep0White;
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'ytick', [], 'xtick', [], 'box', 'off')

%%
Time_MZQ = ncread( ...
    'G:\MZQ_SAT\Antarctic-SAT-1979-2023-daily-1x1-30S-90S.nc', ...
    'time');
Lon_MZQ = ncread( ...
    'G:\MZQ_SAT\Antarctic-SAT-1979-2023-daily-1x1-30S-90S.nc', ...
    'lon');
Lat_MZQ = ncread( ...
    'G:\MZQ_SAT\Antarctic-SAT-1979-2023-daily-1x1-30S-90S.nc', ...
    'lat');
Time_MZQ = days(Time_MZQ) + datetime('1979-01-01 00:00:00');
[Lon_MZQ, Lat_MZQ] = meshgrid(Lon_MZQ, Lat_MZQ);
Lon_MZQ = Lon_MZQ';
Lat_MZQ = Lat_MZQ';

SAT_MZQ = ncread( ...
    'G:\MZQ_SAT\Antarctic-SAT-1979-2023-daily-1x1-30S-90S.nc', ...
    'SAT');

MMDD = str2double(string(datestr(Time_MZQ, 'mmdd')));
SAT_MZQ = SAT_MZQ(:, :, MMDD >= 0401 & MMDD <= 1031);
Time_MZQ = Time_MZQ(MMDD >= 0401 & MMDD <= 1031);
SAT_MZQ = SAT_MZQ(:, :, Time_MZQ < datetime('2023-01-01') & Time_MZQ > datetime('2002-12-31'));
SAT_MZQ = reshape(SAT_MZQ, size(SAT_MZQ, 1), size(SAT_MZQ, 2), 214, 20);
SAT_MZQ = squeeze(nanmean(SAT_MZQ, 3));

[SAT_MZQTrend, SAT_MZQTrendp] = CalTrend2(SAT_MZQ);

%%
JRA55 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3JRA.mat', ...
    'ERA5Lon', 'ERA5Lat', 'T2mYearly');
JRALon = JRA55.ERA5Lon;
JRALat = JRA55.ERA5Lat;
JRAT2mYearly = JRA55.T2mYearly;
Year = 2003 : 2022;
JRAT2mYearlyTrend = nan(size(JRAT2mYearly, 1), size(JRAT2mYearly, 2));
JRAT2mYearlyTrendp = nan(size(JRAT2mYearly, 1), size(JRAT2mYearly, 2));
for i = 1 : size(JRAT2mYearly, 1)
    for j = 1 : size(JRAT2mYearly, 2)
        if any(isnan(squeeze(JRAT2mYearly(i, j, :))))
            continue
        end
        p = polyfit(Year, squeeze(JRAT2mYearly(i, j, :)), 1);
        JRAT2mYearlyTrend(i, j) = p(1);
        [~, p] = corrcoef(Year, squeeze(JRAT2mYearly(i, j, :)));
        JRAT2mYearlyTrendp(i, j) = p(2);
    end
end

subplot(2, 2, 3)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
% h = m_pcolor(JRALon, JRALat, JRAT2mYearlyTrend);
% set(h, 'LineStyle', 'None');
% h = m_contourf(ERA5Lon, ERA5Lat, ETRA5T2mYearlyTrendp, [0, 0.05]);
set(gca, 'CLim', [-0.5, 0.5])
hold on
m_gshhs_h('Color', 'k', 'LineWidth', 1);
hold on
colormap(bwr)
colorbar('southoutside')
Keep0White;
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'ytick', [], 'xtick', [], 'box', 'off')

%%
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
    'PolynyaFrequency')
PolynyaFrequencyMaskS = double(PolynyaFrequency > 0.05);

RegionMask = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask = fliplr(RegionMask)';
RegionMask = double(cat(3, RegionMask == 4 | RegionMask == 5, ...
    RegionMask == 1 | RegionMask == 2 | RegionMask == 3));

CoastalMask = griddata(DEEPLon, DEEPLat, PolynyaFrequencyMaskS, ERA5Lon, ERA5Lat);
CoastalMask = CoastalMask > 0.5;
clear RegionMask2
for i = 1 : 2
    RegionMask2(:, :, i) = griddata(DEEPLon, DEEPLat, RegionMask(:, :, i), ERA5Lon, ERA5Lat);
end
RegionMask2 = RegionMask2 > 0.5;
for i = 1 : 20
    temp = ERAT2mYearly(:, :, i);
    ERA5CoastalT2m(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    ERA5CoastalT2m(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

Lon_Berkeley = double(Lon_Berkeley);
Lat_Berkeley = double(Lat_Berkeley);
CoastalMask = griddata(DEEPLon, DEEPLat, PolynyaFrequencyMaskS, Lon_Berkeley, Lat_Berkeley);
CoastalMask = CoastalMask > 0.5;
clear RegionMask2
for i = 1 : 2
    RegionMask2(:, :, i) = griddata(DEEPLon, DEEPLat, RegionMask(:, :, i), Lon_Berkeley, Lat_Berkeley);
end
RegionMask2 = RegionMask2 > 0.5;
for i = 1 : 20
    temp = SAT_Berkeley(:, :, i);
    SAT_Berkeley_Coastal(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    SAT_Berkeley_Coastal(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

CoastalMask = griddata(DEEPLon, DEEPLat, PolynyaFrequencyMaskS, JRALon, JRALat);
CoastalMask = CoastalMask > 0.5;
clear RegionMask2
for i = 1 : 2
    RegionMask2(:, :, i) = griddata(DEEPLon, DEEPLat, RegionMask(:, :, i), JRALon, JRALat);
end
RegionMask2 = RegionMask2 > 0.5;
for i = 1 : 20
    temp = JRAT2mYearly(:, :, i);
    JRACoastalT2m(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    JRACoastalT2m(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

subplot(4, 2, 6)
h = plot(2003 : 2022, ERA5CoastalT2m(:, 1) - nanmean(ERA5CoastalT2m(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, SAT_Berkeley_Coastal(:, 1) - nanmean(SAT_Berkeley_Coastal(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, JRACoastalT2m(:, 1) - nanmean(JRACoastalT2m(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
title('West Antarctica')
ylabel('anomaly T2m (k)')
set(gca, 'XLim', [2002, 2023])

subplot(4, 2, 8)
h = plot(2003 : 2022, ERA5CoastalT2m(:, 2) - nanmean(ERA5CoastalT2m(:, 2)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, SAT_Berkeley_Coastal(:, 2) - nanmean(SAT_Berkeley_Coastal(:, 2)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, JRACoastalT2m(:, 2) - nanmean(JRACoastalT2m(:, 2)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
title('East Antarctica')
ylabel('anomaly T2m (k)')
set(gca, 'XLim', [2002, 2023])

set(gcf, 'Units', 'centimeters', 'Position', [5, 0, 14, 20])

%%
function [DataTrend, DataTrendp, DataLoc] = CalTrend(Year, Data, DataLoc)
for i = 1 : size(Data, 2)
    Yeartemp = Year;
    T2mtemp = Data(:, i);
    Yeartemp(isnan(T2mtemp)) = [];
    T2mtemp(isnan(T2mtemp)) = [];
    if length(T2mtemp) <= 10
        DataLoc(i, :) = NaN;
        continue
    end
    p = polyfit(Yeartemp, T2mtemp, 1);
    DataTrend(i) = p(1);
    [~, p] = corrcoef(Yeartemp, T2mtemp);
    DataTrendp(i) = p(2);
end
DataTrend(DataTrend == 0) = [];
DataTrendp(DataTrendp == 0) = [];
DataLoc(isnan(DataLoc(:, 1)), :) = [];
end

%%
function [DataTrend, DataTrendp] = CalTrend2(Data)
Year = 2003 : 2022;
for i = 1 : size(Data, 1)
    for j = 1 : size(Data, 2)
        p = polyfit(Year, squeeze(Data(i, j, :)), 1);
        DataTrend(i, j) = p(1);
        x1 = linspace(2003, 2022, 20);
        y1 = polyval(p,x1);
        [~, p] = corrcoef(y1, squeeze(Data(i, j, :)));
        DataTrendp(i, j) = p(2);
    end
end
end