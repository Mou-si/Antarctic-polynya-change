% FigS04: Sensitivity analysis, multiple datasets
% Original: Script/PlotsSupplementary/PlotGetCharacters.m
% Candidate association: verify against the manuscript. Script may produce extra figures. Target figure starts at original line 245; running the script creates all six.
% Original code and paths are preserved. Run sections in order; custom functions, toolboxes and workspace variables may be required.
% Statically identified load inputs (dynamic and other inputs omitted):
%   C:\Users\13098\Documents\冰间湖扩张\Datatrans\CharactersSensitiveAnalysis.mat
% Original script follows.

close all; clear; clc;

load('C:\Users\13098\Documents\冰间湖扩张\Datatrans\CharactersSensitiveAnalysis.mat')
clear PSSM*

VarNames = who;

% NOTE: Prepare AMSR total statistics.
%% SIC Total & Coastal
for i = 1 : 14
    % area
    temp = eval([VarNames{i}, '.AreaTotal;']);
    SICArea(:, i) = nanmean(temp, 2);
    temp = eval([VarNames{i}, '.AreaCoastal;']);
    SICAreaCoastal(:, i) = nanmean(temp, 2);
    SICAreaOpenOcean(:, i) = SICArea(:, i) - SICAreaCoastal(:, i);
    % number
    SICNumber(:, i) = eval([VarNames{i}, '.NumbersTotal;']);
    SICNumberCoastal(:, i) = eval([VarNames{i}, '.NumbersCoastal;']);
    SICNumberOpenOcean(:, i) = SICNumber(:, i) - SICNumberCoastal(:, i);
    % lifespan
    SICLifespanCoastal(:, i) = eval([VarNames{i}, '.LifespanTotal;']);
    % freq lifespan
    SICFreqLifespanCoastal(:, i) = eval([VarNames{i}, '.LifespanCoastal;']);
    % size
    SICSizeTotal(:, i) = eval([VarNames{i}, '.SizeTotal;']);
    SICSizeCoastal(:, i) = eval([VarNames{i}, '.SizeCoastal;']);
end

% NOTE: Prepare AMSR seasonal statistics.
%% SIC season
for i = 1 : 14
    % area
    SICAreaCoastalSeason(:, :, i) = eval([VarNames{i}, '.AreaCoastalSeason;']);
    % number
    SICNumberCoastalSeason(:, :, i) = eval([VarNames{i}, '.NumbersCoastalSeason;']);
    % lifespan
    SICLifespanCoastalSeason(:, :, i) = eval([VarNames{i}, '.LifespanCoastalSeason;']);
    % freq lifespan
    SICFreqLifespanCoastalSeason(:, :, i) = eval([VarNames{i}, '.FreqLifespanCoastalSeason;']);
    % size
    SICSizeCoastalSeason(:, :, i) = eval([VarNames{i}, '.SizeCoastalSeason;']);
end

% NOTE: Prepare AMSR regional statistics.
%% SIC Region
for i = 1 : 14
    % area
%     SICAreaRegion(:, i) = eval([VarNames{i}, '.AreaTotalRegion;']);
    temp = eval([VarNames{i}, '.AreaCoastalRegion;']);
    SICAreaCoastalRegion(:, i, :) = nanmean(temp, 2);
    % number
%     SICNumberRegion(:, i) = eval([VarNames{i}, '.NumbersTotalRegion;']);
    SICNumberCoastalRegion(:, i, :) = eval([VarNames{i}, '.NumbersCoastalRegion;']);
    % lifespan
    SICLifespanCoastalRegion(:, i, :) = eval([VarNames{i}, '.LifespanCoastalRegion;']);
    % freq lifespan
    SICFreqLifespanCoastalRegion(:, i, :) = eval([VarNames{i}, '.FreqLifespanCoastalRegion;']);
    % size
    SICSizeCoastalRegion(:, i, :) = eval([VarNames{i}, '.SizeCoastalRegion;']);
end

% NOTE: Prepare UHH total statistics.
%% UHH Total & Coastal
for i = 15 : length(VarNames)
    % area
    temp = eval([VarNames{i}, '.AreaTotal;']);
    UHHArea(:, i - 14) = nanmean(temp, 2);
    temp = eval([VarNames{i}, '.AreaCoastal;']);
    UHHAreaCoastal(:, i - 14) = nanmean(temp, 2);
    UHHAreaOpenOcean(:, i - 14) = UHHArea(:, i - 14) - UHHAreaCoastal(:, i - 14);
    % number
    UHHNumber(:, i - 14) = eval([VarNames{i}, '.NumbersTotal;']);
    UHHNumberCoastal(:, i - 14) = eval([VarNames{i}, '.NumbersCoastal;']);
    UHHNumberOpenOcean(:, i - 14) = UHHNumber(:, i - 14) - UHHNumberCoastal(:, i - 14);
    % lifespan
    UHHLifespanCoastal(:, i - 14) = eval([VarNames{i}, '.LifespanTotal;']);
    % freq lifespan
    UHHFreqLifespanCoastal(:, i - 14) = eval([VarNames{i}, '.LifespanCoastal;']);
    % size
    UHHSizeTotal(:, i - 14) = eval([VarNames{i}, '.SizeTotal;']);
    UHHSizeCoastal(:, i - 14) = eval([VarNames{i}, '.SizeCoastal;']);
end

% NOTE: Prepare UHH seasonal statistics.
%% UHH season
for i = 15 : length(VarNames)
    % area
    UHHAreaCoastalSeason(:, :, i - 14) = eval([VarNames{i}, '.AreaCoastalSeason;']);
    % number
    UHHNumberCoastalSeason(:, :, i - 14) = eval([VarNames{i}, '.NumbersCoastalSeason;']);
    % lifespan
    UHHLifespanCoastalSeason(:, :, i - 14) = eval([VarNames{i}, '.LifespanCoastalSeason;']);
    % freq lifespan
    UHHFreqLifespanCoastalSeason(:, :, i - 14) = eval([VarNames{i}, '.FreqLifespanCoastalSeason;']);
    % size
    UHHSizeCoastalSeason(:, :, i - 14) = eval([VarNames{i}, '.SizeCoastalSeason;']);
end

% NOTE: Prepare UHH regional statistics.
%% UHH Region
for i = 15 : length(VarNames)
    % area
%     UHHAreaRegion(:, i - 14) = eval([VarNames{i}, '.AreaTotalRegion;']);
    temp = eval([VarNames{i}, '.AreaCoastalRegion;']);
    UHHAreaCoastalRegion(:, i - 14, :) = nanmean(temp, 2);
    % number
%     UHHNumberRegion(:, i) = eval([VarNames{i}, '.NumbersTotalRegion;']);
    UHHNumberCoastalRegion(:, i - 14, :) = eval([VarNames{i}, '.NumbersCoastalRegion;']);
    % lifespan
    UHHLifespanCoastalRegion(:, i - 14, :) = eval([VarNames{i}, '.LifespanCoastalRegion;']);
    % freq lifespan
    UHHFreqLifespanCoastalRegion(:, i - 14, :) = eval([VarNames{i}, '.FreqLifespanCoastalRegion;']);
    % size
    UHHSizeCoastalRegion(:, i - 14, :) = eval([VarNames{i}, '.SizeCoastalRegion;']);
end

% NOTE: Plot AMSR total, seasonal, regional figures.
%% Plots SIC
Year = 2003 : 2022;
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot(Year, SICArea)
ylabel('Total polynya area anomaly (km^2)')
subplot(4, 3, 2)
MyAnomalyPlot(Year, SICAreaCoastal)
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 3)
MyAnomalyPlot(Year, SICAreaOpenOcean)
ylabel('Open-ocean polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot(Year, SICLifespanCoastal)
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot(Year, SICFreqLifespanCoastal)
ylabel('Coastal freq. polynya lifespan anomaly (d)')

% number
subplot(4, 3, 7)
MyAnomalyPlot(Year, SICNumber)
ylabel('Total polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot(Year, SICNumberCoastal)
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 9)
MyAnomalyPlot(Year, SICNumberOpenOcean)
ylabel('Open-ocean polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot(Year, SICSizeTotal)
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot(Year, SICSizeCoastal)
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

%%
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot(Year, squeeze(SICAreaCoastalSeason(:, 1, :)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 2)
MyAnomalyPlot(Year, squeeze(SICAreaCoastalSeason(:, 2, :)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 3)
MyAnomalyPlot(Year, squeeze(SICAreaCoastalSeason(:, 3, :)))
ylabel('Coastal polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot(Year, squeeze(SICLifespanCoastalSeason(:, 1, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot(Year, squeeze(SICLifespanCoastalSeason(:, 2, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 6)
MyAnomalyPlot(Year, squeeze(SICLifespanCoastalSeason(:, 3, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
set(gca, 'YLim', [-8, Inf])

% number
subplot(4, 3, 7)
MyAnomalyPlot(Year, squeeze(SICNumberCoastalSeason(:, 1, :)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot(Year, squeeze(SICNumberCoastalSeason(:, 2, :)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 9)
MyAnomalyPlot(Year, squeeze(SICNumberCoastalSeason(:, 3, :)))
ylabel('Coastal polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot(Year, squeeze(SICSizeCoastalSeason(:, 1, :)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot(Year, squeeze(SICSizeCoastalSeason(:, 2, :)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 12)
MyAnomalyPlot(Year, squeeze(SICSizeCoastalSeason(:, 3, :)))
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

%%
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot(Year, squeeze(SICAreaCoastalRegion(:, :, 1)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 2)
MyAnomalyPlot(Year, squeeze(SICAreaCoastalRegion(:, :, 2)))
ylabel('Coastal polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot(Year, squeeze(SICLifespanCoastalRegion(:, :, 1)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot(Year, squeeze(SICLifespanCoastalRegion(:, :, 2)))
ylabel('Coastal polynya lifespan anomaly (d)')

% number
subplot(4, 3, 7)
MyAnomalyPlot(Year, squeeze(SICNumberCoastalRegion(:, :, 1)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot(Year, squeeze(SICNumberCoastalRegion(:, :, 2)))
ylabel('Coastal polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot(Year, squeeze(SICSizeCoastalRegion(:, :, 1)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot(Year, squeeze(SICSizeCoastalRegion(:, :, 2)))
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

% NOTE: Plot UHH total, seasonal, regional figures.
%% Plots UHH
Year = 2003 : 2022;
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot2(Year, UHHArea)
ylabel('Total polynya area anomaly (km^2)')
set(gca, 'YLim', [-7e4, 8e4])
subplot(4, 3, 2)
MyAnomalyPlot2(Year, UHHAreaCoastal)
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 3)
MyAnomalyPlot2(Year, UHHAreaOpenOcean)
ylabel('Open-ocean polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot2(Year, UHHLifespanCoastal)
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot2(Year, UHHFreqLifespanCoastal)
ylabel('Coastal freq. polynya lifespan anomaly (d)')
set(gca, 'YLim', [-50, 40])

% number
subplot(4, 3, 7)
MyAnomalyPlot2(Year, UHHNumber)
ylabel('Total polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot2(Year, UHHNumberCoastal)
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 9)
MyAnomalyPlot2(Year, UHHNumberOpenOcean)
ylabel('Open-ocean polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot2(Year, UHHSizeTotal)
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot2(Year, UHHSizeCoastal)
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

%%
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot2(Year, squeeze(UHHAreaCoastalSeason(:, 1, :)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 2)
MyAnomalyPlot2(Year, squeeze(UHHAreaCoastalSeason(:, 2, :)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 3)
MyAnomalyPlot2(Year, squeeze(UHHAreaCoastalSeason(:, 3, :)))
ylabel('Coastal polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot2(Year, squeeze(UHHLifespanCoastalSeason(:, 1, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot2(Year, squeeze(UHHLifespanCoastalSeason(:, 2, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 6)
MyAnomalyPlot2(Year, squeeze(UHHLifespanCoastalSeason(:, 3, :)))
ylabel('Coastal polynya lifespan anomaly (d)')
set(gca, 'YLim', [-8, Inf])

% number
subplot(4, 3, 7)
MyAnomalyPlot2(Year, squeeze(UHHNumberCoastalSeason(:, 1, :)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot2(Year, squeeze(UHHNumberCoastalSeason(:, 2, :)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 9)
MyAnomalyPlot2(Year, squeeze(UHHNumberCoastalSeason(:, 3, :)))
ylabel('Coastal polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot2(Year, squeeze(UHHSizeCoastalSeason(:, 1, :)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot2(Year, squeeze(UHHSizeCoastalSeason(:, 2, :)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 12)
MyAnomalyPlot2(Year, squeeze(UHHSizeCoastalSeason(:, 3, :)))
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

%%
figure
% area
subplot(4, 3, 1)
MyAnomalyPlot2(Year, squeeze(UHHAreaCoastalRegion(:, :, 1)))
ylabel('Coastal polynya area anomaly (km^2)')
subplot(4, 3, 2)
MyAnomalyPlot2(Year, squeeze(UHHAreaCoastalRegion(:, :, 2)))
ylabel('Coastal polynya area anomaly (km^2)')

% lifespan
subplot(4, 3, 4)
MyAnomalyPlot2(Year, squeeze(UHHLifespanCoastalRegion(:, :, 1)))
ylabel('Coastal polynya lifespan anomaly (d)')
subplot(4, 3, 5)
MyAnomalyPlot2(Year, squeeze(UHHLifespanCoastalRegion(:, :, 2)))
ylabel('Coastal polynya lifespan anomaly (d)')

% number
subplot(4, 3, 7)
MyAnomalyPlot2(Year, squeeze(UHHNumberCoastalRegion(:, :, 1)))
ylabel('Coastal polynya number anomaly')
subplot(4, 3, 8)
MyAnomalyPlot2(Year, squeeze(UHHNumberCoastalRegion(:, :, 2)))
ylabel('Coastal polynya number anomaly')

% size
subplot(4, 3, 10)
MyAnomalyPlot2(Year, squeeze(UHHSizeCoastalRegion(:, :, 1)))
ylabel('Coastal polynya size anomaly (km^2)')
subplot(4, 3, 11)
MyAnomalyPlot2(Year, squeeze(UHHSizeCoastalRegion(:, :, 2)))
ylabel('Coastal polynya size anomaly (km^2)')


set(gcf, 'units', 'centimeters', 'Position', [5, 5, 16.6, 14])

%% function
function MyAnomalyPlot(Year, Data)
[h_Line, h_LineNaN] = MyPlot(Year, Data);
for i = 1 : 7
    temp = h_Line(i).Color;
    temp = temp + 0.08;
    temp(temp > 1) = 1;
    h_Line(i).Color = temp;
    temp = h_LineNaN(i).Color;
    temp = temp + 0.08;
    temp(temp > 1) = 1;
    h_LineNaN(i).Color = temp;
end
for i = 8 : length(h_Line)
    temp = h_Line(i).Color;
    temp = temp - 0.08;
    temp(temp < 0) = 0;
    h_Line(i).Color = temp;
    temp = h_LineNaN(i).Color;
    temp = temp - 0.08;
    temp(temp < 0) = 0;
    h_LineNaN(i).Color = temp;
end
hold on
[h_Line, h_error, h_LineNaN] = MyErrorBarPlot(Year, Data);
set(h_Line, 'Color', 'k')
set(h_LineNaN, 'Color', 'k')
set(h_error, 'FaceColor', 'k')
set(gca, 'XLim', [2002.5, 2022.5], 'box', 'on', 'tickdir', 'out')
end

function [h_Line, h_error, h_LineNaN] = MyErrorBarPlot(Year, Data)
Data2 = Data;
Data2(9 : 10, :) = NaN;
Data = Data - repmat(nanmean(Data2, 1), size(Data, 1), 1);
Year2 = Year;
tempMean = mean(Data, 2);
tempStd = std(Data, [], 2);
Year2(9 : 10) = [];
tempMean(9 : 10) = [];
tempStd(9 : 10) = [];
[h_Line, h_error] = ErrorBarPlot(Year2, tempMean, tempStd .* 3);
h_error.FaceAlpha = 0.15;
delete(h_Line)
hold on
tempMean = mean(Data, 2);
Year2 = Year;
Year2(9 : 10) = NaN;
tempMean(9 : 10) = NaN;
h_Line = plot(Year2, tempMean);
set(h_Line, 'LineStyle', '-', 'LineWidth', 1.2, 'Color', 'k', 'Marker', 'None')
hold on
Year2 = Year2([8, 11]);
tempMean = tempMean([8, 11]);
h_LineNaN = plot(Year2, tempMean);
set(h_LineNaN, 'LineStyle', '--', 'LineWidth', 1.2, 'Color', 'k', 'Marker', 'None')
end


function [h_Line, h_LineNaN] = MyPlot(Year, Data)
Data2 = Data;
Data2(9 : 10, :) = NaN;
Data = Data - repmat(nanmean(Data2, 1), size(Data, 1), 1);
Year2 = Year;
hold on
Year2 = Year;
Year2(9 : 10) = NaN;
Data2 = Data;
Data2(9 : 10, :) = NaN;
h_Line = plot(Year2, Data2);
set(h_Line, 'LineStyle', '-', 'LineWidth', 1, 'Marker', 'None')
hold on
Year2 = Year2([8, 11]);
Data2 = Data2([8, 11], :);
h_LineNaN = plot(Year2, Data2);
set(h_LineNaN, 'LineStyle', '--', 'LineWidth', 1, 'Marker', 'None')
end

function MyAnomalyPlot2(Year, Data)
h = MyPlot2(Year, Data);
hold on
[h_Line, h_error] = MyErrorBarPlot2(Year, Data);
set(h_Line, 'Color', 'k')
set(h_error, 'FaceColor', 'k')
set(gca, 'XLim', [2002.5, 2022.5], 'box', 'on', 'tickdir', 'out')
end

function [h_Line, h_error] = MyErrorBarPlot2(Year, Data)
Data2 = Data;
Data = Data - repmat(nanmean(Data2, 1), size(Data, 1), 1);
Year2 = Year;
tempMean = mean(Data, 2);
tempStd = std(Data, [], 2);
[h_Line, h_error] = ErrorBarPlot(Year2, tempMean, tempStd .* 3);
h_error.FaceAlpha = 0.15;
delete(h_Line)
hold on
tempMean = mean(Data, 2);
Year2 = Year;
h_Line = plot(Year2, tempMean);
set(h_Line, 'LineStyle', '-', 'LineWidth', 1.2, 'Color', 'k', 'Marker', 'None')
end


function [h_Line] = MyPlot2(Year, Data)
Data2 = Data;
Data = Data - repmat(nanmean(Data2, 1), size(Data, 1), 1);
hold on
Year2 = Year;
Data2 = Data;
h_Line = plot(Year2, Data2);
set(h_Line, 'LineStyle', '-', 'LineWidth', 1, 'Marker', 'None')
end