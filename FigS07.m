% FigS07: Ice drift versus SAR
% Original: Script/Budget/WindsVSSAR.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
% Original script follows.

% close all; clear; clc;
% 
% SARPath = 'G:\SAR\DTU-GLO-SEAICE_DRIFT-SOUTH-L4-NRT-OBS\';
% 
% SARSavePath = 'G:\SAR\Daily(ERA5Grid)\';
% 
% Time = datetime('2018-04-01') : datetime('2022-10-31');
% MMDD = str2double(string(datestr(Time, 'mmdd')));
% Time = Time(MMDD >= 0401 & MMDD <= 1031);
% Time = reshape(Time, 214, 5);
% 
% ERA5Path = 'G:\ERA5Data\';
% ERA5Lon = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-20160111.nc'], 'longitude');
% ERA5Lat = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-20160111.nc'], 'latitude');
% [ERA5Lon, ERA5Lat] = meshgrid(ERA5Lon, ERA5Lat');
% ERA5Lon = double(ERA5Lon');
% ERA5Lat = double(ERA5Lat');
% 
% load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
%     'PolynyaFrequency', 'DEEPLon', 'DEEPLat');
% ERA5Lon2 = ERA5Lon;
% ERA5Lat2 = ERA5Lat;
% ERA5Lon2(ERA5Lon2 < 0) = ERA5Lon2(ERA5Lon2 < 0) + 360;
% PolynyaFrequency = griddata(DEEPLon, DEEPLat, PolynyaFrequency, ERA5Lon2, ERA5Lat2);
% PolynyaFrequency = PolynyaFrequency > 0.05;
% clear ERA5Lon2 ERA5Lat2
% 
% for i = 1 : size(Time, 2)
%     for j = 1 : size(Time, 1)
%         disp(datestr(Time(j, i), 'yyyymmdd'))
%         %%
%         FileName = dir([SARPath, num2str(year(Time(j, i))), '\', ...
%             '*-', datestr(Time(j, i), 'yyyymmdd'), '*.nc']);
%         SARUDaily = nan(size(ERA5Lon));
%         SARVDaily = nan(size(ERA5Lon));
%         for k = 1 : length(FileName)
%             %%
%             Lon = ncread([SARPath, num2str(year(Time(j, i))), '\', FileName(k).name], 'lon');
%             Lat = ncread([SARPath, num2str(year(Time(j, i))), '\', FileName(k).name], 'lat');
%             Lon = Lon(Lon < 1000);
%             Lat = Lat(Lat < 1000);
%             Lon = double(Lon);
%             Lat = double(Lat);
%             
%             ERA5Masktemp = ERA5Lon < max(Lon, [], 'all') & ERA5Lon > min(Lon, [], 'all') & ...
%                 ERA5Lat < max(Lat, [], 'all') & ERA5Lat > min(Lat, [], 'all');
%             ERA5Masktemp = ERA5Masktemp & PolynyaFrequency;
%             
%             if ~any(ERA5Masktemp, 'all')
%                 continue
%             end
%             
%             ERA5Lontemp = ERA5Lon(ERA5Masktemp);
%             ERA5Lattemp = ERA5Lat(ERA5Masktemp);
%             
%             %%
%             SARdX = ncread([SARPath, num2str(year(Time(j, i))), '\', FileName(k).name], 'dX');
%             SARdY = ncread([SARPath, num2str(year(Time(j, i))), '\', FileName(k).name], 'dY');
%             SARdX = SARdX(SARdX < 1000);
%             SARdY = SARdY(SARdY < 1000);
%             SARdX = double(SARdX);
%             SARdY = double(SARdY);
%             
%             SARdX = griddata(Lon, Lat, SARdX, ERA5Lontemp, ERA5Lattemp);
%             SARdY = griddata(Lon, Lat, SARdY, ERA5Lontemp, ERA5Lattemp);
%             
%             SARUtemp = SARdX .* cosd(ERA5Lontemp) - SARdY .* sind(ERA5Lattemp);
%             SARVtemp = SARdX .* sind(ERA5Lontemp) + SARdY .* cosd(ERA5Lattemp);
%             
%             %%
%             SARUDaily(ERA5Masktemp) = nanmean([SARUDaily(ERA5Masktemp), SARUtemp], 2);
%             SARVDaily(ERA5Masktemp) = nanmean([SARVDaily(ERA5Masktemp), SARVtemp], 2);
%         end
%         
%         %%
%         SaveNC([SARSavePath, datestr(Time(j, i), 'yyyymmdd'), '.nc'], SARUDaily, SARVDaily);
%     end
% end

%%
close all; clear; clc;

SARPath = 'G:\DTU_SAR_ice_drift\';

Time = datetime('2016-04-01') : datetime('2022-10-31');
MMDD = str2double(string(datestr(Time, 'mmdd')));
Time = Time(MMDD >= 0401 & MMDD <= 1031);
Time = reshape(Time, 214, 7);

FileName = dir([SARPath, '*_*.nc']);
SARLon = ncread([SARPath, FileName(1).name], 'lon');
SARLat = ncread([SARPath, FileName(1).name], 'lat');
SARLon(SARLon > 1000) = NaN;
SARLat(SARLat > 1000) = NaN;
SARLon = double(SARLon);
SARLat = double(SARLat);
SARLon(SARLon < 0) = SARLon(SARLon < 0) + 360;

ERA5Path = 'G:\ERA5Data\';
ERA5Lon = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-20160111.nc'], 'longitude');
ERA5Lat = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-20160111.nc'], 'latitude');
[ERA5Lon, ERA5Lat] = meshgrid(ERA5Lon, ERA5Lat');
ERA5Lon = double(ERA5Lon');
ERA5Lat = double(ERA5Lat');
ERA5Lon(ERA5Lon < 0) = ERA5Lon(ERA5Lon < 0) + 360;
ERA5Lon = ERA5Lon([721 : end, 1 : 720], :);
ERA5Lat = ERA5Lat([721 : end, 1 : 720], :);

LandMask = ncread('C:\Users\13098\Documents\冰间湖扩张\ERA5LandMask.nc', 'lsm');
LandMask = LandMask([721 : end, 1 : 720], :, 1);
LandMask = interp2(ERA5Lon', ERA5Lat', double(LandMask)', SARLon, SARLat);
LandMask = LandMask(:, :, 1) > 0;

%%
ERA5U10Mean = zeros(size(SARLon));
ERA5V10Mean = zeros(size(SARLon));
SARUMean = zeros(size(SARLon));
SARVMean = zeros(size(SARLon));
ERA5Count = zeros(size(SARLon));
SARCount = zeros(size(SARLon));
for i = 1 : size(Time, 2)
    for j = 1 : size(Time, 1)
        disp(datestr(Time(j, i), 'yyyymmdd'))
        %%
        FileName = dir([SARPath, '*_', datestr(Time(j, i), 'yyyymmdd'), '000000*.nc']);
        if isempty(FileName)
            continue
        end
        SARdX = nan(size(SARLon, 1), size(SARLon, 2), length(FileName));
        SARdY = nan(size(SARLon, 1), size(SARLon, 2), length(FileName));
        for k = 1 : length(FileName)
            SARdXtemp = ncread([SARPath, FileName(k).name], 'dX_mean');
            SARdYtemp = ncread([SARPath, FileName(k).name], 'dY_mean');
            SARdXtemp(SARdXtemp > 1000) = NaN;
            SARdYtemp(SARdYtemp > 1000) = NaN;
            SARdX(:, :, k) = double(SARdXtemp);
            SARdY(:, :, k) = double(SARdYtemp);
        end
        SARdXDaily = nanmean(SARdX, 3);
        SARdYDaily = nanmean(SARdY, 3);
        
        [SARdXDaily, SARdYDaily] = AdjustDTUIceDrift(Time(j, i), SARdXDaily, SARdYDaily);
        
        theta = -SARLon - 90 + 45;
        SARUDaily = cosd(theta) .* SARdXDaily + sind(theta) .* SARdYDaily;
        SARVDaily = -sind(theta) .* SARdXDaily + cosd(theta) .* SARdYDaily;
        
        SARUDaily(LandMask) = NaN;
        SARVDaily(LandMask) = NaN;
        
        %%
        ERA5U10temp = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-', ...
            datestr(Time(j, i), 'yyyymmdd'), '.nc'], ...
            'u10');
        ERA5U10temp = mean(ERA5U10temp, 3);
        ERA5U10temp = ERA5U10temp([721 : end, 1 : 720], :);
        
        ERA5V10temp = ncread([ERA5Path, 'ERA5-SignalLevel-TPDUShortWaveCloud-', ...
            datestr(Time(j, i), 'yyyymmdd'), '.nc'], ...
            'v10');
        ERA5V10temp = mean(ERA5V10temp, 3);
        ERA5V10temp = ERA5V10temp([721 : end, 1 : 720], :);
        
        
        ERA5U10 = (ERA5U10temp .* cosd(30) - ERA5V10temp .* sind(30)) .* 0.025;
        ERA5V10 = (ERA5U10temp .* sind(30) + ERA5V10temp .* cosd(30)) .* 0.025;
        ERA5U10 = ERA5U10temp ./1e3 .* 24 .* 3600;
        ERA5V10 = ERA5V10temp ./1e3 .* 24 .* 3600;
        
        %%
        
        ERA5U10 = interp2(ERA5Lon', ERA5Lat', ERA5U10', SARLon, SARLat);
        ERA5V10 = interp2(ERA5Lon', ERA5Lat', ERA5V10', SARLon, SARLat);
        
        ERA5U10(isnan(SARUDaily)) = NaN;
        ERA5V10(isnan(SARUDaily)) = NaN;
        
        ERA5U10 = conv2(ERA5U10, ones(3) ./ 9, 'same');
        ERA5V10 = conv2(ERA5V10, ones(3) ./ 9, 'same');
        
        SARUDaily = conv2(SARUDaily, ones(3) ./ 9, 'same');
        SARVDaily = conv2(SARVDaily, ones(3) ./ 9, 'same');
        
        
        %%
        ERA5Count = ERA5Count + double(isnan(SARVDaily));
        SARCount = SARCount + double(isnan(SARVDaily));
        
        ERA5U10(isnan(SARVDaily)) = 0;
        ERA5V10(isnan(SARVDaily)) = 0;
        SARUDaily(isnan(SARVDaily)) = 0;
        SARVDaily(isnan(SARVDaily)) = 0;
        
        ERA5U10Mean = ERA5U10Mean + ERA5U10;
        ERA5V10Mean = ERA5V10Mean + ERA5V10;
        SARUMean = SARUMean + SARUDaily;
        SARVMean = SARVMean + SARVDaily;
        
    end
end
ERA5U10Mean = ERA5U10Mean ./ ERA5Count;
ERA5V10Mean = ERA5V10Mean ./ ERA5Count;
SARUMean = SARUMean ./ SARCount;
SARVMean = SARVMean ./ SARCount;

% figure
% subplot(2, 2, 1)
% binscatter(cat(1, ERA5U10Yearly{:}), cat(1, SARUYearly{:}));
% hold on
% h = plot([-100, 100], [-100, 100], 'k');
% set(gca, 'XLim', [-20, 20], 'YLim', [-20, 20], 'CLim', [0, 1e4], ...
%     'PlotBoxAspectRatio', [1, 1, 1], 'TickDir', 'Out')
% xlabel('SAR')
% ylabel('ERA5')
% 
% subplot(2, 2, 2)
% binscatter(cat(1, ERA5V10Yearly{:}), cat(1, SARVYearly{:}));
% hold on
% h = plot([-100, 100], [-100, 100], 'k');
% set(gca, 'XLim', [-20, 20], 'YLim', [-20, 20], 'CLim', [0, 1e4], ...
%     'PlotBoxAspectRatio', [1, 1, 1], 'TickDir', 'Out')
% xlabel('SAR')
% ylabel('ERA5')

figure

subplot(2, 2, 1)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
hold on
ERA5U10Mean2 = nanconv(ERA5U10Mean, ones(20) ./ 400);
ERA5V10Mean2 = nanconv(ERA5V10Mean, ones(20) ./ 400);
ERA5U10Mean2(401, 401) = 1;
ERA5V10Mean2(401, 401) = 0;
h = m_quiverSparse(SARLon, SARLat, ERA5U10Mean2, 20, ERA5V10Mean2, 20);
set(h, 'Color', 'k', 'AutoScaleFactor', 3.5, 'ShowArrowHead', 'off');
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)

subplot(2, 2, 2)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
hold on
SARUMean2 = nanconv(SARUMean, ones(20) ./ 400);
SARVMean2 = nanconv(SARVMean, ones(20) ./ 400);
SARUMean2(401, 401) = 1;
SARVMean2(401, 401) = 0;
h = m_quiverSparse(SARLon, SARLat, SARUMean2, 20, SARVMean2, 20);
set(h, 'Color', 'k', 'AutoScaleFactor', 3.5, 'ShowArrowHead', 'off');
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
hold on
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)

m_AdjudgeTickLabel('all')

PrintEPS

%%
function SaveNC(FileFullName, U, V)
try
    nccreate(FileFullName, 'x', ...
        'Datatype', 'int16', ...
        'Dimensions', {'x', size(U, 1)});
end
try
    nccreate(FileFullName, 'y', ...
        'Datatype', 'int16', ...
        'Dimensions', {'y', size(U, 2)});
end
try
    nccreate(FileFullName, 'U', ...
        'Dimensions', {'x', size(U, 1), 'y', size(U, 2)}, ...
        'Datatype', 'double', ...
        'FillValue', -999, ...
        'DeflateLevel', 5);
end
try
    nccreate(FileFullName, 'V', ...
        'Dimensions', {'x', size(U, 1), 'y', size(U, 2)}, ...
        'Datatype', 'double', ...
        'FillValue', -999, ...
        'DeflateLevel', 5);
end

ncwrite(FileFullName, 'x', 1 : size(U, 1));
ncwrite(FileFullName, 'y', 1 : size(U, 2));
ncwrite(FileFullName, 'U', U);
ncwrite(FileFullName, 'V', V);
end

function [IceDriftu2, IceDriftv2] = AdjustDTUIceDrift(Time, IceDriftu, IceDriftv)
if Time <= datetime('2017-08-21')
    IceDriftu2 = -IceDriftu .* 10;
    IceDriftv2 = -IceDriftv .* 10;
elseif Time < datetime('2018-01-01')
    IceDriftu2 = -IceDriftu;
    IceDriftv2 = -IceDriftv;
elseif Time >= datetime('2018-01-01')
    IceDriftu2 = IceDriftv;
    IceDriftv2 = -IceDriftu;
else
    IceDriftu2 = IceDriftu;
    IceDriftv2 = IceDriftv;
end
end