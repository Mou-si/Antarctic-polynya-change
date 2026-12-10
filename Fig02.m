% Fig02: SIP and SIPE from three methods
% Original: Script/Plots/TotalSIPandSIPE.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SICBudget_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend2.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SITBudget_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSITBudget_FreqArea0.02Ver_Winds20_2.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend.mat
% Original script follows.

close all; clear; clc;
% NOTE: First part: total SIP.
%% PLOT SIP

Year = 2003 : 2022;

Land = ncread(['G:\DEEP-AAShare\SIC60_6.25km_20d\', ...
    'DEEP_s6250_AMSR_SIC_20030401_v1.0.nc'], 'Map');
Land = all(isnan(Land), 3);
Land = bwselect(Land, 650, 650);

se = strel('disk', 8);
CoastalZone = imdilate(Land, se) & ~Land;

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
    'SIPMap')

SIPMap = SIPMap ./ 1e9;
SIP_SIC = nan(20, 2, 1);

for i = 1 : 20
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone & RegionMask(:, :, 1))) = NaN;
    SIP_SIC(i, 1) = nansum(temp(:));
    
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone & RegionMask(:, :, 2))) = NaN;
    SIP_SIC(i, 2) = nansum(temp(:));
end

SIP_SIC([9, 10], :) = NaN;
SIP_SIC = SIP_SIC - repmat(nanmean(SIP_SIC, 1), size(SIP_SIC, 1), 1);

% NOTE: Heat budget.
%% Heat budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend2.mat', ...
    'SIP', 'DEEPLon', 'DEEPLat')

SIPMap = SIP .* 6250 .* 6250 ./ 1e9;
SIP_ILTS = nan(20, 2, 1);

for i = 1 : 20
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone & RegionMask(:, :, 1))) = NaN;
    SIP_ILTS(i, 1) = nansum(temp(:));
    
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone & RegionMask(:, :, 2))) = NaN;
    SIP_ILTS(i, 2) = nansum(temp(:));
end

SIP_ILTS([9, 10], :) = NaN;
SIP_ILTS = SIP_ILTS - repmat(nanmean(SIP_ILTS, 1), size(SIP_ILTS, 1), 1);

% NOTE: Thickness budget.
%% SIT budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SITBudget_winds20.mat', ...
    'SIPMap')

SIPMap = SIPMap ./ 1e9;

temp = MergePixel(double(CoastalZone), 2);
CoastalZone_SIT = logical(round(temp));

for k = 1 : 2
    temp = MergePixel(double(RegionMask(:, :, k)), 2);
    RegionMask_SIT(:, :, k) = logical(round(temp));
end

SIP_SIT = nan(20, 2, 1);

if size(SIPMap, 3) == 13
    SITIndex = 8 : 20;
elseif size(SIPMap, 3) == 20
    SIPMap = SIPMap(:, :, 8:20);
    SITIndex = 8 : 20;
else
    error('Unexpected number of years in SITBudget_winds20.mat')
end

for i = 1 : size(SIPMap, 3)
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone_SIT & RegionMask_SIT(:, :, 1))) = NaN;
    SIP_SIT(SITIndex(i), 1) = nansum(temp(:));
    
    temp = SIPMap(:, :, i);
    temp(~(CoastalZone_SIT & RegionMask_SIT(:, :, 2))) = NaN;
    SIP_SIT(SITIndex(i), 2) = nansum(temp(:));
end

SIP_SIT([9, 10], :) = NaN;
SIP_SIT = SIP_SIT - repmat(nanmean(SIP_SIT, 1), size(SIP_SIT, 1), 1);

%% Plot settings
ColorSIC = [0 0 0];
ColorHeat = [0.85 0 0];
ColorSIT = [0 0 0.75];

RegionName = {'West Antarctic', 'East Antarctic'};

figure('Color', 'w', 'unit', 'centimeters', 'Position', [1, 1, 18, 16]);

XPosition = [0.075, 0.585];
YPosition = [0.785, 0.550];
PanelWidth = 0.265;
PanelHeight = 0.155;
OuterOffset = 0.065;

% NOTE: Plot total SIP.
%% Plot
for iRegion = 1 : 2
    pos = [XPosition(iRegion), YPosition(1), PanelWidth, PanelHeight];
    
    %% SIC and Heat budget
    ax1 = axes('Position', pos);
    hold(ax1, 'on');
    
    yyaxis(ax1, 'left');
    plot(Year, SIP_SIC(:, iRegion), '-o', ...
        'Color', ColorSIC, 'MarkerFaceColor', ColorSIC, ...
        'MarkerEdgeColor', ColorSIC, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(Year([8, 11]), SIP_SIC([8, 11], iRegion), '--', ...
        'Color', ColorSIC, 'LineWidth', 1.2);
    
    temp = SIP_SIC(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
    ylabel('SIC budget SIP', 'FontSize', 9, 'Color', ColorSIC);
    ax1.YAxis(1).Color = ColorSIC;
    
    yyaxis(ax1, 'right');
    plot(Year, SIP_ILTS(:, iRegion), '-o', ...
        'Color', ColorHeat, 'MarkerFaceColor', ColorHeat, ...
        'MarkerEdgeColor', ColorHeat, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(Year([8, 11]), SIP_ILTS([8, 11], iRegion), '--', ...
        'Color', ColorHeat, 'LineWidth', 1.2);
    
    temp = SIP_ILTS(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
    ylabel('Heat budget SIP', 'FontSize', 9, 'Color', ColorHeat);
    ax1.YAxis(2).Color = ColorHeat;
    
    xlim([2002, 2023]);
    xticks([2005, 2010, 2015, 2020]);
    set(ax1, 'FontSize', 9, ...
        'TickDir', 'out', 'TickLength', [0.012 0.012], ...
        'XColor', 'k', 'Box', 'on', 'Layer', 'top');
    
    %% SIT budget
    pos3 = pos;
    pos3(3) = pos3(3) + OuterOffset;
    
    ax3 = axes('Position', pos3, 'Color', 'none', 'YAxisLocation', 'right');
    hold(ax3, 'on');
    
    plot(ax3, Year, SIP_SIT(:, iRegion), '-o', ...
        'Color', ColorSIT, 'MarkerFaceColor', ColorSIT, ...
        'MarkerEdgeColor', ColorSIT, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(ax3, Year([8, 11]), SIP_SIT([8, 11], iRegion), '--', ...
        'Color', ColorSIT, 'LineWidth', 1.2);
    
    xmin = 2002;
    xmax = 2023;
    WidthRatio = pos3(3) / pos(3);
    xlim(ax3, [xmin, xmin+(xmax-xmin)*WidthRatio]);
    
    temp = SIP_SIT(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim(ax3, [min(temp)-0.10*dy, max(temp)+0.10*dy]);
    
    ax3.XAxis.Visible = 'off';
    ylabel(ax3, 'Ice thickness budget SIP', 'FontSize', 9, 'Color', ColorSIT);
    set(ax3, 'FontSize', 9, ...
        'TickDir', 'out', 'TickLength', [0.012 0.012], ...
        'YColor', ColorSIT, 'Box', 'off');
    
    %% Titles
    yyaxis(ax1, 'left');
    
    if k == 1
        title(ax1, RegionName{iRegion}, 'FontSize', 10, 'FontWeight', 'bold');
    end
    
end


% NOTE: Second part: polynya SIPE.
%% PLOT SIPE

%% SIC budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat', ...
    'AllPolynyaSIPRateRegion');
AllPolynyaSIPRateRegion = AllPolynyaSIPRateRegion ./ 6250 ./ 6250;
SIPE_SIC = AllPolynyaSIPRateRegion;
SIPE_SIC = squeeze(nanmean(SIPE_SIC, 1));
SIPE_SIC(9 : 10, :) = NaN;

%% SIT budget
InnerPolynyaSIPRateRegion = ...
    load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSITBudget_FreqArea0.02Ver_Winds20_2.mat', ...
    'AllPolynyaSIPRateRegion');
InnerPolynyaSIPRateRegion = InnerPolynyaSIPRateRegion.AllPolynyaSIPRateRegion;
InnerPolynyaSIPRateRegion = InnerPolynyaSIPRateRegion ./ 12500 ./ 12500 .* 100;
SIPE_SIT = InnerPolynyaSIPRateRegion;
SIPE_SIT = squeeze(nanmean(SIPE_SIT, 1));
if size(SIPE_SIT, 1) == 13
    SIPE_SIT = [nan(7, 2); SIPE_SIT];
elseif size(SIPE_SIT, 1) == 20
    SIPE_SIT = [nan(7, 2); SIPE_SIT(8 : 20, :)];
else
    error('Unexpected number of years in SITBudget_winds20.mat')
end
SIPE_SIT(9 : 10, :) = NaN;

%% heat budget
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend.mat', ...
    'SIPPolynyaRegion')
SIPPolynyaRegion(SIPPolynyaRegion == 0) = NaN;
SIPPolynyaRegion = SIPPolynyaRegion .* 100;
SIPE_HB = SIPPolynyaRegion;
SIPE_HB = squeeze(nanmean(SIPE_HB, 1));
SIPE_HB(9 : 10, :) = NaN;

%% Plot settings
ColorSIC = [0 0 0];
ColorHeat = [0.85 0 0];
ColorSIT = [0 0 0.75];

RegionName = {'West Antarctic', 'East Antarctic'};

XPosition = [0.075, 0.585];
YPosition = [0.785, 0.550];
PanelWidth = 0.265;
PanelHeight = 0.155;
OuterOffset = 0.065;

% NOTE: Plot SIPE.
%% Plot
for iRegion = 1 : 2
    pos = [XPosition(iRegion), YPosition(2), PanelWidth, PanelHeight];
    
    %% SIC and Heat budget
    ax1 = axes('Position', pos);
    hold(ax1, 'on');
    
    yyaxis(ax1, 'left');
    h = polyplot(Year, SIPE_SIC(:, iRegion), 1);
    set(h, 'Color', ColorSIC, 'LineStyle', ':', 'Marker', 'None')
    plot(Year, SIPE_SIC(:, iRegion), '-o', ...
        'Color', ColorSIC, 'MarkerFaceColor', ColorSIC, ...
        'MarkerEdgeColor', ColorSIC, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(Year([8, 11]), SIPE_SIC([8, 11], iRegion), '--', ...
        'Color', ColorSIC, 'LineWidth', 1.2);
    
    temp = SIPE_SIC(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
    ylabel('SIC budget SIP', 'FontSize', 9, 'Color', ColorSIC);
    ax1.YAxis(1).Color = ColorSIC;
    
    yyaxis(ax1, 'right');
    h = polyplot(Year, SIPE_HB(:, iRegion), 1);
    set(h, 'Color', ColorHeat, 'LineStyle', ':', 'Marker', 'None')
    plot(Year, SIPE_HB(:, iRegion), '-o', ...
        'Color', ColorHeat, 'MarkerFaceColor', ColorHeat, ...
        'MarkerEdgeColor', ColorHeat, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(Year([8, 11]), SIPE_HB([8, 11], iRegion), '--', ...
        'Color', ColorHeat, 'LineWidth', 1.2);
    
    temp = SIPE_HB(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim([min(temp)-0.10*dy, max(temp)+0.10*dy]);
    ylabel('Heat budget SIP', 'FontSize', 9, 'Color', ColorHeat);
    ax1.YAxis(2).Color = ColorHeat;
    
    xlim([2002, 2023]);
    xticks([2005, 2010, 2015, 2020]);
    set(ax1, 'FontSize', 9, ...
        'TickDir', 'out', 'TickLength', [0.012 0.012], ...
        'XColor', 'k', 'Box', 'on', 'Layer', 'top');
    
    %% SIT budget
    pos3 = pos;
    pos3(3) = pos3(3) + OuterOffset;
    
    ax3 = axes('Position', pos3, 'Color', 'none', 'YAxisLocation', 'right');
    hold(ax3, 'on');
    
    plot(ax3, Year, SIPE_SIT(:, iRegion), '-o', ...
        'Color', ColorSIT, 'MarkerFaceColor', ColorSIT, ...
        'MarkerEdgeColor', ColorSIT, 'LineWidth', 1.2, 'MarkerSize', 3.5);
    plot(ax3, Year([8, 11]), SIPE_SIT([8, 11], iRegion), '--', ...
        'Color', ColorSIT, 'LineWidth', 1.2);
    
    xmin = 2002;
    xmax = 2023;
    WidthRatio = pos3(3) / pos(3);
    xlim(ax3, [xmin, xmin+(xmax-xmin)*WidthRatio]);
    
    temp = SIPE_SIT(:, iRegion);
    temp = temp(~isnan(temp));
    dy = max(temp) - min(temp);
    if dy == 0
        dy = abs(mean(temp)) * 0.1;
    end
    ylim(ax3, [min(temp)-0.10*dy, max(temp)+0.10*dy]);
    
    ax3.XAxis.Visible = 'off';
    ylabel(ax3, 'Ice thickness budget SIP', 'FontSize', 9, 'Color', ColorSIT);
    set(ax3, 'FontSize', 9, ...
        'TickDir', 'out', 'TickLength', [0.012 0.012], ...
        'YColor', ColorSIT, 'Box', 'off');
    
    %% Titles
    yyaxis(ax1, 'left');
    
    if k == 1
        title(ax1, RegionName{iRegion}, 'FontSize', 10, 'FontWeight', 'bold');
    end
    
    if iRegion == 1
        ax1.YLim(2) = 0.21;
        ax3.YLim(2) = 3.5;
    end
end

set(gcf, 'units', 'centimeters', 'position', [0, 0, 18, 17])
PrintEPS