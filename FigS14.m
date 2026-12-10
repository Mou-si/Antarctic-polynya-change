% FigS14: Ocean heat content
% Original: Script/PlotsSupplementary/PlotOHCs.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPTemperature.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoTemperature.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoOHC.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoTemperature.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoOHC.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\RGArgoTemperature.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\RGArgoOHC.mat
% Original script follows.

close all; clear; clc;

figure

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPTemperature.mat', ...
    'IAPLon', 'IAPLat', 'PTyearly', 'PTSerier', 'IAPZ')

% ax1 = subplot(4, 2, 1);
% m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
% temp = mean(PTyearly(:, :, 15 : end), 3) - mean(PTyearly(:, :, 1 : 14), 3);
% h = m_pcolor(IAPLon, IAPLat, temp);
% set(h, 'LineStyle', 'None');
% colormap(bwr)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
% set(gca, 'CLim', [-0.3, 0.3])

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat', ...
    'IAPZ', 'OHCSerier', 'OHC500')

ax2 = subplot(4, 1, 1);
yyaxis left
Time = linspace(2003, 2023, 20 * 12 + 1);
Time = Time(1 : end - 1) - 0.5;
h = pcolor(Time, IAPZ, OHCSerier);
set(h, 'LineStyle', 'None')
set(gca, 'YDir', 'reverse', ...
    'xlim', [2002.5, 2022.5], 'xtick', [1995 : 5 : 2020], ...
    'YLim', [0, 500], 'YTick', 0 : 100 : 500, ...
    'tickdir', 'out', ...
    'YColor', 'k', ...
    'FontSize', 8)
colormap(bwr)
ylabel('Depth (m)')
hold on
h = plot([2016.5, 2016.5], [0, 500]);
set(h, 'LineStyle', '--', 'Color', 'k')
set(gca, 'CLim', [-3.5e5, 3.5e5])

OHC500 = OHC500 ./ 1000;
yyaxis right
h = plot([2002.5, 2016.5], [mean(OHC500(1 : 14)), mean(OHC500(1 : 14))]);
set(h, 'LineStyle', '-', 'Color', 'k')
hold on
h = plot([2016.5, 2022.5], [mean(OHC500(15 : end)), mean(OHC500(15 : end))]);
set(h, 'LineStyle', '-', 'Color', 'k')
set(gca, 'YLim', [-70, 145], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)

barValue(1, :) = [mean(OHC500(1 : 14)), mean(OHC500(15 : end))];

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoTemperature.mat', ...
    'GriddedLon', 'GriddedLat', 'GriddedZ', 'PTyearly', 'PTCountyearly')

% ax3 = subplot(4, 2, 2);
% m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
% temp = sum(PTyearly(:, :, 15 : end), 3) ./ sum(PTCountyearly(:, :, 15 : end), 3) - ...
%     sum(PTyearly(:, :, 1 : 14), 3) ./ sum(PTCountyearly(:, :, 1 : 14), 3);
% h = m_pcolor(GriddedLon, GriddedLat, temp);
% set(h, 'LineStyle', 'None');
% colormap(bwr)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
% set(gca, 'CLim', [-1, 1])

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoOHC.mat', ...
    'GriddedZ', 'OHCSerier', 'OHC500')

ax4 = subplot(4, 1, 2);
yyaxis left
Time = linspace(2003, 2023, 20 * 12 + 1);
Time = Time(1 : end - 1) - 0.5;
h = pcolor(Time, GriddedZ, OHCSerier);
set(h, 'LineStyle', 'None')
set(gca, 'YDir', 'reverse', ...
    'xlim', [2002.5, 2022.5], 'xtick', [1995 : 5 : 2020], ...
    'YLim', [0, 500], 'YTick', 0 : 100 : 500, ...
    'tickdir', 'out', ...
    'YColor', 'k', ...
    'FontSize', 8)
colormap(bwr)
ylabel('Depth (m)')
hold on
h = plot([2016.5, 2016.5], [0, 500]);
set(h, 'LineStyle', '--', 'Color', 'k')
set(gca, 'CLim', [-3.5e6, 3.5e6])

yyaxis right
OHC500 = OHC500 ./ 1000;
h = plot([2002.5, 2016.5], [mean(OHC500(1 : 14)), mean(OHC500(1 : 14))]);
set(h, 'LineStyle', '-', 'Color', 'k')
hold on
h = plot([2016.5, 2022.5], [mean(OHC500(15 : end)), mean(OHC500(15 : end))]);
set(h, 'LineStyle', '-', 'Color', 'k')
set(gca, 'YLim', [-70, 145], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)

barValue(2, :) = [mean(OHC500(1 : 14)), mean(OHC500(15 : end))];

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoTemperature.mat', ...
    'BOALon', 'BOALat', 'BOAZ', 'PTyearly', 'PTSerier')

% ax5 = subplot(4, 2, 5);
% m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
% temp = mean(PTyearly(:, :, 15 : end), 3) - mean(PTyearly(:, :, 1 : 14), 3);
% h = m_pcolor(BOALon, BOALat, temp);
% set(h, 'LineStyle', 'None');
% colormap(bwr)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
% set(gca, 'CLim', [-0.3, 0.3])

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoOHC.mat', ...
    'BOAZ', 'OHCSerier', 'OHC500')

ax6 = subplot(4, 1, 3);
yyaxis left
Time = linspace(2004, 2023, 19 * 12 + 1);
Time = Time(1 : end - 1) - 0.5;
h = pcolor(Time, BOAZ, OHCSerier);
set(h, 'LineStyle', 'None')
set(gca, 'YDir', 'reverse', ...
    'xlim', [2003.5, 2022.5], 'xtick', [1995 : 5 : 2020], ...
    'YLim', [0, 500], 'YTick', 0 : 100 : 500, ...
    'tickdir', 'out', ...
    'YColor', 'k', ...
    'FontSize', 8)
colormap(bwr)
ylabel('Depth (m)')
hold on
h = plot([2016.5, 2016.5], [0, 500]);
set(h, 'LineStyle', '--', 'Color', 'k')
set(gca, 'CLim', [-3.5e5, 3.5e5])

OHC500 = OHC500 ./ 1000;
yyaxis right
h = plot([2002.5, 2016.5], [mean(OHC500(1 : 14)), mean(OHC500(1 : 14))]);
set(h, 'LineStyle', '-', 'Color', 'k')
hold on
h = plot([2016.5, 2022.5], [mean(OHC500(15 : end)), mean(OHC500(15 : end))]);
set(h, 'LineStyle', '-', 'Color', 'k')
set(gca, 'YLim', [-70, 145], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', ...
    'FontSize', 8)

barValue(3, :) = [mean(OHC500(1 : 13)), mean(OHC500(14 : end))];

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\RGArgoTemperature.mat', ...
    'RGLon', 'RGLat', 'RGZ', 'PTyearly', 'PTSerier')

% ax7 = subplot(4, 2, 6);
% m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 29.9)
% temp = mean(PTyearly(:, :, 15 : end), 3) - mean(PTyearly(:, :, 1 : 14), 3);
% h = m_pcolor(RGLon, RGLat, temp);
% set(h, 'LineStyle', 'None');
% colormap(bwr)
% m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
%     'yticklabels', [], 'ytick', -80 : 10 : -30)
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
% set(gca, 'CLim', [-0.3, 0.3])

% load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\RGArgoOHC.mat', ...
%     'RGZ', 'OHCSerier')
% 
% ax8 = subplot(4, 1, 4);
% Time = linspace(2004, 2023, 19 * 12 + 1);
% Time = Time(1 : end - 1) - 0.5;
% h = pcolor(Time, RGZ, OHCSerier);
% set(h, 'LineStyle', 'None')
% set(gca, 'YDir', 'reverse', ...
%     'xlim', [2003.5, 2022.5], 'xtick', [1995 : 5 : 2020], ...
%     'YLim', [0, 500], 'YTick', 0 : 100 : 500, ...
%     'tickdir', 'out', ...
%     'FontSize', 8)
% colormap(bwr)
% ylabel('Depth (m)')
% hold on
% h = plot([2016.5, 2016.5], [0, 500]);
% set(h, 'LineStyle', '--', 'Color', 'k')
% set(gca, 'CLim', [-0.3, 0.3])

%%
ax12 = subplot(4, 3, 12);
temp = diff(barValue, [], 2);
temp(2) = temp(2) - 370;
h = bar(temp);
set(h, 'FaceColor', [0.7, 0, 0], 'LineStyle', 'none')
set(gca, 'YLim', [0, 160], 'ytick', [0, 50, 100, 130], 'yticklabel', {'0', '50', '100', '500'});

clear barValue
ax10 = subplot(4, 3, 10);
IAP100 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat', ...
    'OHC100');
IAP100 = IAP100.OHC100 ./ 1000;
barValue(1, :) = [mean(IAP100(1 : 14)), mean(IAP100(15 : end))];
AQC100 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoOHC.mat', ...
    'OHC100');
AQC100 = AQC100.OHC100 ./ 1000;
barValue(2, :) = [mean(AQC100(1 : 14)), mean(AQC100(15 : end))];
BOA100 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoOHC.mat', ...
    'OHC100');
BOA100 = BOA100.OHC100 ./ 1000;
barValue(3, :) = [mean(BOA100(1 : 13)), mean(BOA100(14 : end))];
temp = diff(barValue, [], 2);
temp(2) = temp(2) - 330;
h = bar(temp);
set(h, 'FaceColor', [0.7, 0, 0], 'LineStyle', 'none')
set(gca, 'YLim', [0, 320], 'ytick', [0, 100, 200, 270], 'yticklabel', {'0', '100', '200', '600'});

clear barValue
ax11 = subplot(4, 3, 11);
IAP200 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\IAPOHC.mat', ...
    'OHC200');
IAP200 = IAP200.OHC200 ./ 1000;
barValue(1, :) = [mean(IAP200(1 : 14)), mean(IAP200(15 : end))];
AQC200 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\AQCArgoOHC.mat', ...
    'OHC200');
AQC200 = AQC200.OHC200 ./ 1000;
barValue(2, :) = [mean(AQC200(1 : 14)), mean(AQC200(15 : end))];
BOA200 = load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\BOAArgoOHC.mat', ...
    'OHC200');
BOA200 = BOA200.OHC200 ./ 1000;
barValue(3, :) = [mean(BOA200(1 : 13)), mean(BOA200(14 : end))];
temp = diff(barValue, [], 2);
temp(2) = temp(2) - 250;
h = bar(temp);
set(h, 'FaceColor', [0.7, 0, 0], 'LineStyle', 'none')
set(gca, 'Ylim', [0, 300], 'ytick', [0, 100, 200, 250], 'yticklabel', {'0', '100', '200', '500'});

set(gcf, 'units', 'centimeters', 'position', [0, 0, 14, 14])

% addcolorbar(ax1, ax2)
% addcolorbar(ax3, ax4)
% addcolorbar(ax5, ax6)
addcolorbar([], ax6)

function addcolorbar(ax1, ax2)
% h = colorbar(ax1);
% axPosition = ax1.Position;
% h.Position(1) = axPosition(1) + axPosition(3) + 0.01;
% h.Position(3) = 0.01;

h = colorbar(ax2);
axPosition = ax2.Position;
h.Position(1) = axPosition(1) + axPosition(3) + 0.01;
h.Position(3) = 0.015;
h.Position(4) = axPosition(4);
end