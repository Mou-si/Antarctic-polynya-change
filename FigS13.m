% FigS13: Surface heat-flux components
% Original: Script/PlotsSupplementary/PlotILTSHeat.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTHeatTrend.mat
% Original script follows.

close all; clear; clc;

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTHeatTrend.mat', ...
    'HeatPolynyaRegion')

cd = lines(4);

figure
ax1 = subplot(1, 2, 1);
ax2 = subplot(1, 2, 2);
for i = 1 : 4
    for j = 1 : 2
        if j == 1
            axes(ax1)
        elseif j == 2
            axes(ax2)
        end
        Year = 2003 : 2019;
        HeatMean = nanmean(HeatPolynyaRegion(:, :, j, i), 1);
        HeatMean([9, 10]) = NaN;
        HeatMean = nanmean(HeatMean);
        temp = nanmean(HeatPolynyaRegion(:, :, j, i), 1) - HeatMean;
        Year([9, 10]) = NaN;
        temp([9, 10]) = NaN;
        h = plot(Year, temp);
        set(h, 'LineWidth', 1.2, 'Color', cd(i, :), ...
            'LineStyle', '-', ...
            'Marker', 'o', 'MarkerSize', 2.5)
        hold on
        Year = 2003 : 2019;
        temp = nanmean(HeatPolynyaRegion(:, :, j, i), 1) - HeatMean;
        Year = Year([8, 11]);
        temp = temp([8, 11]);
        h = plot(Year, temp);
        set(h, 'LineWidth', 1.2, 'Color', cd(i, :), ...
            'LineStyle', '--', ...
            'Marker', 'o', 'MarkerSize', 2.5)
        Year = 2003 : 2019;
        temp = nanmean(HeatPolynyaRegion(:, :, j, i), 1) - HeatMean;
        Year([9, 10]) = NaN;
        temp([9, 10]) = NaN;
        h = polyplot(Year, temp, 1);
        set(h, 'LineStyle', ':', 'Color', cd(i, :), 'Marker', 'None')
        set(gca, 'YLim', [-30, 30], 'XLim', [2002, 2020], 'YColor', 'k', 'TickDir', 'out')
        ylabel('Heat flux anomaly (W m-2)')
    end
end

% AxShareTick('YLackTick', 0)

set(gcf, 'units', 'centimeters', 'Position', [5, 0, 14, 5])