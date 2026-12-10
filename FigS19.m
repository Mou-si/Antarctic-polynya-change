% FigS19: Time-series change points
% Original: Script/PlotsSupplementary/ChangePoint.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_Winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat
% Original script follows.

close all; clear; clc;

Year = 2003 : 2022;
C_area = [0.35, 0.35, 0.35];
C_sipe = [0.05, 0.05, 0.05];
C_heat = [0.45, 0.27, 0.12];
C_sie  = [0.05, 0.20, 0.70];

figure('Position', [300, 100, 560, 650], 'Color', 'w');
t = tiledlayout(4, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

% NOTE: Area and change point.
%% Area
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', 'AMSRSICAreaCoastal')
AMSRSICAreaCoastal = nanmean(AMSRSICAreaCoastal, 2)' ./ 1e4;

temp = AMSRSICAreaCoastal;
temp([9, 10]) = NaN;
ChangeArea = pettitt(Year, temp, 10000);

ax1 = nexttile;
plot(Year, temp, '-o', 'LineWidth', 1.2, 'Color', C_area, ...
    'MarkerSize', 4, 'MarkerFaceColor', C_area, 'MarkerEdgeColor', C_area);
hold on
plot([2010, 2013], AMSRSICAreaCoastal([8, 11]), '--', ...
    'LineWidth', 1.2, 'Color', C_area);

CP = mean([ChangeArea.year_before, ChangeArea.year_after]);
xline(CP, ':', 'LineWidth', 0.9, 'Color', [0.45, 0.45, 0.45]);
plot([2003, ChangeArea.year_before], [ChangeArea.mean_before, ChangeArea.mean_before], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);
plot([ChangeArea.year_after, 2022], [ChangeArea.mean_after, ChangeArea.mean_after], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);

ylabel('Polynya area (10^4 km^2)')
text(0.015, 0.88, '(a)', 'Units', 'normalized', 'FontWeight', 'bold', 'FontSize', 9)
text(0.985, 0.88, sprintf('%d–%d, p = %.3f', ChangeArea.year_before, ...
    ChangeArea.year_after, ChangeArea.p_perm), 'Units', 'normalized', ...
    'HorizontalAlignment', 'right', 'FontSize', 8)

% NOTE: SIPE and change point.
%% SIPE
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_Winds20.mat', ...
    'AllPolynyaSIPRate')
AllPolynyaSIPRate = nanmean(AllPolynyaSIPRate ./ 6250 ./ 6250 .* 100, 1);

temp = AllPolynyaSIPRate;
temp([9, 10]) = NaN;
ChangeSIPE = pettitt(Year, temp, 10000);

ax2 = nexttile;
plot(Year, temp, '-o', 'LineWidth', 1.2, 'Color', C_sipe, ...
    'MarkerSize', 4, 'MarkerFaceColor', C_sipe, 'MarkerEdgeColor', C_sipe);
hold on
plot([2010, 2013], AllPolynyaSIPRate([8, 11]), '--', ...
    'LineWidth', 1.2, 'Color', C_sipe);

CP = mean([ChangeSIPE.year_before, ChangeSIPE.year_after]);
xline(CP, ':', 'LineWidth', 0.9, 'Color', [0.45, 0.45, 0.45]);
plot([2003, ChangeSIPE.year_before], [ChangeSIPE.mean_before, ChangeSIPE.mean_before], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);
plot([ChangeSIPE.year_after, 2022], [ChangeSIPE.mean_after, ChangeSIPE.mean_after], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);

ylabel('SIPE (% day^{-1})')
text(0.015, 0.88, '(b)', 'Units', 'normalized', 'FontWeight', 'bold', 'FontSize', 9)
text(0.985, 0.88, sprintf('%d–%d, p = %.3f', ChangeSIPE.year_before, ...
    ChangeSIPE.year_after, ChangeSIPE.p_perm), 'Units', 'normalized', ...
    'HorizontalAlignment', 'right', 'FontSize', 8)

% NOTE: Heat flux and change point.
%% Heat flux
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', ...
    'msnswrfCoastalMo', 'msnlwrfCoastalMo', 'mslhfCoastalMo', 'msshfCoastalMo')
TotalHeatCoastalMo = msnswrfCoastalMo + msnlwrfCoastalMo + mslhfCoastalMo + msshfCoastalMo;
TotalHeatCoastalMo = reshape(TotalHeatCoastalMo, 12, []);
TotalHeatCoastalSummer = mean(TotalHeatCoastalMo(1 : 5, :), 1);

temp = TotalHeatCoastalSummer;
ChangeHeat = pettitt(Year, temp, 10000);

ax3 = nexttile;
plot(Year, temp, '-o', 'LineWidth', 1.2, 'Color', C_heat, ...
    'MarkerSize', 4, 'MarkerFaceColor', C_heat, 'MarkerEdgeColor', C_heat);
hold on

CP = mean([ChangeHeat.year_before, ChangeHeat.year_after]);
xline(CP, ':', 'LineWidth', 0.9, 'Color', [0.45, 0.45, 0.45]);
plot([2003, ChangeHeat.year_before], [ChangeHeat.mean_before, ChangeHeat.mean_before], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);
plot([ChangeHeat.year_after, 2022], [ChangeHeat.mean_after, ChangeHeat.mean_after], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);

ylabel('Heat flux (W m^{-2})')
text(0.015, 0.88, '(c)', 'Units', 'normalized', 'FontWeight', 'bold', 'FontSize', 9)
text(0.985, 0.88, sprintf('%d–%d, p = %.3f', ChangeHeat.year_before, ...
    ChangeHeat.year_after, ChangeHeat.p_perm), 'Units', 'normalized', ...
    'HorizontalAlignment', 'right', 'FontSize', 8)

% NOTE: Summer sea ice extent and change point.
%% Summer SIE
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', 'SIEMo')
SIEMo(end, 9) = NaN;
SIEMo = reshape(SIEMo, 12, []);
SIEYearly = mean(SIEMo(1 : 5, :), 1) ./ 1e6;

temp = SIEYearly;
temp([9, 10]) = NaN;
ChangeSIE = pettitt(Year, temp, 10000);

ax4 = nexttile;
plot(Year, temp, '-o', 'LineWidth', 1.2, 'Color', C_sie, ...
    'MarkerSize', 4, 'MarkerFaceColor', C_sie, 'MarkerEdgeColor', C_sie);
hold on
plot([2010, 2013], SIEYearly([8, 11]), '--', ...
    'LineWidth', 1.2, 'Color', C_sie);

CP = mean([ChangeSIE.year_before, ChangeSIE.year_after]);
xline(CP, ':', 'LineWidth', 0.9, 'Color', [0.45, 0.45, 0.45]);
plot([2003, ChangeSIE.year_before], [ChangeSIE.mean_before, ChangeSIE.mean_before], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);
plot([ChangeSIE.year_after, 2022], [ChangeSIE.mean_after, ChangeSIE.mean_after], ...
    '-', 'LineWidth', 1.6, 'Color', [0.65, 0.65, 0.65]);

ylabel('Summer SIE (10^6 km^2)')
xlabel('Year')
text(0.015, 0.88, '(d)', 'Units', 'normalized', 'FontWeight', 'bold', 'FontSize', 9)
text(0.985, 0.88, sprintf('%d–%d, p = %.3f', ChangeSIE.year_before, ...
    ChangeSIE.year_after, ChangeSIE.p_perm), 'Units', 'normalized', ...
    'HorizontalAlignment', 'right', 'FontSize', 8)

% NOTE: Format axes.
%% Axes
set([ax1, ax2, ax3, ax4], 'XLim', [2002.5, 2022.5], ...
    'XTick', 2005 : 5 : 2020, 'FontSize', 9, ...
    'TickDir', 'out', 'LineWidth', 0.8, ...
    'XColor', [0.15, 0.15, 0.15], 'YColor', [0.15, 0.15, 0.15], ...
    'Box', 'on');
ax1.YLim(1) = ax1.YLim(1) - 0.5;
ax2.YLim(2) = ax2.YLim(2) + 0.5;
ax3.YLim(1) = ax3.YLim(1) - 1.5; ax3.YLim(2) = ax3.YLim(2) + 1.5;
ax4.YLim(1) = ax4.YLim(1) - 0.3;

set([ax1, ax2, ax3], 'XTickLabel', []);

linkaxes([ax1, ax2, ax3, ax4], 'x');