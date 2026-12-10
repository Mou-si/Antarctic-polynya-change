% FigS11: Budget using different drift products
% Original: Script/Budget/PlotBudget_CDR.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_CDR_FreqArea0.05Ver.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_ILTS_FreqArea0.05Ver.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_NSIDC_FreqArea0.05Ver.mat
% Original script follows.

close all; clear; clc;
%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver.mat', ...
    'AllPolynyaIceFluxRegion', 'AllPolynyaIceAreaRegion', 'AllPolynyaSIPRegion')
AllPolynyaIceFluxRegion = squeeze(nanmean(AllPolynyaIceFluxRegion, 1));
AllPolynyaIceFluxRegion([9, 10], :) = NaN;
ERA5PolynyaIceFluxRegion = normalize(AllPolynyaIceFluxRegion);
AllPolynyaIceAreaRegion = squeeze(nanmean(AllPolynyaIceAreaRegion, 1));
AllPolynyaIceAreaRegion([9, 10], :) = NaN;
ERA5PolynyaIceAreaRegion = normalize(AllPolynyaIceAreaRegion);
AllPolynyaSIPRegion = squeeze(nanmean(AllPolynyaSIPRegion, 1));
AllPolynyaSIPRegion([9, 10], :) = NaN;
ERA5PolynyaSIPRegion = normalize(AllPolynyaSIPRegion);

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_CDR_FreqArea0.05Ver.mat', ...
    'AllPolynyaIceFluxRegion', 'AllPolynyaIceAreaRegion', 'AllPolynyaSIPRegion')
AllPolynyaIceFluxRegion = [AllPolynyaIceFluxRegion, nan(214, 2, 2)];
AllPolynyaIceAreaRegion = [AllPolynyaIceAreaRegion, nan(214, 2, 2)];
AllPolynyaSIPRegion = [AllPolynyaSIPRegion, nan(214, 2, 2)];
AllPolynyaIceFluxRegion = squeeze(nanmean(AllPolynyaIceFluxRegion, 1));
AllPolynyaIceFluxRegion([9, 10], :) = NaN;
CDRPolynyaIceFluxRegion = normalize(AllPolynyaIceFluxRegion);
AllPolynyaIceAreaRegion = squeeze(nanmean(AllPolynyaIceAreaRegion, 1));
AllPolynyaIceAreaRegion([9, 10], :) = NaN;
CDRPolynyaIceAreaRegion = normalize(AllPolynyaIceAreaRegion);
AllPolynyaSIPRegion = squeeze(nanmean(AllPolynyaSIPRegion, 1));
AllPolynyaSIPRegion([9, 10], :) = NaN;
CDRPolynyaSIPRegion = normalize(AllPolynyaSIPRegion);

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_ILTS_FreqArea0.05Ver.mat', ...
    'AllPolynyaIceFluxRegion', 'AllPolynyaIceAreaRegion', 'AllPolynyaSIPRegion')
AllPolynyaIceFluxRegion = [AllPolynyaIceFluxRegion, nan(214, 2, 2)];
AllPolynyaIceAreaRegion = [AllPolynyaIceAreaRegion, nan(214, 2, 2)];
AllPolynyaSIPRegion = [AllPolynyaSIPRegion, nan(214, 2, 2)];
AllPolynyaIceFluxRegion = squeeze(nanmean(AllPolynyaIceFluxRegion, 1));
AllPolynyaIceFluxRegion([9, 10], :) = NaN;
ILTSPolynyaIceFluxRegion = normalize(AllPolynyaIceFluxRegion);
AllPolynyaIceAreaRegion = squeeze(nanmean(AllPolynyaIceAreaRegion, 1));
AllPolynyaIceAreaRegion([9, 10], :) = NaN;
ILTSPolynyaIceAreaRegion = normalize(AllPolynyaIceAreaRegion);
AllPolynyaSIPRegion = squeeze(nanmean(AllPolynyaSIPRegion, 1));
AllPolynyaSIPRegion([9, 10], :) = NaN;
ILTSPolynyaSIPRegion = normalize(AllPolynyaSIPRegion);

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_NSIDC_FreqArea0.05Ver.mat', ...
    'AllPolynyaIceFluxRegion', 'AllPolynyaIceAreaRegion', 'AllPolynyaSIPRegion')
AllPolynyaIceFluxRegion = squeeze(nanmean(AllPolynyaIceFluxRegion, 1));
AllPolynyaIceFluxRegion([9, 10], :) = NaN;
NSIDCPolynyaIceFluxRegion = normalize(AllPolynyaIceFluxRegion);
AllPolynyaIceAreaRegion = squeeze(nanmean(AllPolynyaIceAreaRegion, 1));
AllPolynyaIceAreaRegion([9, 10], :) = NaN;
NSIDCPolynyaIceAreaRegion = normalize(AllPolynyaIceAreaRegion);
AllPolynyaSIPRegion = squeeze(nanmean(AllPolynyaSIPRegion, 1));
AllPolynyaSIPRegion([9, 10], :) = NaN;
NSIDCPolynyaSIPRegion = normalize(AllPolynyaSIPRegion);

clear AllPolynyaIceFluxRegion AllPolynyaIceAreaRegion AllPolynyaSIPRegion

%%

subplot(2, 2, 1)
Year = 2003 : 2022;
temp = ERA5PolynyaIceFluxRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = ERA5PolynyaIceFluxRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = CDRPolynyaIceFluxRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0.7, 0.7])
hold on
Year = 2003 : 2022;
temp = CDRPolynyaIceFluxRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = ILTSPolynyaIceFluxRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = ILTSPolynyaIceFluxRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = NSIDCPolynyaIceFluxRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = NSIDCPolynyaIceFluxRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)

set(gca, 'YLim', [-2.5, 2.5], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
ylabel('Normalized')

%%

subplot(2, 2, 2)
Year = 2003 : 2022;
temp = ERA5PolynyaIceFluxRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = ERA5PolynyaIceFluxRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = CDRPolynyaIceFluxRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0.7, 0.7])
hold on
Year = 2003 : 2022;
temp = CDRPolynyaIceFluxRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = ILTSPolynyaIceFluxRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = ILTSPolynyaIceFluxRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = NSIDCPolynyaIceFluxRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = NSIDCPolynyaIceFluxRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)

set(gca, 'YLim', [-2.5, 2.5], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
ylabel('Normalized')

%%

subplot(2, 2, 3)
Year = 2003 : 2022;
temp = ERA5PolynyaSIPRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = ERA5PolynyaSIPRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = CDRPolynyaSIPRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0.7, 0.7])
hold on
Year = 2003 : 2022;
temp = CDRPolynyaSIPRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.5, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = ILTSPolynyaSIPRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = ILTSPolynyaSIPRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = NSIDCPolynyaSIPRegion(:, 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = NSIDCPolynyaSIPRegion(:, 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)

set(gca, 'YLim', [-2.5, 2.5], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
ylabel('Normalized')

%%

subplot(2, 2, 4)
Year = 2003 : 2022;
temp = ERA5PolynyaSIPRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = ERA5PolynyaSIPRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = CDRPolynyaSIPRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0.7, 0.7])
hold on
Year = 2003 : 2022;
temp = CDRPolynyaSIPRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0.7, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = ILTSPolynyaSIPRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = ILTSPolynyaSIPRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)


Year = 2003 : 2022;
temp = NSIDCPolynyaSIPRegion(:, 2);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.7, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = NSIDCPolynyaSIPRegion(:, 2);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0.7], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5)

set(gca, 'YLim', [-2.5, 2.5], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
ylabel('Normalized')

AxShareTick

set(gcf, 'units', 'centimeters', 'position', [0, 0, 14, 10])

PrintEPS