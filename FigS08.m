% FigS08: SIP sensitivity to integration domain
% Original: Script/PlotsSupplementary/PlotTotalSIPs.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SICBudget_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend2.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SITBudget_winds20.mat
% Original script follows.

clear; close all; clc;

Year = 2003 : 2022;

% NOTE: Build coastal mask.
%% Land and coastal zone
Land = ncread(['G:\DEEP-AAShare\SIC60_6.25km_20d\', ...
    'DEEP_s6250_AMSR_SIC_20030401_v1.0.nc'], 'Map');
Land = all(isnan(Land), 3);
Land = bwselect(Land, 650, 650);

se = strel('disk', 8);
CoastalZone50 = imdilate(Land, se) & ~Land;
se = strel('disk', 16);
CoastalZone100 = imdilate(Land, se) & ~Land;

% NOTE: Load polynya extent.
%% Polynya maximum extent
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
    'PolynyaFrequency');

CoastalZonePolynya1 = PolynyaFrequency >= 0.05;
CoastalZonePolynya1(isnan(PolynyaFrequency)) = false;
CoastalZonePolynya1 = CoastalZonePolynya1 & ~Land;
CoastalZonePolynya2 = PolynyaFrequency >= 0.02;
CoastalZonePolynya2(isnan(PolynyaFrequency)) = false;
CoastalZonePolynya2 = CoastalZonePolynya2 & ~Land;

CoastalZone = cat(3, CoastalZone50, ...
    CoastalZone100, CoastalZonePolynya1, CoastalZonePolynya2);

% NOTE: Separate Antarctic regions.
%% West / East Antarctic
RegionMask0 = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask0 = fliplr(RegionMask0)';

RegionMask = cat(3, ...
    RegionMask0 == 4 | RegionMask0 == 5, ...
    RegionMask0 == 1 | RegionMask0 == 2 | RegionMask0 == 3);

% NOTE: Concentration budget.
%% SIC budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SICBudget_winds20.mat', ...
    'SIPMap', 'IceFluxDivMap', 'DEEPLon', 'DEEPLat')

SIPMap = SIPMap ./ 1e9;
SIP_SIC = nan(20, 2, 4);

for k = 1 : 4
    for i = 1 : 20
        temp = SIPMap(:, :, i);
        temp(~(CoastalZone(:, :, k) & RegionMask(:, :, 1))) = NaN;
        SIP_SIC(i, 1, k) = nansum(temp(:));

        temp = SIPMap(:, :, i);
        temp(~(CoastalZone(:, :, k) & RegionMask(:, :, 2))) = NaN;
        SIP_SIC(i, 2, k) = nansum(temp(:));
    end
end

SIP_SIC([9, 10], :, :) = NaN;
SIP_SIC = SIP_SIC - repmat(nanmean(SIP_SIC, 1), size(SIP_SIC, 1), 1, 1);

% NOTE: Heat budget.
%% Heat budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend2.mat', ...
    'SIP', 'DEEPLon', 'DEEPLat')

SIPMap = SIP .* 6250 .* 6250 ./ 1e9;
SIP_ILTS = nan(20, 2, 4);

for k = 1 : 4
    for i = 1 : 20
        temp = SIPMap(:, :, i);
        temp(~(CoastalZone(:, :, k) & RegionMask(:, :, 1))) = NaN;
        SIP_ILTS(i, 1, k) = nansum(temp(:));

        temp = SIPMap(:, :, i);
        temp(~(CoastalZone(:, :, k) & RegionMask(:, :, 2))) = NaN;
        SIP_ILTS(i, 2, k) = nansum(temp(:));
    end
end

SIP_ILTS([9, 10], :, :) = NaN;
SIP_ILTS = SIP_ILTS - repmat(nanmean(SIP_ILTS, 1), size(SIP_ILTS, 1), 1, 1);

% NOTE: Thickness budget.
%% SIT budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SITBudget_winds20.mat', ...
    'SIPMap', 'IceFluxDivMap', 'DEEPLon', 'DEEPLat')

SIPMap = SIPMap ./ 1e9;

for k = 1 : 4
    temp = MergePixel(double(CoastalZone(:, :, k)), 2);
    CoastalZone_SIT(:, :, k) = logical(round(temp));
end

for k = 1 : 2
    temp = MergePixel(double(RegionMask(:, :, k)), 2);
    RegionMask_SIT(:, :, k) = logical(round(temp));
end

SIP_SIT = nan(20, 2, 4);

if size(SIPMap, 3) == 13
    SITIndex = 8 : 20;
elseif size(SIPMap, 3) == 20
    SIPMap = SIPMap(:, :, 8:20);
    SITIndex = 8 : 20;
else
    error('Unexpected number of years in SITBudget_winds20.mat')
end

for k = 1 : 4
    for i = 1 : size(SIPMap, 3)
        temp = SIPMap(:, :, i);
        temp(~(CoastalZone_SIT(:, :, k) & RegionMask_SIT(:, :, 1))) = NaN;
        SIP_SIT(SITIndex(i), 1, k) = nansum(temp(:));

        temp = SIPMap(:, :, i);
        temp(~(CoastalZone_SIT(:, :, k) & RegionMask_SIT(:, :, 2))) = NaN;
        SIP_SIT(SITIndex(i), 2, k) = nansum(temp(:));
    end
end

SIP_SIT([9, 10], :, :) = NaN;
SIP_SIT = SIP_SIT - repmat(nanmean(SIP_SIT, 1), size(SIP_SIT, 1), 1, 1);

% NOTE: Plot settings.
%% Plot settings
ColorSIC = [0 0 0];
ColorHeat = [0.85 0 0];
ColorSIT = [0 0 0.75];

ZoneName = {'50 km', '80 km', '100 km', ...
    'Polynya frequency \leq 0.05'};
RegionName = {'West Antarctic', 'East Antarctic'};

figure('Color', 'w', 'unit', 'centimeters', 'Position', [1, 1, 18, 16]);

XPosition = [0.075, 0.585];
YPosition = [0.785, 0.550, 0.315, 0.080];
PanelWidth = 0.265;
PanelHeight = 0.155;
OuterOffset = 0.065;

% NOTE: Plot by region and integration domain.
%% Plot
for k = 1 : 4
    for iRegion = 1 : 2
        pos = [XPosition(iRegion), YPosition(k), PanelWidth, PanelHeight];

        %% SIC and Heat budget
        ax1 = axes('Position', pos);
        hold(ax1, 'on');

        yyaxis(ax1, 'left');
        plot(Year, SIP_SIC(:, iRegion, k), '-o', ...
            'Color', ColorSIC, 'MarkerFaceColor', ColorSIC, ...
            'MarkerEdgeColor', ColorSIC, 'LineWidth', 1.2, 'MarkerSize', 3.5);
        plot(Year([8, 11]), SIP_SIC([8, 11], iRegion, k), '--', ...
            'Color', ColorSIC, 'LineWidth', 1.2);

        temp = SIP_SIC(:, iRegion, k);
        temp = temp(~isnan(temp));
        dy = max(temp) - min(temp);
        if dy == 0
            dy = abs(mean(temp)) * 0.1;
        end
        ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
        ylabel('SIC budget SIP', 'FontSize', 9, 'Color', ColorSIC);
        ax1.YAxis(1).Color = ColorSIC;

        yyaxis(ax1, 'right');
        plot(Year, SIP_ILTS(:, iRegion, k), '-o', ...
            'Color', ColorHeat, 'MarkerFaceColor', ColorHeat, ...
            'MarkerEdgeColor', ColorHeat, 'LineWidth', 1.2, 'MarkerSize', 3.5);
        plot(Year([8, 11]), SIP_ILTS([8, 11], iRegion, k), '--', ...
            'Color', ColorHeat, 'LineWidth', 1.2);

        temp = SIP_ILTS(:, iRegion, k);
        temp = temp(~isnan(temp));
        dy = max(temp) - min(temp);
        if dy == 0
            dy = abs(mean(temp)) * 0.1;
        end
        ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
        ylabel('Heat budget SIP', 'FontSize', 9, 'Color', ColorHeat);
        ax1.YAxis(2).Color = ColorHeat;

        xlim([2002.5, 2022.5]);
        xticks([2005, 2010, 2015, 2020]);
        set(ax1, 'FontSize', 9, 'FontName', 'Arial', 'LineWidth', 0.8, ...
            'TickDir', 'out', 'TickLength', [0.012 0.012], ...
            'XColor', 'k', 'Box', 'on', 'Layer', 'top');

        %% SIT budget
        pos3 = pos;
        pos3(3) = pos3(3) + OuterOffset;

        ax3 = axes('Position', pos3, 'Color', 'none', 'YAxisLocation', 'right');
        hold(ax3, 'on');

        plot(ax3, Year, SIP_SIT(:, iRegion, k), '-o', ...
            'Color', ColorSIT, 'MarkerFaceColor', ColorSIT, ...
            'MarkerEdgeColor', ColorSIT, 'LineWidth', 1.2, 'MarkerSize', 3.5);
        plot(ax3, Year([8, 11]), SIP_SIT([8, 11], iRegion, k), '--', ...
            'Color', ColorSIT, 'LineWidth', 1.2);

        xmin = 2002.5;
        xmax = 2022.5;
        WidthRatio = pos3(3) / pos(3);
        xlim(ax3, [xmin, xmin+(xmax-xmin)*WidthRatio]);

        temp = SIP_SIT(:, iRegion, k);
        temp = temp(~isnan(temp));
        dy = max(temp) - min(temp);
        if dy == 0
            dy = abs(mean(temp)) * 0.1;
        end
        ylim(ax3, [min(temp)-0.10*dy, max(temp)+0.10*dy]);

        ax3.XAxis.Visible = 'off';
        ylabel(ax3, 'Ice thickness budget SIP', 'FontSize', 9, 'Color', ColorSIT);
        set(ax3, 'FontSize', 9, 'FontName', 'Arial', 'LineWidth', 0.8, ...
            'TickDir', 'out', 'TickLength', [0.012 0.012], ...
            'YColor', ColorSIT, 'Box', 'off');

        %% Titles
        yyaxis(ax1, 'left');

        if k == 1
            title(ax1, RegionName{iRegion}, 'FontSize', 10, 'FontWeight', 'bold');
        end

        text(ax1, 0.02, 0.94, ZoneName{k}, 'Units', 'normalized', ...
            'FontSize', 9, 'FontWeight', 'bold', ...
            'HorizontalAlignment', 'left', 'VerticalAlignment', 'top');
    end
end

%% Maps
figure
for i = 1 : 4
    subplot(2, 2, i)
    m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
    [~, h] = m_contourf(DEEPLon, DEEPLat, fliplr(double(CoastalZone(:, :, i))'), [0.5, 0.5]);
    h.LineStyle = 'None';
    colormap('Gray')
    set(gca, 'Clim', [0.5, 1])
    m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
    m_grid('xtick', [], 'ytick', [])
end