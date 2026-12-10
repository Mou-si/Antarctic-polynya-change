% FigS10: Spatial trends of production
% Original: Script/Budget/vsSICBudgetandILTSSIPTrend.m
% Candidate association: verify against the manuscript. Script may produce extra figures.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend.mat
% Original script follows.

close all; clear; clc;

figure

set(gcf, 'Units', 'centimeters', 'Position', [0, 0, 14.5, 18])

ax1 = subplot(6, 1, 1);
ax2 = subplot(6, 1, 2);
ax3 = subplot(6, 1, 3);
ax4 = subplot(6, 1, 4);
ax5 = subplot(6, 1, 5);
ax6 = subplot(6, 1, 6);
AxShareTick

%%

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\InnerPolynyaSICBudget_FreqArea0.02Ver_winds20.mat', ...
    'SIPMap', 'DEEPLon', 'DEEPLat')
SIPMap(:, :, [9, 10]) = [];
SIPMap = SIPMap ./ 6250 ./ 6250;
[SIPMapTrend, SIPMapTrendp] = CalTrend([2003 : 2010, 2013 : 2022], SIPMap);

axes(ax1)
m_proj('Miller Cylindrical', 'lon', [160, 340], 'lat', [-80, -60])
h = m_pcolor(rot90(DEEPLon, 3), rot90(DEEPLat, 3), rot90(SIPMapTrend, 3));
set(h, 'LineStyle', 'None');
set(gca, 'CLim', [-0.005, 0.005])
colormap(bwr);
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('YTick', [], 'XTick', [], 'box', 'off')
% m_grid('XaxisLocation', 'bottom', 'fontsize', 8, ...
%     'ytick', -80 : 10 : -30)
% h = colorbar('southoutside');
% h.Position(1) = 0.2;
% h.Position(2) = h.Position(2) + 0.01;
% h.Position(3) = 0.15;
% h.Position(4) = 0.01;

axes(ax2)
m_proj('Miller Cylindrical', 'lon', [-20, 160], 'lat', [-76, -56])
h = m_pcolor(rot90(DEEPLon, 3), rot90(DEEPLat, 3), rot90(SIPMapTrend, 3));
set(h, 'LineStyle', 'None');
set(gca, 'CLim', [-0.005, 0.005])
colormap(bwr);
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('YTick', [], 'XTick', [], 'box', 'off')
% m_grid('XaxisLocation', 'bottom', 'fontsize', 8, ...
%     'ytick', -80 : 10 : -30)
% h = colorbar('southoutside');
% h.Position(1) = 0.2;
% h.Position(2) = h.Position(2) + 0.01;
% h.Position(3) = 0.15;
% h.Position(4) = 0.01;

%%

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\ILSTSIPTrend.mat', ...
    'SIP', 'DEEPLon', 'DEEPLat')
SIP(:, :, [9, 10]) = [];
[SIPTrend, SIPTrendp] = CalTrend([2003 : 2010, 2013 : 2022], SIP);

axes(ax3)
m_proj('Miller Cylindrical', 'lon', [160, 340], 'lat', [-80, -60])
h = m_pcolor(DEEPLon, DEEPLat, SIPTrend .* 100);
set(h, 'LineStyle', 'None');
set(gca, 'CLim', [-0.2, 0.2])
colormap(bwr);
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('YTick', [], 'XTick', [], 'box', 'off')
% m_grid('XaxisLocation', 'bottom', 'fontsize', 8, ...
%     'ytick', -80 : 10 : -30)
% h = colorbar(ax5, 'southoutside');
% h.Position(1) = 0.2;
% h.Position(2) = h.Position(2) + 0.01;
% h.Position(3) = 0.15;
% h.Position(4) = 0.01;

axes(ax4)
m_proj('Miller Cylindrical', 'lon', [-20, 160], 'lat', [-76, -56])
h = m_pcolor(DEEPLon, DEEPLat, SIPTrend .* 100);
set(h, 'LineStyle', 'None');
set(gca, 'CLim', [-0.2, 0.2])
colormap(bwr);
% m_gshhs_h('patch', [0.8, 0.8, 0.8], 'LineStyle', 'None');
m_grid('YTick', [], 'XTick', [], 'box', 'off')
% m_grid('XaxisLocation', 'bottom', 'fontsize', 8, ...
%     'ytick', -80 : 10 : -30)
% h = colorbar(ax5, 'southoutside');
% h.Position(1) = 0.2;
% h.Position(2) = h.Position(2) + 0.01;
% h.Position(3) = 0.15;
% h.Position(4) = 0.01;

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