% Fig04: SIPE, summer heat flux and sea ice
% Original: Script/Plots/PlotOceanWarming.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoTemperature.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_Winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat
% Original script follows.

close all; clear; clc;

% %% SIP Map
% load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoTemperature.mat', ...
%     'OHCyearly', 'OHCCountyearly', 'GriddedLat', 'GriddedLon')
% figure
% ax1 = subplot(1, 2, 1);
% temp = sum(OHCyearly(:, :, 15 : end), 3) ./ sum(OHCCountyearly(:, :, 15 : end), 3) - ...
%     sum(OHCyearly(:, :, 1 : 14), 3) ./ sum(OHCCountyearly(:, :, 1 : 14), 3);
% temp(temp == 0) = NaN;
% m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
% h = m_pcolor(GriddedLon, GriddedLat, temp);
% set(h, 'LineStyle', 'None')
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'yticklabels', [], 'ytick', -80 : 10 : -30)
% h = colorbar('Location', 'southoutside');
% CBPosition = ax1.Position;
% CBPosition(1) = CBPosition(1)  + 0.02;
% CBPosition(3) = CBPosition(3)  - 0.04;
% CBPosition(2) = CBPosition(2) - 0.04;
% CBPosition(4) = 0.02;
% set(h, 'Position', CBPosition)
% Keep0White
% colormap(bwr)

%%
figure

ax1 = subplot(1, 2, 1);
ax1.Position(1) = ax1.Position(1) - 0.1;
ax1.Position(2) = ax1.Position(2) + 0.1;
ax1.Position(4) = ax1.Position(4) - 0.1;
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', ...
    'HeatFluxSummerTrend', 'HeatFluxSummerTrendp', 'ERA5Lon', 'ERA5Lat')
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
h = m_pcolor(ERA5Lon, ERA5Lat, HeatFluxSummerTrend);
set(h, 'LineStyle', 'None')
h = m_contourf(ERA5Lon, ERA5Lat, HeatFluxSummerTrendp, [0, 0.05, 1]);
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)
h = colorbar('Location', 'southoutside');
CBPosition = ax1.Position;
CBPosition(1) = CBPosition(1)  + 0.02;
CBPosition(3) = CBPosition(3)  - 0.04;
CBPosition(2) = CBPosition(2) - 0.045;
CBPosition(4) = 0.025;
set(h, 'Position', CBPosition)
Keep0White
colormap(bwr)

%% SIP
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_Winds20.mat', ...
    'AllPolynyaSIPRate')
AllPolynyaSIPRate = AllPolynyaSIPRate ./ 6250 ./ 6250 .* 100;

ax2 = subplot(3, 2, 2);

AllPolynyaSIPRate = nanmean(AllPolynyaSIPRate, 1);
Year = 2003 : 2022;
temp = AllPolynyaSIPRate;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', 'k');
hold on
Year = [2010, 2013];
temp = AllPolynyaSIPRate([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', 'LineStyle', '--');
hold on
temp = AllPolynyaSIPRate;
temp([9, 10]) = NaN;
Year = 2003 : 2022;
Year([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', 'k', 'LineStyle', ':', 'Marker', 'None')
ylabel('SIP Rate (% d-1)')
set(gca, 'YLim', [10.2, 20])

yyaxis right
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', 'AMSRSICAreaCoastal')
AMSRSICAreaCoastal = nanmean(AMSRSICAreaCoastal, 2);
Year = 2003 : 2022;
temp = AMSRSICAreaCoastal;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.4, 0.4, 0.4], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0.4, 0.4, 0.4]);
hold on
Year = [2010, 2013];
temp = AMSRSICAreaCoastal([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0.4, 0.4, 0.4], 'LineStyle', '--');
hold on
temp = AMSRSICAreaCoastal;
temp([9, 10]) = NaN;
Year = 2003 : 2022;
Year([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0.4, 0.4, 0.4], 'LineStyle', ':', 'Marker', 'None')
ylabel('Polynya area (km2)')

set(gca, 'xlim', [2002.5, 2022.5], ...
    'xtick', [1995 : 5 : 2020], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)

%% OHC
% load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat', ...
%     'OHCSerier', 'IAPZ')
% 
% ax4 = subplot(3, 2, 4);
% yyaxis left
% Time = linspace(2003, 2023, 20 * 12 + 1);
% Time = Time(1 : end - 1) - 0.5;
% h = pcolor(Time, IAPZ, OHCSerier);
% set(h, 'LineStyle', 'None')
% set(gca, 'YDir', 'reverse', ...
%     'xlim', [2002.5, 2022.5], 'xtick', [1995 : 5 : 2020], ...
%     'YLim', [0, 500], 'YTick', 0 : 100 : 500, ...
%     'tickdir', 'out', ...
%     'FontSize', 8)
% Ax4_cb = colorbar;
% Keep0White('HideColorbar', 1)
% colormap(bwr)
% ylabel('Depth (m)')
% hold on
% h = plot([2016.5, 2016.5], [0, 500]);
% set(h, 'LineStyle', '--', 'Color', 'k')
% 
% yyaxis right
% h = plot([2002.5, 2016.5], [-27, -27]);
% set(h, 'LineStyle', '-', 'Color', 'k')
% hold on
% h = plot([2016.5, 2022.5], [41, 41]);
% set(h, 'LineStyle', '-', 'Color', 'k')
% set(gca, 'YLim', [-70, 145], ...
%     'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
%     'tickdir', 'out', ...
%     'FontSize', 8)

%% Summer Albedo heat & SIE
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', ...
    'msnswrfCoastalMo', 'msnlwrfCoastalMo', 'mslhfCoastalMo', 'msshfCoastalMo')
TotalHeatCoastalMo = msnswrfCoastalMo + msnlwrfCoastalMo + mslhfCoastalMo + msshfCoastalMo;
TotalHeatCoastalMo = reshape(TotalHeatCoastalMo, 12, []);
TotalHeatCoastalSummer = mean(TotalHeatCoastalMo(1 : 5, :), 1);

ax4 = subplot(3, 2, 4);

Year = 2003 : 2022;
h = plot(Year, TotalHeatCoastalSummer);
set(h, 'LineWidth', 1.2, 'Color', [0.4, 0.25, 0.12], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0.4, 0.25, 0.12]);
hold on
temp = TotalHeatCoastalSummer;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0.4, 0.25, 0.12], 'LineStyle', ':', 'Marker', 'None')
set(gca, 'xlim', [2002.5, 2022.5], 'YLim', [60, 85], ...
    'xtick', [1995 : 5 : 2020], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)
ylabel('Heat flux (W m-2)')

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', ...
    'msnswrfCoastalMo', 'msdswrfCoastalMo')
AlbedoHeatCoastalMo = msdswrfCoastalMo - msnswrfCoastalMo;
AlbedoHeatCoastalMo = reshape(AlbedoHeatCoastalMo, 12, []);
AlbedoHeatCoastalSummer = mean(AlbedoHeatCoastalMo(1 : 5, :), 1);

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SummerHeatFlux.mat', ...
    'SIEMo')
SIEMo(end, 9) = NaN;
SIEMo = reshape(SIEMo, 12, []);
SIEYearly = mean(SIEMo(1 : 5, :), 1);

ax6 = subplot(3, 2, 6);

yyaxis left

Year = 2003 : 2022;
h = plot(Year, AlbedoHeatCoastalSummer);
set(h, 'LineWidth', 1.2, 'Color', [0.7, 0, 0], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0.7, 0, 0]);
hold on
temp = AlbedoHeatCoastalSummer;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0.7, 0, 0], 'LineStyle', ':', 'Marker', 'None')
set(gca, 'xlim', [2002.5, 2022.5], 'YLim', [40, 72], ...
    'xtick', [1995 : 5 : 2020], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)
ylabel('Albedo effect (W m-2)')

yyaxis right

Year = 2003 : 2022;
temp = SIEYearly;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0, 0, 0.7]);
hold on
Year = [2010, 2013];
temp = SIEYearly([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', [0, 0, 0.7], 'LineStyle', '--');
hold on
temp = SIEYearly;
Year = 2003 : 2022;
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0, 0, 0.7], 'LineStyle', ':', 'Marker', 'None')
set(gca, 'xlim', [2002.5, 2022.5], 'YLim', [5.8e6, 9.15e6], ...
    'xtick', [1995 : 5 : 2020], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')
ylabel('Sea ice extent (km2)')

%%
AxShareTick('ax', [ax2, ax4, ax6])

ax2.Position(1) = ax2.Position(1) - 0.1;
ax2.Position(3) = ax2.Position(3) + 0.1;
ax4.Position(1) = ax4.Position(1) - 0.1;
ax4.Position(3) = ax4.Position(3) + 0.1;
ax6.Position(1) = ax6.Position(1) - 0.1;
ax6.Position(3) = ax6.Position(3) + 0.1;

Ax4_cb = colorbar(ax4);
AxPosition = ax2.Position;
Ax4_cb.Position(1) = AxPosition(1) + AxPosition(3) + 0.01;
Ax4_cb.Position(3) = 0.012;

set(gcf, 'Units', 'centimeters', 'Position', [5, 5, 18, 9])