% FigS17: CFRAM temperature contributions; may need other plotting code
% Original: Script/CFRAM/CFRAMAnalysis.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
% Original script follows.

%%
close all; clear; clc;

Path = 'G:\CFRAM\';

ERA5Lon = ncread([Path, 'cfram-result-monthly-2003-017.nc'], 'lon');
ERA5Lat = ncread([Path, 'cfram-result-monthly-2003-017.nc'], 'lat');
[ERA5Lon, ERA5Lat] = meshgrid(ERA5Lon, ERA5Lat);
ERA5Lon = double(ERA5Lon');
ERA5Lat = double(ERA5Lat');

DEEPPath = 'G:\DEEP-AAShare\SIC60_6.25km_20d\';
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
    'PolynyaFrequency')
PolynyaFrequency = PolynyaFrequency > 0.05;

RegionMask = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask = fliplr(RegionMask)';
RegionMask = double(cat(3, RegionMask == 4 | RegionMask == 5, ...
    RegionMask == 1 | RegionMask == 2 | RegionMask == 3));

for i = 1 : 20
    FileName = dir([Path, 'cfram-result-monthly-', num2str(i + 2002), '*']);
    
    Raw = ncread([Path, FileName.name], 't_partial');
    Raw(:, :, :, [3, 9], :) = [];
    LocalMap(:, :, i) = nanmean(nansum(Raw(:, :, end, end - 2 : end, 4 : 10), 4), 5);
    RadiationMap(:, :, i) = nanmean(nansum(Raw(:, :, end, 1 : 7, 4 : 10), 4), 5);
    ATMMap(:, :, i) = nanmean(nansum(Raw(:, :, end, 8, 4 : 10), 4), 5);
    
    for j = 1 : 11
        temp = nanmean(nansum(Raw(:, :, end, j, 4 : 10), 4), 5);
        temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
        Forcing_Total(i, j) = nanmean(temp(PolynyaFrequency));
        Forcing_Region(i, 1, j) = nanmean(temp(PolynyaFrequency & RegionMask(:, :, 1)));
        Forcing_Region(i, 2, j) = nanmean(temp(PolynyaFrequency & RegionMask(:, :, 2)));
    end
    
    FileName = dir([Path, 't2m-delta-', num2str(i + 2002), '*']);
    
    Raw = ncread([Path, FileName.name], 't2m_warm');
    temp = nanmean(Raw(:, :, 4 : 10), 3);
    temp = interp2(ERA5Lon', ERA5Lat', temp', DEEPLon, DEEPLat);
    at2m_Region(i, 1) = nanmean(temp(PolynyaFrequency & RegionMask(:, :, 1)));
    at2m_Region(i, 2) = nanmean(temp(PolynyaFrequency & RegionMask(:, :, 2)));
    
end

[LocalTrend, LocalTrendp] = CalTrend(LocalMap);
[RadiationTrend, RadiationTrendp] = CalTrend(RadiationMap);
[ATMTrend, ATMTrendp] = CalTrend(ATMMap);

for j = 1 : 11
    b_Total(j, :) = regress(Forcing_Total(:, j), [(1 : 20)', ones(20, 1)]);
    b_Region(j, :, 1) = regress(Forcing_Region(:, 1, j), [(1 : 20)', ones(20, 1)]);
    b_Region(j, :, 2) = regress(Forcing_Region(:, 2, j), [(1 : 20)', ones(20, 1)]);
end
b_All_Total = regress(sum(Forcing_Total, 2), [(1 : 20)', ones(20, 1)]);
b_All_Region(:, 1) = regress(sum(Forcing_Region(:, 1, :), 3), [(1 : 20)', ones(20, 1)]);
b_All_Region(:, 2) = regress(sum(Forcing_Region(:, 2, :), 3), [(1 : 20)', ones(20, 1)]);

figure
h = plot(2003 : 2022, sum(Forcing_Total, 2));
set(h, 'Color', 'k', 'LineWidth', 1.2)
hold on
h = plot(2003 : 2022, sum(Forcing_Total(:, [1, 3 : 4, 5 : 7, 9 : 11]), 2));
hold on
h = plot(2003 : 2022, sum(Forcing_Total(:, 2), 2));
hold on
h = plot(2003 : 2022, sum(Forcing_Total(:, 8), 2));

figure
for k = 1 : 2
subplot(1, 2, k)
h = plot(2003 : 2022, sum(Forcing_Region(:, k, :), 3));
set(h, 'Color', 'k', 'LineWidth', 1.2)
hold on
h = plot(2003 : 2022, sum(Forcing_Region(:, k, [1, 3 : 4, 5 : 7, 9 : 11]), 3));
hold on
h = plot(2003 : 2022, sum(Forcing_Region(:, k, 2), 3));
hold on
h = plot(2003 : 2022, sum(Forcing_Region(:, k, 8), 3));
end

save('C:\Users\13098\Documents\冰间湖扩张\Datatrans\CFRAMAnalysis.mat')

%%
function [DataTrend, DataTrendp] = CalTrend(Data)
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