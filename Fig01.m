% Fig01: Polynya area, lifespan and number
% Original: Script/Plots/PlotPhenomenon.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\EachPolynyaPhenomenon.mat
% Original script follows.

clear; close all; clc;

% NOTE: Prepare Antarctic totals.
%% Prepare Total Antarctica
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', ...
    'AMSRSICArea', 'AMSRSICAreaCoastal')
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\EachPolynyaPhenomenon.mat', ...
    'EachCoastalPolynyaArea', 'EachPolynyaArea')
EachPolynyaArea = EachPolynyaArea .* 6.25 .* 6.25;
EachCoastalPolynyaArea = EachCoastalPolynyaArea .* 6.25 .* 6.25;
EachCoastalPolynyaArea(EachCoastalPolynyaArea == 0) = NaN;
EachCoastalPolynyaArea = reshape(EachCoastalPolynyaArea, ...
    214, 20, size(EachCoastalPolynyaArea, 2));

% Number
PolynyaNum(2, :) = sum(any(reshape(EachPolynyaArea, 214, 20, 174), 1), 3);
PolynyaNum(1, :) = sum(any(reshape(EachCoastalPolynyaArea, 214, 20, 158), 1), 3);
PolynyaNum(2, :) = PolynyaNum(2, :) - PolynyaNum(1, :);

% Lifespan
temp = EachCoastalPolynyaArea;
temp = double(~isnan(temp));
temp = nansum(temp, 1);
temp(temp == 0) = NaN;
CoastalPolynyaLifespan= squeeze(nanmean(temp, 3));

% Freq Polynya Lifespan
FreqCoastalPolynya = ~isnan(EachCoastalPolynyaArea);
FreqCoastalPolynya(:, 9 : 10, :) = [];
FreqCoastalPolynya = squeeze(all(any(FreqCoastalPolynya, 1), 2)); % which is freq polynays
EachFrequentPolynyaArea = ...
    EachCoastalPolynyaArea(:, :, FreqCoastalPolynya);
temp = double(~isnan(EachFrequentPolynyaArea));
temp = nansum(temp, 1);
temp(temp == 0) = NaN;
FreqPolynyaLifespan= squeeze(nanmean(temp, 3));

% Size
CoastalPolynyaSize = EachCoastalPolynyaArea;
CoastalPolynyaSize = permute(CoastalPolynyaSize, [1, 3, 2]);
CoastalPolynyaSize = squeeze(nanmean(nanmean(CoastalPolynyaSize, 1), 2));

% Freq Polynya Size
FreqCoastalPolynya = ~isnan(EachCoastalPolynyaArea);
FreqCoastalPolynya(:, 9 : 10, :) = [];
FreqCoastalPolynya = squeeze(all(any(FreqCoastalPolynya, 1), 2)); % which is freq polynays
EachFrequentPolynyaArea = ...
    EachCoastalPolynyaArea(:, :, FreqCoastalPolynya);
temp = EachFrequentPolynyaArea;
temp = permute(temp, [1, 3, 2]);
temp(temp == 0) = NaN;
FrequentPolynyaSize = squeeze(nanmean(nanmean(temp, 1), 2));

%% Plot Area
% Total
figure
ax1 = subplot(6, 1, 1);

yyaxis left

PlotDatatemp = nanmean(AMSRSICArea, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); NaN; ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
Year = [Year(1 : 8), NaN, Year(9 : end)];
h = plot(Year, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', 'k', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', 'k');
hold on
PlotDatatemp = nanmean(AMSRSICArea, 2);
PlotDatatemp = PlotDatatemp(8 : 11);
h = plot(2010 : 2013, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', 'k', 'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 3.5);

hold on

PlotDatatemp = nanmean(AMSRSICArea, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', 'k', ...
    'Marker', 'None')

set(gca, 'xlim', [2002,2023], 'ylim', [52000, 129000], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 60000 : 20000 : 160000, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')
ax1.YAxis(1).Exponent = 4;
ylabel('Polynyas area (\times10^4 km^2)', 'FontSize', 8)

% Coastal
PlotDatatemp = nanmean(AMSRSICAreaCoastal, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); NaN; ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
Year = [Year(1 : 8), NaN, Year(9 : end)];
h = plot(Year, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.32, 0.3, 0], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0.32, 0.3, 0]);
hold on
PlotDatatemp = nanmean(AMSRSICAreaCoastal, 2);
PlotDatatemp = PlotDatatemp(8 : 11);
h = plot(2010 : 2013, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.32, 0.3, 0], 'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 3.5);

hold on

PlotDatatemp = nanmean(AMSRSICAreaCoastal, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.3, 0.3, 0], ...
    'Marker', 'None')

% Open-ocean
yyaxis right

AMSRSICAreaOpenOcean = AMSRSICArea - AMSRSICAreaCoastal;
PlotDatatemp = nanmean(AMSRSICAreaOpenOcean, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); NaN; ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
Year = [Year(1 : 8), NaN, Year(9 : end)];
h = plot(Year, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.71, 0.7, 0.68], ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', [0.71, 0.7, 0.68]);
hold on
PlotDatatemp = nanmean(AMSRSICAreaOpenOcean, 2);
PlotDatatemp = PlotDatatemp(8 : 11);
h = plot(2010 : 2013, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.71, 0.7, 0.68], 'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 3.5);

hold on

PlotDatatemp = nanmean(AMSRSICAreaOpenOcean, 2);
PlotDatatemp = [PlotDatatemp(1 : 8); ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.71, 0.7, 0.68])

set(gca, 'xlim', [2002,2023], 'ylim', [0, 77000], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 20000 : 160000, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

ax1.Position(4) = 0.15;

%% Plot Numbers
ax2 = subplot(6, 1, 2);

yyaxis left

PlotDatatemp = PolynyaNum;
PlotDatatemp = [PlotDatatemp(:, 1 : 8), nan(2), ...
    PlotDatatemp(:, 11 : end)];
Year = 2003 : 2022;
h = bar(Year, PlotDatatemp, 'stacked');
for i = 1 : 2
h(i).BarWidth = 0.6;
h(i).LineStyle = 'None';
h(i).FaceAlpha = 0.9;
end
h(1).FaceColor = [0.32, 0.3, 0];
h(2).FaceColor = [0.71, 0.7, 0.68];
hold on
PlotDatatemp = PolynyaNum;
PlotDatatemp = PlotDatatemp(:, [9, 10]);
Year = [2011, 2012];
h = bar(Year, PlotDatatemp', 'stacked');
for i = 1 : 2
h(i).BarWidth = 0.6;
h(i).LineStyle = 'None';
h(i).FaceAlpha = 0.9;
end
h(1).FaceColor = [0.32, 0.3, 0];
h(2).FaceColor = [0.71, 0.7, 0.68];

hold on

PlotDatatemp = PolynyaNum(1, :);
PlotDatatemp = [PlotDatatemp(1 : 8), ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.32, 0.3, 0], 'Marker', 'None')

PlotDatatemp = PolynyaNum(1, :) + PolynyaNum(2, :);
PlotDatatemp = [PlotDatatemp(1 : 8), ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.71, 0.7, 0.68], 'Marker', 'None')

set(gca, 'xlim', [2002,2023], 'ylim', [70, 130], ...
    'xtick', 1995 : 5 : 2020, 'ytick', -20 : 20 : 200, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')
ylabel('Polynyas quantity anomaly', 'FontSize', 8)

yyaxis right

set(gca, 'xlim', [2002,2023], 'ylim', [70, 130], ...
    'xtick', 1995 : 5 : 2020, 'ytick', -20 : 20 : 200, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

%% Plot Polynya Size
ax3 = subplot(6, 1, 3);
% skipped

%% Plot Polynya Lifespan
ax4 = subplot(6, 1, 4);

% All annual life-span

yyaxis left

PlotDatatemp = CoastalPolynyaLifespan';
PlotDatatemp = [PlotDatatemp(1 : 8); NaN;...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
Year = [Year(1 : 8), NaN, Year(9 : end)];
h = plot(Year, PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.32, 0.3, 0], ...
    'Marker', 'x', 'MarkerSize', 7, 'MarkerFaceColor', [0.32, 0.3, 0]);
hold on
PlotDatatemp = CoastalPolynyaLifespan';
PlotDatatemp = PlotDatatemp([8, 11]);
h = plot([2010, 2013], PlotDatatemp);
set(h, 'LineWidth', 1.2, 'Color', [0.32, 0.3, 0], 'LineStyle', '--', ...
    'Marker', 'x', 'MarkerSize', 7);

hold on

PlotDatatemp = CoastalPolynyaLifespan';
PlotDatatemp = [PlotDatatemp(1 : 8); ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.32, 0.3, 0], ...
    'Marker', 'None')

set(gca, 'xlim', [2002,2023], 'ylim', [91, 113], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 5 : 200, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

% Freq polynyas life-span

yyaxis right

PlotDatatemp = FreqPolynyaLifespan;
PlotDatatemp = [PlotDatatemp(1 : 8), NaN, ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
Year = [Year(1 : 8), NaN, Year(9 : end)];
h = plot(Year, PlotDatatemp);
set(h, 'LineWidth', 1, 'Color', [0.65, 0.6, 0.4], 'LineStyle', '-', ...
    'Marker', 'x', 'MarkerSize', 7, 'MarkerFaceColor', [0.65, 0.6, 0.4]);
hold on
PlotDatatemp = FreqPolynyaLifespan;
PlotDatatemp = PlotDatatemp([8, 11]);
h = plot([2010, 2013], PlotDatatemp);
set(h, 'LineWidth', 1, 'Color', [0.65, 0.6, 0.4], 'LineStyle', '--', ...
    'Marker', 'x', 'MarkerSize', 7);

hold on

PlotDatatemp = FreqPolynyaLifespan;
PlotDatatemp = [PlotDatatemp(1 : 8), ...
    PlotDatatemp(11 : end)];
Year = [2003 : 2010, 2013 : 2022];
h = polyplot(Year, PlotDatatemp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.65, 0.6, 0.4], ...
    'Marker', 'None')

set(gca, 'xlim', [2002,2023], 'ylim', [120, 165], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 5 : 200, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')
ylabel('Polynyas area (\times10^4 km^2)', 'FontSize', 8)

%% Plot Polynya Events

ax5 = subplot(6, 1, 5);

% skipped

%% Plot Polynya Event Lifespan

ax6 = subplot(6, 1, 6);

% skipped

%% Print Figure
set(gcf, 'Unit', 'centimeters', 'Position', [5, 1, 9.5, 17])
AxShareTick('ax', [ax2, ax3, ax4, ax5, ax6])
ax2.Position(4) = ax2.Position(4) .* 0.8;
Figure1subPosition = ax3.Position;
% PrintEPS('size', [10.5, 17.5])

% NOTE: Prepare regional data.
%% Prepare Regional
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', ...
    'AMSRSICAreaRegion');
AMSRSICAreaRegion = cat(3, sum(AMSRSICAreaRegion(:, :, 4 : 5), 3), ...
    sum(AMSRSICAreaRegion(:, :, 1 : 3), 3));

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\EachPolynyaPhenomenon.mat', ...
    'EachCoastalPolynyaArea', 'PolynyaIDs')
EachCoastalPolynyaArea(EachCoastalPolynyaArea == 0) = NaN;
EachCoastalPolynyaArea = reshape(EachCoastalPolynyaArea, ...
    214, size(EachCoastalPolynyaArea, 1) ./ 214, []);

% Number
RegionEdge = [160, 300];
CoastalPolynyaIDs = PolynyaIDs(2 : end);
CoastalPolynyaIDs(mod(CoastalPolynyaIDs, 2) == 1) = [];
PolynyaLontemp = floor(mod(CoastalPolynyaIDs, 10000000) ./ 1000) ./ 10;
EachCoastalPolynyaAreaRegion{2} = ...
    EachCoastalPolynyaArea(:, :, PolynyaLontemp <= RegionEdge(1) | PolynyaLontemp > RegionEdge(2));
EachCoastalPolynyaAreaRegion{1} = ...
    EachCoastalPolynyaArea(:, :, PolynyaLontemp <= RegionEdge(2) & PolynyaLontemp > RegionEdge(1));
clear PolynyaLontemp
for i = 1 : 2
    CoastalPolynyaNumRegion(:, i) = sum(any(EachCoastalPolynyaAreaRegion{i}, 1), 3);
end

% Lifespan
RegionEdge = [160, 300];
CoastalPolynyaIDs = PolynyaIDs(2 : end);
CoastalPolynyaIDs(mod(CoastalPolynyaIDs, 2) == 1) = [];
PolynyaLontemp = floor(mod(CoastalPolynyaIDs, 10000000) ./ 1000) ./ 10;

temp = EachCoastalPolynyaArea(:, :, ...
    (PolynyaLontemp <= RegionEdge(2) & PolynyaLontemp > RegionEdge(1)));
temp = double(~isnan(temp));
temp = nansum(temp, 1);
LifespanRegion(:, 1) = squeeze(nanmean(temp, 3));
temp = EachCoastalPolynyaArea(:, :, ...
    (PolynyaLontemp <= RegionEdge(1) | PolynyaLontemp > RegionEdge(2)));
temp = double(~isnan(temp));
temp = nansum(temp, 1);
LifespanRegion(:, 2) = squeeze(nanmean(temp, 3));

% Freq Polynyas Lifespan
FreqCoastalPolynya = ~isnan(EachCoastalPolynyaArea);
FreqCoastalPolynya(:, 9 : 10, :) = [];
FreqCoastalPolynya = squeeze(all(any(FreqCoastalPolynya, 1), 2)); % which is freq polynays

RegionEdge = [160, 300];
CoastalPolynyaIDs = PolynyaIDs(2 : end);
CoastalPolynyaIDs(mod(CoastalPolynyaIDs, 2) == 1) = [];
PolynyaLontemp = floor(mod(CoastalPolynyaIDs, 10000000) ./ 1000) ./ 10;

temp = EachCoastalPolynyaArea(:, :, FreqCoastalPolynya & ...
    (PolynyaLontemp <= RegionEdge(2) & PolynyaLontemp > RegionEdge(1)));
temp = double(~isnan(temp));
temp = nansum(temp, 1);
FreqPolynyaLifespanRegion(:, 1) = squeeze(nanmean(temp, 3));
temp = EachCoastalPolynyaArea(:, :, FreqCoastalPolynya & ...
    (PolynyaLontemp <= RegionEdge(1) | PolynyaLontemp > RegionEdge(2)));
temp = double(~isnan(temp));
temp = nansum(temp, 1);
FreqPolynyaLifespanRegion(:, 2) = squeeze(nanmean(temp, 3));

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', ...
    'PolynyaFrequenceTrend')
DEEPLon = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lon'));
DEEPLat = double(ncread('G:\DEEP-AAShare\SIC60_6.25km_20d\LonLat.nc', 'Lat'));

%% Plot Regional
figure
cb = bwr(256);
cb = cb(17 : end - 16, :);
cb([81 : 2 : 111, 114 : 2 : 144], :) = [];
cb([86 : 95, 98 : 107], :) = [];
subplot(1, 2, 1)
m_proj('Equidistant Cylindrical', 'lon', [160, 300], 'lat', [-80, -60])
h = m_pcolor(DEEPLon, DEEPLat, PolynyaFrequenceTrend);
set(h, 'LineStyle', 'None')
colormap(cb)
set(gca, 'Clim', [-3.5, 3.5])
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('fontsize', 8, 'ytick', -80 : 10 : -30, 'tickdir', 'out')
DEEPLon(DEEPLon > 180) = DEEPLon(DEEPLon > 180) - 360;
subplot(1, 2, 2)
m_proj('Equidistant Cylindrical', 'lon', [-60, 160], 'lat', [-80, -60])
h = m_pcolor(DEEPLon, DEEPLat, PolynyaFrequenceTrend);
set(h, 'LineStyle', 'None')
colormap(cb)
set(gca, 'Clim', [-3.5, 3.5])
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('fontsize', 8, 'ytick', -80 : 10 : -30, 'tickdir', 'out')
set(gcf, 'Units', 'centimeters', 'Position', [5, 5, 16, 2.5])

h = colorbar;
h.Position = [0.9, 0.2, 0.01, 0.7];
ColorbarArrowOuter

% PrintEPS('size', [16, 2])

clear ax1 ax2 ax3 ax4
figure
for i = 1 : 2
eval(['ax', num2str(i), '=subplot(2, 2, i);'])
yyaxis left
hold on
Year = [2003 : 2010, NaN, 2013 : 2022];
temp = nanmean(AMSRSICAreaRegion(:, :, i), 2);
temp = [temp(1 : 8); NaN; temp(11 : 20)];
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0.32, 0.3, 0], 'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', [0.32, 0.3, 0]);
Year = [2010, 2013];
temp = nanmean(AMSRSICAreaRegion(:, :, i), 2);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0.32, 0.3, 0], 'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 2.5);
Year = [2003 : 2010, 2013 : 2022];
temp = nanmean(AMSRSICAreaRegion(:, :, i), 2);
temp = [temp(1 : 8); temp(11 : 20)];
h = polyplot(Year, temp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.32, 0.3, 0], ...
    'Marker', 'None')
set(gca, 'xlim', [2002,2023], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 1e4 : 2e5, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', 'box', 'on')

yyaxis right
hold on
Year = [2003 : 2010, NaN, 2013 : 2022];
temp = FreqPolynyaLifespanRegion(:, i);
temp = [temp(1 : 8); NaN; temp(11 : 20)];
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0.65, 0.6, 0.4], 'LineStyle', '-', ...
    'Marker', 'x', 'MarkerSize', 5, 'MarkerFaceColor', [0.65, 0.6, 0.4]);
Year = [2010, 2013];
temp = FreqPolynyaLifespanRegion(:, i);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0.65, 0.6, 0.4], 'LineStyle', '--', ...
    'Marker', 'x', 'MarkerSize', 5);
Year = [2003 : 2010, 2013 : 2022];
temp = FreqPolynyaLifespanRegion(:, i);
temp = [temp(1 : 8); temp(11 : 20)];
h = polyplot(Year, temp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.65, 0.6, 0.4], ...
    'Marker', 'None')
set(gca, 'xlim', [2002,2023], ...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 20 : 3000, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

eval(['ax', num2str(i + 2), '=subplot(2, 2, i + 2);'])
hold on
Year = [2003 : 2010, NaN, 2013 : 2022];
temp = CoastalPolynyaNumRegion(:, i);
temp = [temp(1 : 8); NaN; temp(11 : 20)];
h = bar(Year, temp);
h.BarWidth = 0.7;
h.LineStyle = 'None';
h.FaceColor = [0.32, 0.3, 0];
h.FaceAlpha = 0.9;
Year = [2011, 2012];
temp = CoastalPolynyaNumRegion(:, i);
temp = temp([9, 10]);
h = bar(Year, temp);
h.BarWidth = 0.7;
h.LineStyle = 'None';
h.FaceColor = [0.32, 0.3, 0];
h.FaceAlpha = 0.9;
Year = [2003 : 2010, 2013 : 2022];
temp = CoastalPolynyaNumRegion(:, i);
temp = [temp(1 : 8); temp(11 : 20)];
h = polyplot(Year, temp, ...
    'xPlotValue', [2002.5, 2022.5]);
set(h, 'LineStyle', ':', 'color', [0.32, 0.3, 0], ...
    'Marker', 'None')
set(gca, 'xlim', [2002,2023],...
    'xtick', 1995 : 5 : 2020, 'ytick', 0 : 10 : 100, ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out', 'box', 'on')
end
set(gcf, 'Unit', 'centimeters', 'Position', [5, 1, 17, 17])
for i = 1 : 2
    eval(['ax', num2str(i), '.Position(4) = Figure1subPosition(4) .* 0.9;']);
end
for i = 3 : 4
    eval(['ax', num2str(i), '.Position(4) = Figure1subPosition(4) .* 0.7;']);
end
ax2.YAxis(1).Limits = [5.3e4, 8.1e4];
ax2.YAxis(2).Limits = [110, 180];
ax1.YAxis(1).Limits = [1.3e4, 4.4e4];
ax1.YAxis(2).Limits = [90, 160];
ax4.YLim = [50, 80];
ax4.YAxisLocation = 'right';
ax3.YLim = [20, 40];
ax4.Position(4) = ax4.Position(4) - 0.02;
ax3.Position(4) = ax3.Position(4) - 0.02;
% PrintEPS('size', [9.8, 10])

% NOTE: Prepare seasonal data.
%% Prepare Seasonal

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\phenomenon.mat', ...
    'AMSRSICArea', 'AMSRSICAreaCoastalSeason');
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\EachPolynyaPhenomenon.mat', ...
    'EachCoastalPolynyaArea');

EachCoastalPolynyaArea(EachCoastalPolynyaArea == 0) = NaN;
EachCoastalPolynyaArea = reshape(EachCoastalPolynyaArea, ...
    214, 20, size(EachCoastalPolynyaArea, 2));

% Lifespan
temp = EachCoastalPolynyaArea;
temp = double(~isnan(temp));
temp = nansum(temp(1 : 61, :, :), 1);
temp(temp == 0) = NaN;
CoastalPolynyaLifespanSeason(:, 1) = squeeze(nanmean(temp, 3)) ./ ...
    nansum(~isnan(AMSRSICArea(:, 1 : 61)), 2)';
temp = EachCoastalPolynyaArea;
temp = double(~isnan(temp));
temp = nansum(temp(62 : 153, :, :), 1);
temp(temp == 0) = NaN;
CoastalPolynyaLifespanSeason(:, 2) = squeeze(nanmean(temp, 3)) ./ ...
    nansum(~isnan(AMSRSICArea(:, 62 : 153)), 2)';
temp = EachCoastalPolynyaArea;
temp = double(~isnan(temp));
temp = nansum(temp(154 : end, :, :), 1);
temp(temp == 0) = NaN;
CoastalPolynyaLifespanSeason(:, 3) = squeeze(nanmean(temp, 3)) ./ ...
    nansum(~isnan(AMSRSICArea(:, 154 : end)), 2)';
CoastalPolynyaLifespanSeason = CoastalPolynyaLifespanSeason .* 100;

% Freq polynyas Lifespan
FreqCoastalPolynya = ~isnan(EachCoastalPolynyaArea);
FreqCoastalPolynya(:, 9 : 10, :) = [];
FreqCoastalPolynya = squeeze(all(any(FreqCoastalPolynya, 1), 2)); % which is freq polynays
temp = EachCoastalPolynyaArea(:, :, FreqCoastalPolynya);
temp = double(~isnan(temp));
temp = nansum(temp(1 : 61, :, :), 1);
% temp(temp == 0) = NaN;
FreqPolynyaLifespanSeason(:, 1) = squeeze(nanmean(temp, 3));
temp = EachCoastalPolynyaArea(:, :, FreqCoastalPolynya);
temp = double(~isnan(temp));
temp = nansum(temp(62 : 153, :, :), 1);
% temp(temp == 0) = NaN;
FreqPolynyaLifespanSeason(:, 2) = squeeze(nanmean(temp, 3));
temp = EachCoastalPolynyaArea(:, :, FreqCoastalPolynya);
temp = double(~isnan(temp));
temp = nansum(temp(154 : end, :, :), 1);
% temp(temp == 0) = NaN;
FreqPolynyaLifespanSeason(:, 3) = squeeze(nanmean(temp, 3));

% Number
temp = EachCoastalPolynyaArea(1 : 61, :, :);
PolynyaNumFreqSeason(:, 1) = squeeze(sum(any(~isnan(temp), 1), 3));
temp = EachCoastalPolynyaArea(62 : 153, :, :);
PolynyaNumFreqSeason(:, 2) = squeeze(sum(any(~isnan(temp), 1), 3));
temp = EachCoastalPolynyaArea(154 : end, :, :);
PolynyaNumFreqSeason(:, 3) = squeeze(sum(any(~isnan(temp), 1), 3));

% NOTE: Plot seasonal data.
%% Plot Seasonal
figure
Color = [0.8, 0.6, 0; ...
         0.1, 0.6, 0.8; ...
         0.1, 0.5, 0.3];
ax1 = subplot(3, 1, 1);
for i = 1 : 3
    hold on
    Year = [2003 : 2010, NaN, 2013 : 2022];
    temp = AMSRSICAreaCoastalSeason(:, i);
    temp = [temp(1 : 8); NaN; temp(11 : 20)];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '-', ...
        'Marker', 'o', 'MarkerSize', 1.8, 'MarkerFaceColor', Color(i, :));
    Year = [2010, 2013];
    temp = AMSRSICAreaCoastalSeason(:, i);
    temp = [temp([8, 11])];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '--', ...
        'Marker', 'o', 'MarkerSize', 1.8);
    Year = [2003 : 2010, 2013 : 2022];
    temp = AMSRSICAreaCoastalSeason(:, i);
    temp = [temp(1 : 8); temp(11 : 20)];
    h = polyplot(Year, temp, ...
        'xPlotValue', [2002.5, 2022.5]);
    set(h, 'LineWidth', 1, 'LineStyle', ':', 'color', Color(i, :), ...
        'Marker', 'None')
    set(gca, 'xlim', [2002,2023], ...
        'xtick', [1995 : 5 : 2020], 'ytick', 0 : 2e4 : 2e5, ...
        'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
        'tickdir', 'out', 'box', 'on')
end
ax1.YAxis(1).Exponent = 4;

ax2 = subplot(3, 1, 2);
for i = 1 : 3
    hold on
    Year = [2003 : 2010, NaN, 2013 : 2022];
    temp = FreqPolynyaLifespanSeason(:, i);
    temp = [temp(1 : 8); NaN; temp(11 : 20)];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '-', ...
        'Marker', 'x', 'MarkerSize', 4, 'MarkerFaceColor', Color(i, :));
    Year = [2010, 2013];
    temp = FreqPolynyaLifespanSeason(:, i);
    temp = [temp([8, 11])];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '--', ...
        'Marker', 'x', 'MarkerSize', 4);
    Year = [2003 : 2010, 2013 : 2022];
    temp = FreqPolynyaLifespanSeason(:, i);
    temp = [temp(1 : 8); temp(11 : 20)];
    h = polyplot(Year, temp, ...
        'xPlotValue', [2002.5, 2022.5]);
    set(h, 'LineWidth', 1, 'LineStyle', ':', 'color', Color(i, :), ...
        'Marker', 'None')
    set(gca, 'xlim', [2002,2023], 'ylim', [35, 70], ...
        'xtick', [1995 : 5 : 2020], 'ytick', 0 : 10 : 3000, ...
        'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
        'tickdir', 'out', 'box', 'on')
end

ax3 = subplot(3, 1, 3);
for i = 1 : 3
    hold on
    Year = [2003 : 2010, NaN, 2013 : 2022];
    temp = PolynyaNumFreqSeason(:, i);
    temp = [temp(1 : 8); NaN; temp(11 : 20)];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '-', ...
        'Marker', 's', 'MarkerSize', 2, 'MarkerFaceColor', Color(i, :));
    Year = [2010, 2013];
    temp = PolynyaNumFreqSeason(:, i);
    temp = [temp([8, 11])];
    h = plot(Year, temp);
    set(h, 'LineWidth', 0.8, 'Color', Color(i, :), 'LineStyle', '--', ...
        'Marker', 's', 'MarkerSize', 2);
    Year = [2003 : 2010, 2013 : 2022];
    temp = PolynyaNumFreqSeason(:, i);
    temp = [temp(1 : 8); temp(11 : 20)];
    h = polyplot(Year, temp, ...
        'xPlotValue', [2002.5, 2022.5]);
    set(h, 'LineWidth', 1, 'LineStyle', ':', 'color', Color(i, :), ...
        'Marker', 'None')
    set(gca, 'xlim', [2002,2023], 'ylim', [55, 100], ...
        'xtick', [1995 : 5 : 2020], 'ytick', 0 : 10 : 3000, ...
        'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
        'tickdir', 'out', 'box', 'on')
end

% PrintEPS('size', [5.2, 9.7])

%%
AMSRSICArea1 = AMSRSICArea(1 : 10, :);
AMSRSICArea1 = AMSRSICArea1(:);
AMSRSICArea2 = AMSRSICArea(11 : end, :);
AMSRSICArea2 = AMSRSICArea2(:);
BinEdge = 0 : 1e4 : 30e4;
for i = 1 : length(BinEdge) - 1
    temp = AMSRSICArea1 >= BinEdge(i) & AMSRSICArea1 < BinEdge(i + 1);
    AMSRSICArea1hist(i) = sum(double(temp));
    temp = AMSRSICArea2 >= BinEdge(i) & AMSRSICArea2 < BinEdge(i + 1);
    AMSRSICArea2hist(i) = sum(double(temp));
end
AMSRSICArea1hist = AMSRSICArea1hist ./ sum(AMSRSICArea1hist);
AMSRSICArea2hist = AMSRSICArea2hist ./ sum(AMSRSICArea2hist);

pd = fitdist(AMSRSICArea1, 'Gamma');
AMSRSICArea1pdf = pdf(pd, BinEdge(1) : 1e3 : BinEdge(end));
pd = fitdist(AMSRSICArea2, 'Gamma');
AMSRSICArea2pdf = pdf(pd, BinEdge(1) : 1e3 : BinEdge(end));


figure

subplot(1, 3, 1)

yyaxis left

h = bar(BinEdge(1 : end - 1) + 5e3, AMSRSICArea1hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0.8, 0.2, 0];
h.FaceAlpha = 0.3;

hold on

h = bar(BinEdge(1 : end - 1) + 5e3, AMSRSICArea2hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0, 0.2, 0.8];
h.FaceAlpha = 0.3;

set(gca, 'xlim', [0, 3e5], 'ylim', [0, 0.13], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

yyaxis right

h = plot(BinEdge(1) : 1e3 : BinEdge(end), AMSRSICArea1pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0.7, 0, 0])
hold on
h = plot(BinEdge(1) : 1e3 : BinEdge(end), AMSRSICArea2pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0, 0, 0.7])

set(gca, 'xlim', [0, 3e5], 'ylim', [0, 1.3e-5], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

%

PolynyaNum = double(EachCoastalPolynyaArea > 0);
PolynyaNum = sum(double(PolynyaNum), 3);
PolynyaNum(PolynyaNum == 0) = NaN;
PolynyaNum1 = PolynyaNum(:, 1 : 10);
PolynyaNum1 = PolynyaNum1(:);
PolynyaNum2 = PolynyaNum(:, 11 : end);
PolynyaNum2 = PolynyaNum2(:);
BinEdge = 0 : 2 : 80;
for i = 1 : length(BinEdge) - 1
    temp = PolynyaNum1 >= BinEdge(i) & PolynyaNum1 < BinEdge(i + 1);
    PolynyaNum1hist(i) = sum(double(temp));
    temp = PolynyaNum2 >= BinEdge(i) & PolynyaNum2 < BinEdge(i + 1);
    PolynyaNum2hist(i) = sum(double(temp));
end
PolynyaNum1hist = PolynyaNum1hist ./ sum(PolynyaNum1hist);
PolynyaNum2hist = PolynyaNum2hist ./ sum(PolynyaNum2hist);

pd = fitdist(PolynyaNum1, 'Normal');
PolynyaNum1pdf = pdf(pd, BinEdge(1) : 0.2 : BinEdge(end));
pd = fitdist(PolynyaNum2, 'Normal');
PolynyaNum2pdf = pdf(pd, BinEdge(1) : 0.2 : BinEdge(end));

subplot(1, 3, 2)

yyaxis left

h = bar(BinEdge(1 : end - 1) + 1, PolynyaNum1hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0.8, 0.2, 0];
h.FaceAlpha = 0.3;

hold on

h = bar(BinEdge(1 : end - 1) + 1, PolynyaNum2hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0, 0.2, 0.8];
h.FaceAlpha = 0.3;

set(gca, 'xlim', [0, 90], 'ylim', [0, 0.12], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

yyaxis right

h = plot(BinEdge(1) : 0.2 : BinEdge(end), PolynyaNum1pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0.7, 0, 0])
hold on
h = plot(BinEdge(1) : 0.2 : BinEdge(end), PolynyaNum2pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0, 0, 0.7])

set(gca, 'xlim', [0, 90], 'ylim', [0, 0.06], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

%

PolynyaSize = AMSRSICArea ./ PolynyaNum';
PolynyaSize1 = PolynyaSize(1 : 10, :);
PolynyaSize1 = PolynyaSize1(:);
PolynyaSize2 = PolynyaSize(11 : end, :);
PolynyaSize2 = PolynyaSize2(:);
BinEdge = 0 : 200 : 6000;
for i = 1 : length(BinEdge) - 1
    temp = PolynyaSize1 >= BinEdge(i) & PolynyaSize1 < BinEdge(i + 1);
    PolynyaSize1hist(i) = sum(double(temp));
    temp = PolynyaSize2 >= BinEdge(i) & PolynyaSize2 < BinEdge(i + 1);
    PolynyaSize2hist(i) = sum(double(temp));
end
PolynyaSize1hist = PolynyaSize1hist ./ sum(PolynyaSize1hist);
PolynyaSize2hist = PolynyaSize2hist ./ sum(PolynyaSize2hist);

pd = fitdist(PolynyaSize1, 'Gamma');
PolynyaSize1pdf = pdf(pd, BinEdge(1) : 0.2 : BinEdge(end));
pd = fitdist(PolynyaSize2, 'Gamma');
PolynyaSize2pdf = pdf(pd, BinEdge(1) : 0.2 : BinEdge(end));

subplot(1, 3, 3)

yyaxis left

h = bar(BinEdge(1 : end - 1) + 1, PolynyaSize1hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0.8, 0.2, 0];
h.FaceAlpha = 0.3;

hold on

h = bar(BinEdge(1 : end - 1) + 1, PolynyaSize2hist);
h.BarWidth = 1;
h.EdgeColor = [0.3, 0.3, 0.3];
h.FaceColor = [0, 0.2, 0.8];
h.FaceAlpha = 0.3;

set(gca, 'xlim', [0, 6000], 'ylim', [0, 0.12], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

yyaxis right

h = plot(BinEdge(1) : 0.2 : BinEdge(end), PolynyaSize1pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0.7, 0, 0])
hold on
h = plot(BinEdge(1) : 0.2 : BinEdge(end), PolynyaSize2pdf);
set(h, 'LineWidth', 1.2, 'LineStyle', '-', 'Color', [0, 0, 0.7])

set(gca, 'xlim', [0, 6000], 'ylim', [0, 6e-4], ...
    'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
    'tickdir', 'out')

set(gcf, 'Unit', 'centimeters', 'Position', [5, 1, 13, 4.2])
% PrintEPS('size', [12, 4.5])

%%

figure
for i = 1 : 5
    eval(['ax', num2str(i), '=subplot(6, 1, i + 1);']);
    PlotAreaRegionYear = [AMSRSICAreaRegionYear(1 : 8, i); NaN; ...
        AMSRSICAreaRegionYear(11 : end, i)];
    Year = [2003 : 2010, 2013 : 2022];
    Year = [Year(1 : 8), NaN, Year(9 : end)];
    h = plot(Year, PlotAreaRegionYear);
    set(h, 'LineWidth', 1, 'Color', [0.7, 0, 0], ...
        'Marker', 'o', 'MarkerSize', 2);
    hold on
    
    PlotAreaRegionYear = AMSRSICAreaRegionYear(8 : 11, i);
    h = plot(2010 : 2013, PlotAreaRegionYear);
    set(h, 'LineWidth', 1, 'Color', [0.7, 0, 0], 'LineStyle', '--', ...
        'Marker', 'o', 'MarkerSize', 2, 'MarkerFaceColor', [1, 0.6, 0.6]);
    hold on
    
    Year = [2003 : 2010, 2013 : 2022];
    temp = [AMSRSICAreaRegionYear(1 : 8, i); ...
        AMSRSICAreaRegionYear(11 : end, i)];
    p = polyfit(Year, temp, 1);
    x1 = [2002.5, 2022.5];
    y1 = polyval(p,x1);
    h = plot(x1, y1);
    set(h, 'LineStyle', ':', 'Marker', 'None', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 0.75)
    y1 = polyval(p,Year);
    [~, p] = corrcoef(y1, temp);
    disp([RegionName{i}, ' area trend:  ' num2str(p(1)), ' km^2/yr p=', num2str(p(2))])
    
    set(gca, 'xlim', [2002,2023], ...
        'xtick', [1995 : 5 : 2020], 'ytick', 0 : 5000 : 50000, ...
        'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
        'tickdir', 'out')
end

set(ax2, 'ylim', [5000, 20000])
set(ax3, 'ylim', [16000, 34000])
set(ax4, 'ylim', [23000, 42000])
set(ax5, 'ylim', [5000, 30000])
set(ax6, 'ylim', [5000, 23000])

AxShareTick('ax', [ax2, ax3, ax4, ax5, ax6], 'Gap', [0, 0])

ax1.Position(4) = ax2.Position(4);

% PrintEPS('size', [7.5, 9.5])

%%
figure
ax1 = subplot(6, 1, 1);
ax2 = subplot(6, 1, 2);
ax3 = subplot(6, 1, 3);

for i = 1 : 3
    eval(['ax', num2str(i + 3), '=subplot(6, 1, i + 3);']);
    Year = 2003 : 2022;
    h = plot(Year, AMSRSICAreaCoastalSeason(:, i));
    set(h, 'LineWidth', 1, 'Color', [0.6, 0, 0], ...
        'Marker', 'o', 'MarkerSize', 2, 'MarkerFaceColor', [0.6, 0, 0]);
    
    hold on
    Year = 2003 : 2022;
    AMSRSICAreaCoastalSeasontemp = AMSRSICAreaCoastalSeason(:, i);
    Year(isnan(AMSRSICAreaCoastalSeasontemp)) = [];
    AMSRSICAreaCoastalSeasontemp(isnan(AMSRSICAreaCoastalSeasontemp)) = [];
    p = polyfit(Year, AMSRSICAreaCoastalSeasontemp, 1);
    x1 = [2002.5, 2022.5];
    y1 = polyval(p,x1);
    h = plot(x1, y1);
    set(h, 'LineStyle', ':', 'Marker', 'None', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 0.75)
    disp(['Seasonal polynya area trend:  ' num2str(p(1)), ' km^2/yr'])
    y1 = polyval(p,Year);
    [~, p] = corrcoef(y1, AMSRSICAreaCoastalSeasontemp);
    disp(['Seasonal area trend:  ' num2str(p(1)), ' km^2/yr p=', num2str(p(2))])
    
    set(gca, 'xlim', [2002,2023], ...
        'xtick', [1995 : 5 : 2020], 'ytick', 50000 : 50000 : 150000, ...
        'FontSize', 8, 'YColor', [0.15, 0.15, 0.15], ...
        'tickdir', 'out')
    eval(['ax', num2str(i + 3), '.YAxis.Exponent = 4']);
end

set(ax4, 'ylim', [60000, 160000]);
set(ax5, 'ylim', [30000, 150000]);
set(ax6, 'ylim', [70000, 160000]);
ylabel('Polynyas area (\times10^4 km^2)', 'FontSize', 8)

AxShareTick('ax', [ax2, ax3, ax4, ax5, ax6], 'Gap', [0, 0])

ax1.Position(4) = ax2.Position(4);

% PrintEPS('size', [7.5, 9.5])