%% Define data (Bacterium name and B-C difference)
data = {
    'Bifidobacterium',   -0.228758934;
    'Butyricimonas',     -0.048414934;
    'Odoribacter',       -0.005382403;
    'Paraprevotella',     1.589513953;
    'Bacteroides',      -13.81768038;
    'Parabacteroides',    4.064612259;
    'Prevotella',        30.77090181;
    'Unknown1',          -8.731384004;
    'Unknown2',          -0.560620978;
    'Unknown3',           0.20696302;
    'Clostridium',        0.040896177;
    'Unknown4',          -0.679724801;
    'Unknown5',           3.162475905;
    'Ruminococcus',       0.325722843;
    'Anaerostipes',       0.171999644;
    'Blautia',            0.035102755;
    'Coprococcus',       -1.923519469;
    'Dorea',             -0.003586489;
    'Lachnospira',        2.132961063;
    'Roseburia',          1.872408885;
    'Unknown6',          -0.967379378;
    'Unknown7',           0.328550755;
    'Unknown8',          -1.664897245;
    'Unknown9',           0.662471457;
    'Faecalibacterium',   3.475579016;
    'Oscillospira',       6.223297055;
    'Ruminococcus2',     4.196611904;
    'Dialister',         -2.194626494;
    'Unknown10',         -2.635242134;
    'Unknown11',         -1.682829691;
    'Unknown12',          0.027377599;
    'Sutterella',        -6.20290027;
    'Escherichia',        0.085447644;
    'Klebsiella',         0;
    'Haemophilus',       -0.142344533;
    'Akkermansia',        5.860537054
};

%% Convert to table
data_reversed = flipud(data);
data=data_reversed ;
T = cell2table(data, 'VariableNames', {'Bacterium', 'Diff'});

%% Normalize the difference values
T.Diff = T.Diff / sqrt(sum((T.Diff).^2));

%% Sort by difference for clearer plotting
%T = sortrows(T, 'Diff', 'descend');

%% Create figure
figure('Color','w');
hold on;

%% Horizontal bar plot with color coding
for i = 1:height(T)
    if T.Diff(i) >= 0
        barh(i, T.Diff(i), 'FaceColor', 'r'); % Positive = red
    else
        barh(i, T.Diff(i), 'FaceColor', [10/255, 250/255, 253/255]); % Negative = light blue
    end
end


% Set y-axis labels with readable italic font
set(gca, 'YTick', 1:height(T), ...
         'YTickLabel', T.Bacterium, ...
         'FontName', 'Arial', ...      % Choose a clear font
         'FontSize', 10, ...           % Adjust size for readability
         'FontAngle', 'italic');       % Italic style


xlabel('Difference in Relative Abundance (Healthy - Dysbiosis)');

%% Zero reference line
xline(0, 'k--', 'LineWidth', 1);

%% Reverse y-axis so largest on top
set(gca, 'YDir','reverse');

%% Box around plot
box on;

%% Optional: adjust figure size for readability
set(gcf, 'Position', [100, 100, 900, 1200]); % width x height
