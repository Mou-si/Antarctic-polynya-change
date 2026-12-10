% Fig03: Wind, pressure and sea-ice budget
% Original: Script/Plots/PlotWinterASL.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\EaxhPolynyaSICBudget_FreqArea0.05Ver.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\SICBudget_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat
% Original script follows.

%%
clear; close all; clc;

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver.mat', ...
    'IceFluxDivYearly', 'PolynyaFrequencyMaskEdge', 'PolynyaFrequencyMaskL', ...
    'DEEPLon', 'DEEPLat')
IceFluxDivYearly = IceFluxDivYearly .* 24 .* 3600 ./ 1e6;

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\EaxhPolynyaSICBudget_FreqArea0.05Ver.mat', ...
    'FluxUYearly', 'FluxVYearly')

Year = 2003 : 2022;
Year = Year([1 : 8, 11 : 20]);
for i = 1 : size(IceFluxDivYearly, 3)
    temp = IceFluxDivYearly(:, :, i);
    temp(~PolynyaFrequencyMaskEdge) = NaN;
    IceFluxDivYearly(:, :, i) = temp;
end
[IceFluxTrend, IceFluxTrendp] = CalTrend(Year, IceFluxDivYearly(:, :, [1 : 8, 11 : 20]));
IceFluxTrend2 = nanconv(IceFluxTrend, ones(5) ./ 25);
IceFluxTrend2(~PolynyaFrequencyMaskEdge) = NaN;
IceFluxTrend2p = nanconv(IceFluxTrendp, ones(5) ./ 25);
IceFluxTrend2p(~PolynyaFrequencyMaskEdge) = NaN;
IceFluxTrend2 = MergePixel(IceFluxTrend2, 4);
IceFluxTrend2p = MergePixel(IceFluxTrend2p, 4);
DEEPLon2 = MergePixel(DEEPLon, 4);
DEEPLat2 = MergePixel(DEEPLat, 4);
DEEPLon3 = DEEPLon2(~isnan(IceFluxTrend2));
DEEPLat3 = DEEPLat2(~isnan(IceFluxTrend2));
IceFluxTrend2 = IceFluxTrend2(~isnan(IceFluxTrend2));
IceFluxTrendp = IceFluxTrend2p(~isnan(IceFluxTrend2p));

Year = 2003 : 2022;
Year = Year([1 : 8, 11 : 20]);
FluxUYearly(FluxUYearly == 0) = NaN;
FluxVYearly(FluxVYearly == 0) = NaN;
[FluxUTrend, FluxUTrendp] = CalTrend(Year, FluxUYearly(:, :, [1 : 8, 11 : 20]));
[FluxVTrend, FluxVTrendp] = CalTrend(Year, FluxVYearly(:, :, [1 : 8, 11 : 20]));
[FluxUVTrend, FluxUVTrendp] = ...
    CalTrend(Year, sqrt(FluxUYearly(:, :, [1 : 8, 11 : 20]) .^ 2 + FluxVYearly(:, :, [1 : 8, 11 : 20]) .^ 2));

FluxUTrend2 = FluxUTrend .* cosd(DEEPLon) - FluxVTrend .* sind(DEEPLon);
FluxVTrend2 = FluxUTrend .* sind(DEEPLon) + FluxVTrend .* cosd(DEEPLon);

FluxUTrend2 = nanconv(FluxUTrend2, ones(20) ./ 400);
FluxVTrend2 = nanconv(FluxVTrend2, ones(20) ./ 400);

% FluxUTrend2(PolynyaFrequencyMaskL) = NaN;
% FluxVTrend2(PolynyaFrequencyMaskL) = NaN;

figure
subplot(2, 2, 1)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
hold on
[~, h] = m_contourf(DEEPLon, DEEPLat, FluxUVTrend, [-10 : 10]);
h.LineStyle = 'None';
set(gca, 'CLim', [-9, 9]);
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
hold on
FluxUTrend2(801, 801) = 1;
FluxVTrend2(801, 801) = 1;
FluxUTrend2_1 = FluxUTrend2;
FluxVTrend2_1 = FluxVTrend2;
FluxUTrend2_1(min(cat(3, FluxUTrendp, FluxVTrendp), [], 3) <= 0.05) = NaN;
FluxVTrend2_1(min(cat(3, FluxUTrendp, FluxVTrendp), [], 3) <= 0.05) = NaN;
FluxUTrend2_2 = FluxUTrend2;
FluxVTrend2_2 = FluxVTrend2;
FluxUTrend2_2(min(cat(3, FluxUTrendp, FluxVTrendp), [], 3) >= 0.05) = NaN;
FluxVTrend2_2(min(cat(3, FluxUTrendp, FluxVTrendp), [], 3) >= 0.05) = NaN;
h = m_quiverSparse(DEEPLon, DEEPLat, FluxUTrend2_1, 25, FluxVTrend2_1, 20);
set(h, 'Color', 'k', 'AutoScaleFactor', 5.5, 'LineWidth', 0.35, 'ShowArrowHead', 'off');
h = m_quiverSparse(DEEPLon, DEEPLat, FluxUTrend2_2, 25, FluxVTrend2_2, 20);
set(h, 'Color', 'r', 'AutoScaleFactor', 5.5, 'LineWidth', 0.35, 'ShowArrowHead', 'off');
clear FluxUTrend2_1 FluxVTrend2_1 FluxUTrend2_2 FluxVTrend2_2
% h = m_scatter(DEEPLon3, DEEPLat3, ones(size(DEEPLat3)) .* 12, 'k');
% h.LineWidth = 0.6;
% h.Marker = 's';
% hold on
% h = m_scatter(DEEPLon3, DEEPLat3, ones(size(DEEPLat3)) .* 12, IceFluxTrend2, 'fill');
% h.Marker = 's';
% set(gca, 'CLim', [-0.7, 0.7]);

h = m_plot([320, 320, 160, 160], [-30, -90, -90, -30]);

h = colorbar;
% h.Limits = [9.75e2, 10e2];
h.Position(3) = 0.012;
h.Position(4) = h.Position(4) - 0.12;
h.Position(1) = h.Position(1) + 0.1;
h.Label.String = 'Ice flux trend (km^2 d^{-1} yr{-1})';

cb = bwr(20);
cb = cb(2 : end - 1, :);
colormap(cb)
Keep0White
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)

set(gcf, 'units', 'centimeters', 'position', [0, 0, 18, 18])

m_AdjudgeTickLabel

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SurfT2mUV10m3.mat', ...
    'U10Yearly', 'V10Yearly', 'ERA5Lon', 'ERA5Lat')

Year = 2003 : 2022;
Year = Year([1 : 8, 11 : 20]);
[U10YearlyTrend, U10YearlyTrendp] = CalTrend(Year, U10Yearly(:, :, [1 : 8, 11 : 20]));
[V10YearlyTrend, V10YearlyTrendp] = CalTrend(Year, V10Yearly(:, :, [1 : 8, 11 : 20]));

subplot(2, 2, 2)
m_proj('Azimuthal Equal-area', 'lon', 0, 'lat', -90, 'rad', 39, 'rec', 'on')
m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
hold on
U10YearlyTrend_1 = U10YearlyTrend;
V10YearlyTrend_1 = V10YearlyTrend;
U10YearlyTrend_1(min(cat(3, U10YearlyTrendp, V10YearlyTrendp), [], 3) <= 0.05) = NaN;
V10YearlyTrend_1(min(cat(3, U10YearlyTrendp, V10YearlyTrendp), [], 3) <= 0.05) = NaN;
U10YearlyTrend_2 = U10YearlyTrend;
V10YearlyTrend_2 = V10YearlyTrend;
U10YearlyTrend_2(min(cat(3, U10YearlyTrendp, V10YearlyTrendp), [], 3) >= 0.05) = NaN;
V10YearlyTrend_2(min(cat(3, U10YearlyTrendp, V10YearlyTrendp), [], 3) >= 0.05) = NaN;
U10YearlyTrend_1(721, 129) = 0.01;
U10YearlyTrend_1(721, 129) = 0.01;
h = m_quiverSparse(ERA5Lon, ERA5Lat, U10YearlyTrend_1, 16, V10YearlyTrend_1, 8);
set(h, 'Color', 'k', 'AutoScaleFactor', 1.6, 'LineWidth', 0.35, 'ShowArrowHead', 'off');
h = m_quiverSparse(ERA5Lon, ERA5Lat, U10YearlyTrend_2, 16, V10YearlyTrend_2, 8);
set(h, 'Color', 'r', 'AutoScaleFactor', 1.6, 'LineWidth', 0.35, 'ShowArrowHead', 'off');
m_grid('XaxisLocation', 'top', 'fontsize', 8, ...
    'yticklabels', [], 'ytick', -80 : 10 : -30)

%%
load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaMaxExtent0.02.mat', ...
    'PolynyaFrequency');
CoastalZone = PolynyaFrequency >= 0.05;
CoastalZone(isnan(PolynyaFrequency)) = false;

RegionMask0 = ncread(['C:\Users\13098\Documents\Data\', ...
    'NSIDC-0780_SeaIceRegions_PS-S6.25km_v1.0.nc'], ...
    'sea_ice_region_NASA');
RegionMask0 = fliplr(RegionMask0)';

RegionMask = cat(3, ...
    RegionMask0 == 4 | RegionMask0 == 5, ...
    RegionMask0 == 1 | RegionMask0 == 2 | RegionMask0 == 3);

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\SICBudget_winds20.mat', ...
    'SIPMap', 'IceFluxDivMap', 'DEEPLon', 'DEEPLat')

SIPMap = SIPMap ./ 1e9;
IceFluxDivMap = IceFluxDivMap ./ 1e9;
SIP_SIC = nan(20, 2);
IceFluxDiv_SIC = nan(20, 2);

for i = 1 : 20
    for j = 1 : 2
        temp = SIPMap(:, :, i);
        temp(~(CoastalZone & RegionMask(:, :, j))) = NaN;
        SIP_SIC(i, j) = nansum(temp(:));
        
        temp = IceFluxDivMap(:, :, i);
        temp(~(CoastalZone & RegionMask(:, :, j))) = NaN;
        IceFluxDiv_SIC(i, j) = nansum(temp(:));
    end
end

SIP_SIC([9, 10], :, :) = NaN;
% SIP_SIC = SIP_SIC - repmat(nanmean(SIP_SIC, 1), size(SIP_SIC, 1), 1, 1);
AllPolynyaSIPRegion = permute(SIP_SIC, [3, 1, 2]);
IceFluxDiv_SIC([9, 10], :, :) = NaN;
% IceFluxDiv_SIC = IceFluxDiv_SIC - repmat(nanmean(IceFluxDiv_SIC, 1), size(IceFluxDiv_SIC, 1), 1, 1);
AllPolynyaIceFluxRegion = permute(IceFluxDiv_SIC, [3, 1, 2]);

% load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\PolynyaEdgeSICBudget_FreqArea0.05Ver_winds20.mat', ...
%     'AllPolynyaIceFluxRegion', 'AllPolynyaSICRegion', 'AllPolynyaSIPRegion')
% AllPolynyaSICRegion = AllPolynyaSICRegion .* 100;
InnerPolynyaSIPRegion = ...
    load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat', ...
    'AllPolynyaSIPRateRegion');
InnerPolynyaSIPRegion = InnerPolynyaSIPRegion.AllPolynyaSIPRateRegion;
InnerPolynyaSIPRegion = InnerPolynyaSIPRegion ./ 6250 ./ 6250;
AllPolynyaSIPRateRegion = InnerPolynyaSIPRegion;

ax5 = subplot(4, 2, 5);
yyaxis left
Year = 2003 : 2022;
temp = nanmean(AllPolynyaIceFluxRegion(:, :, 1), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.8, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 4, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaIceFluxRegion(:, :, 1), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.8, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 4)

Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 1), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 1), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--',...
    'Marker', 'o', 'MarkerSize', 3)
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 1), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', 'k', 'LineStyle', ':', 'Marker', 'None')

set(gca, 'YLim', [4.2, 9.5], 'XLim', [2001.5, 2023.5], ...
    'Ytick',4 : 2 : 10, 'YColor', 'k', 'TickDir', 'out')
ylabel('Ice budget (km^2 d^{-1})')

% yyaxis right
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 1), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = plot(Year, temp);
% set(h, 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5], ...
%     'LineStyle', '-', ...
%     'Marker', 'o', 'MarkerSize', 1.5, 'MarkerFaceColor', [0.5, 0.5, 0.5])
% hold on
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 1), 1);
% Year = Year([8, 11]);
% temp = temp([8, 11]);
% h = plot(Year, temp);
% set(h, 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5], ...
%     'LineStyle', '--',...
%     'Marker', 'o', 'MarkerSize', 1.5)
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 1), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = polyplot(Year, temp, 1);
% set(h, 'Color', [0.5, 0.5, 0.5], 'LineStyle', ':', 'Marker', 'None')
% 
% set(gca, 'YLim', [67, 85], 'XLim', [2001.5, 2023.5], ...
%     'YColor', 'k', 'TickDir', 'out')
% ylabel('Sea ice concentration (%)')

ax6 = subplot(4, 2, 6);
yyaxis left
Year = 2003 : 2022;
temp = nanmean(AllPolynyaIceFluxRegion(:, :, 2), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.8, 'Color', [0.7, 0, 0], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 4, 'MarkerFaceColor', [0.7, 0, 0])
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaIceFluxRegion(:, :, 2), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.8, 'Color', [0.7, 0, 0], ...
    'LineStyle', '--',...
    'Marker', 'o', 'MarkerSize', 4)

Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 2), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0, 0, 0.7], ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3, 'MarkerFaceColor', [0, 0, 0.7])
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 2), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1, 'Color', [0, 0, 0.7], ...
    'LineStyle', '--',...
    'Marker', 'o', 'MarkerSize', 3)
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRegion(:, :, 2), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', 'k', 'LineStyle', ':', 'Marker', 'None')
set(gca, 'YLim', [15, 23], 'XLim', [2001.5, 2023.5], ...
    'Ytick', 16 : 2 : 22, 'YColor', 'k', 'TickDir', 'out')
ylabel('Ice budget (km^2 d^{-1})')

% yyaxis right
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 2), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = plot(Year, temp);
% set(h, 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5], ...
%     'LineStyle', '-', ...
%     'Marker', 'o', 'MarkerSize', 1.5, 'MarkerFaceColor', [0.5, 0.5, 0.5])
% hold on
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 2), 1);
% Year = Year([8, 11]);
% temp = temp([8, 11]);
% h = plot(Year, temp);
% set(h, 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5], ...
%     'LineStyle', '--',...
%     'Marker', 'o', 'MarkerSize', 1.5)
% Year = 2003 : 2022;
% temp = nanmean(AllPolynyaSICRegion(:, :, 2), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = polyplot(Year, temp, 1);
% set(h, 'Color', [0.5, 0.5, 0.5], 'LineStyle', ':', 'Marker', 'None')
% 
% set(gca, 'YLim', [75, 82], 'XLim', [2001.5, 2023.5], ...
%     'YColor', 'k', 'TickDir', 'out')
% ylabel('Sea ice concentration (%)')

ax7 = subplot(4, 2, 7);
yyaxis left
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 1), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', 'k')
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 1), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 3.5)
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 1), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0, 0, 0.7], 'LineStyle', ':', 'Marker', 'None')
set(gca, 'YLim', [0.08, 0.2], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'Ytick', 0.08 : 0.02 : 0.18, ...
    'TickDir', 'out')
ylabel('SIP rate (d^{-1})')

% yyaxis right
% 
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 1), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = plot(Year, temp);
% set(h, 'LineWidth', 1.2, 'Color', 'k', ...
%     'LineStyle', '-', ...
%     'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', 'k')
% hold on
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 1), 1);
% Year = Year([8, 11]);
% temp = temp([8, 11]);
% h = plot(Year, temp);
% set(h, 'LineWidth', 1.2, 'Color', 'k', ...
%     'LineStyle', '--', ...
%     'Marker', 'o', 'MarkerSize', 2.5)
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 1), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = polyplot(Year, temp, 1);
% set(h, 'Color', 'k', 'LineStyle', ':', 'Marker', 'None')
% set(gca, 'YLim', [5.2, 7.4], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
% ylabel('SIP rate (cm d^{-1})')

ax8 = subplot(4, 2, 8);
yyaxis left
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 2), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', ...
    'LineStyle', '-', ...
    'Marker', 'o', 'MarkerSize', 3.5, 'MarkerFaceColor', 'k')
hold on
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 2), 1);
Year = Year([8, 11]);
temp = temp([8, 11]);
h = plot(Year, temp);
set(h, 'LineWidth', 1.2, 'Color', 'k', ...
    'LineStyle', '--', ...
    'Marker', 'o', 'MarkerSize', 3.5)
Year = 2003 : 2022;
temp = nanmean(AllPolynyaSIPRateRegion(:, :, 2), 1);
Year([9, 10]) = NaN;
temp([9, 10]) = NaN;
h = polyplot(Year, temp, 1);
set(h, 'Color', [0, 0, 0.7], 'LineStyle', ':', 'Marker', 'None')
set(gca, 'YLim', [0.1, 0.22], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'Ytick', 0.1 : 0.02 : 0.2, ...
    'TickDir', 'out')
ylabel('SIP rate (d^{-1})')

% yyaxis right
% 
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 2), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = plot(Year, temp);
% set(h, 'LineWidth', 1.2, 'Color', 'k', ...
%     'LineStyle', '-', ...
%     'Marker', 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', 'k')
% hold on
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 2), 1);
% Year = Year([8, 11]);
% temp = temp([8, 11]);
% h = plot(Year, temp);
% set(h, 'LineWidth', 1.2, 'Color', 'k', ...
%     'LineStyle', '--', ...
%     'Marker', 'o', 'MarkerSize', 2.5)
% Year = 2003 : 2022;
% temp = nanmean(SIPPolynyaRegion(:, :, 2), 1);
% Year([9, 10]) = NaN;
% temp([9, 10]) = NaN;
% h = polyplot(Year, temp, 1);
% set(h, 'Color', 'k', 'LineStyle', ':', 'Marker', 'None')
% set(gca, 'YLim', [4.8, 6], 'XLim', [2001.5, 2023.5], 'YColor', 'k', 'TickDir', 'out')
% ylabel('SIP rate (cm d^{-1})')

AxShareTick('ax', [ax5, ax6, ax7, ax8], 'Gap', [1, 0.15], 'YLackTick', 0)

set(gcf, 'units', 'centimeters', 'position', [0, 0, 17.5, 13.5])

PrintEPS

%%
function [Trend, Trendp] = CalTrend(Year, Data)
Trend = nan(size(Data, 1), size(Data, 2));
Trendp = nan(size(Data, 1), size(Data, 2));
for i = 1 : size(Data, 1)
    for j = 1 : size(Data, 2)
        if any(isnan(squeeze(Data(i, j, :))))
            continue
        end
        p = polyfit(Year, squeeze(Data(i, j, :)), 1);
        Trend(i, j) = p(1);
        [~, p] = corrcoef(Year, squeeze(Data(i, j, :)));
        Trendp(i, j) = p(2);
    end
end
end