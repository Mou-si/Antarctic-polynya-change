% FigS16: Wind product evaluation
% Original: Script/ERA5WindsEvaluate.m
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

%%
WindSpeed = reshape(WindSpeed, 214, 20, size(WindSpeed, 2));
WindDir = reshape(WindDir, 214, 20, size(WindDir, 2));
WindSpeed = squeeze(nanmean(WindSpeed, 1));
WindDir = squeeze(nanmean(WindDir, 1));
AWSU = -sind(WindDir) .* WindSpeed;
AWSV = -cosd(WindDir) .* WindSpeed;

%%
Year = 2003 : 2022;
[AWSUTrend, AWSUTrendp, AWSULoc] = CalTrend(Year, AWSU, AWSLoc);
[AWSVTrend, AWSVTrendp, AWSVLoc] = CalTrend(Year, AWSV, AWSLoc);
AWSTrendp = min(AWSUTrendp, AWSVTrendp);

%%
ERA5 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3.mat', ...
    'ERA5Lon', 'ERA5Lat', 'U10Yearly', 'V10Yearly');
ERA5Lon = ERA5.ERA5Lon;
ERA5Lat = ERA5.ERA5Lat;
% ERAU10Yearly = ERA5.U10Yearly;
% ERAV10Yearly = ERA5.V10Yearly;
% [ERAU10YearlyTrend, ERAU10YearlyTrendp] = CalTrend2(ERAU10Yearly);
% [ERAV10YearlyTrend, ERAV10YearlyTrendp] = CalTrend2(ERAV10Yearly);

%%
figure
subplot(2, 2, 1)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 36)
% h = m_quiverSparse(ERA5Lon, ERA5Lat, ...
%     ERAU10YearlyTrend .* 700, 20, ERAV10YearlyTrend .* 700, 10);
% set(h, 'Color', 'k', 'AutoScale', 'off');
% h = m_contourf(ERA5Lon, ERA5Lat, ETRA5T2mYearlyTrendp, [0, 0.05]);
hold on
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'none');
hold on
% h = m_quiver(AWSLoc(AWSTrendp > 0.05, 1), AWSLoc(AWSTrendp > 0.05, 2), ...
%     AWSUTrend(AWSTrendp > 0.05) .* 800, AWSVTrend(AWSTrendp > 0.05) .* 800);
% set(h, 'Color', 'k', 'AutoScale', 'off');
% hold on
% h = m_quiver(AWSLoc(AWSTrendp < 0.05, 1), AWSLoc(AWSTrendp < 0.05, 2), ...
%     AWSUTrend(AWSTrendp < 0.05) .* 800, AWSVTrend(AWSTrendp < 0.05) .* 800);
% set(h, 'Color', 'k', 'AutoScale', 'off');
m_grid('XaxisLocation', 'top', 'fontsize', 9, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'ytick', [], 'xtick', [], 'box', 'off')

%%
Path = 'G:\NOAA_NCEI_Blended_Seawinds\';
BSLon = ncread('G:\NOAA_NCEI_Blended_Seawinds\NBSv02_wind_daily_20040915.nc', 'lon');
BSLat = ncread('G:\NOAA_NCEI_Blended_Seawinds\NBSv02_wind_daily_20040915.nc', 'lat');
[BSLon, BSLat] = meshgrid(BSLon, BSLat);
BSLat = double(BSLat');
BSLon = double(BSLon');
BSLon = BSLon(:, 1 : 240);
BSLat = BSLat(:, 1 : 240);

Time = datetime('2003-01-01') : datetime('2022-12-31');
Time(Time2MMDD(Time) < 0401 | Time2MMDD(Time) > 1031) = [];
Time = reshape(Time, 214, []);

for i = 1 : size(Time, 2)
    BSUtemp = zeros(size(BSLon));
    BSVtemp = zeros(size(BSLon));
    for j = 1 : size(Time, 1)
        disp(['BS ', datestr(Time(j, i), 'yyyymmdd')])
        BSU = ncread([Path, 'NBSv02_wind_daily_', datestr(Time(j, i), 'yyyymmdd'), '.nc'], 'u_wind', ...
            [1, 1, 1, 1], [Inf, 240, 1, 1]);
        BSV = ncread([Path, 'NBSv02_wind_daily_', datestr(Time(j, i), 'yyyymmdd'), '.nc'], 'v_wind', ...
            [1, 1, 1, 1], [Inf, 240, 1, 1]);
        BSUtemp = BSUtemp + BSU;
        BSVtemp = BSVtemp + BSV;
    end
    BSUYearly(:, :, i) = BSUtemp ./ 214;
    BSVYearly(:, :, i) = BSVtemp ./ 214;
end
[BSUYearlyTrend, BSUYearlyTrendp] = CalTrend2(BSUYearly);
[BSVYearlyTrend, BSVYearlyTrendp] = CalTrend2(BSVYearly);

%%
subplot(2, 2, 2)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 36)
h = m_quiverSparse(BSLon, BSLat, ...
    BSUYearlyTrend .* 700, 20, BSVYearlyTrend .* 700, 10);
set(h, 'Color', 'k', 'AutoScale', 'off');
% h = m_contourf(ERA5Lon, ERA5Lat, ETRA5T2mYearlyTrendp, [0, 0.05]);
hold on
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'none');
hold on
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'ytick', [], 'xtick', [], 'box', 'off')

%%
JRA55 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3JRA.mat', ...
    'ERA5Lon', 'ERA5Lat', 'U10Yearly', 'V10Yearly');
JRALon = JRA55.ERA5Lon;
JRALat = JRA55.ERA5Lat;
JRAU10Yearly = JRA55.U10Yearly;
JRAV10Yearly = JRA55.V10Yearly;
[JRAU10YearlyTrend, JRAU10YearlyTrendp] = CalTrend2(JRAU10Yearly);
[JRAV10YearlyTrend, JRAV10YearlyTrendp] = CalTrend2(JRAV10Yearly);

%%
subplot(2, 2, 3)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 36)
h = m_quiverSparse(JRALon, JRALat, ...
    JRAU10YearlyTrend .* 700, 4, JRAV10YearlyTrend .* 700, 2);
set(h, 'Color', 'k', 'AutoScale', 'off');
% h = m_contourf(ERA5Lon, ERA5Lat, ETRA5T2mYearlyTrendp, [0, 0.05]);
hold on
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'none');
hold on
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
    temp = sqrt(ERAU10Yearly(:, :, i) .^ 2 + ERAV10Yearly(:, :, i) .^ 2);
    ERA5CoastalUV(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    ERA5CoastalUV(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

CoastalMask = griddata(DEEPLon, DEEPLat, PolynyaFrequencyMaskS, JRALon, JRALat);
CoastalMask = CoastalMask > 0.5;
clear RegionMask2
for i = 1 : 2
    RegionMask2(:, :, i) = griddata(DEEPLon, DEEPLat, RegionMask(:, :, i), JRALon, JRALat);
end
RegionMask2 = RegionMask2 > 0.5;
for i = 1 : 20
    temp = sqrt(JRAU10Yearly(:, :, i) .^ 2 + JRAV10Yearly(:, :, i) .^ 2);
    JRACoastalUV(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    JRACoastalUV(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

CoastalMask = griddata(DEEPLon, DEEPLat, PolynyaFrequencyMaskS, BSLon, BSLat);
CoastalMask = CoastalMask > 0.5;
clear RegionMask2
for i = 1 : 2
    RegionMask2(:, :, i) = griddata(DEEPLon, DEEPLat, RegionMask(:, :, i), BSLon, BSLat);
end
RegionMask2 = RegionMask2 > 0.5;
for i = 1 : 20
    temp = sqrt(BSUYearly(:, :, i) .^ 2 + BSVYearly(:, :, i) .^ 2);
    BSCoastalUV(i, 1) = nanmean(temp(CoastalMask & RegionMask2(:, :, 1)));
    BSCoastalUV(i, 2) = nanmean(temp(CoastalMask & RegionMask2(:, :, 2)));
end

subplot(4, 2, 6)
h = plot(2003 : 2022, ERA5CoastalUV(:, 1) - nanmean(ERA5CoastalUV(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, BSCoastalUV(:, 1) - nanmean(BSCoastalUV(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, JRACoastalUV(:, 1) - nanmean(JRACoastalUV(:, 1)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
title('West Antarctica')
ylabel('anomaly T2m (k)')
set(gca, 'XLim', [2002, 2023])

subplot(4, 2, 8)
h = plot(2003 : 2022, ERA5CoastalUV(:, 2) - nanmean(ERA5CoastalUV(:, 2)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, BSCoastalUV(:, 2) - nanmean(BSCoastalUV(:, 2)));
set(h, 'LineWidth', 1, 'Marker', '.', 'MarkerSize', 10)
hold on
h = plot(2003 : 2022, JRACoastalUV(:, 2) - nanmean(JRACoastalUV(:, 2)));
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