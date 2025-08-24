modelName = 'Proposed_HVDC';
VLL_nom_R = 200000;
transformerBlock = [modelName, '/Rectifier/1200 MVA']; % Adjust path
reactorBlock = [modelName, '/0.5 H']; % Adjust path

% Extract winding params
wind11 = eval(get_param(transformerBlock, 'Winding1'));
wind21 = eval(get_param(transformerBlock, 'Winding2'));
wind31 = eval(get_param(transformerBlock, 'Winding3'));


% Rated power
S_base = 1200e6; % VA

% Base impedances
Z_base1 = (wind11(1)^2) / S_base;
Z_base2 = (wind21(1)^2) / S_base;
Z_base3 = (wind31(1)^2) / S_base;

% Leakage reactances in ohms
X_leak1 = wind11(3) * Z_base1;
X_leak2 = wind21(3) * Z_base2;
X_leak3 = wind31(3) * Z_base3;

% Reactor inductance
L_series = str2double(get_param(reactorBlock, 'Inductance'));
f = 60; % Hz
X_series = 2 * pi * f * L_series;

% Total commutation reactance
X_commutation = X_leak2 + X_leak3 + X_series;

% Save to file
save('P_values/commutation_values.mat', 'X_leak1', 'X_leak2', 'X_leak3', 'X_series', 'X_commutation');

disp(['Total Commutation Reactance: ', num2str(X_commutation), ' Ohms']);
