%% Script to generate Table 2 from MCMC results
% CORRECTED: omega=Calvo, phi=Rotemberg (based on log analysis)
% Author: Replication assistant
% Date: 2026

clear; clc;

% Navigate to estimation results directory
cd('../Estimation results full');

% Load MCMC results for both specifications
chi08_data = load('Estimation_chi08_results.mat'); % chi = 0.8 (more earnings-based)
chi02_data = load('Estimation_chi02_results.mat'); % chi = 0.2 (more collateral)

% Extract main structure
oo_chi08 = chi08_data.oo_;
oo_chi02 = chi02_data.oo_;

% Extract parameter structures
params_chi08 = oo_chi08.posterior_mean.parameters;
hpd_lower_chi08 = oo_chi08.posterior_hpdinf.parameters;
hpd_upper_chi08 = oo_chi08.posterior_hpdsup.parameters;

params_chi02 = oo_chi02.posterior_mean.parameters;
hpd_lower_chi02 = oo_chi02.posterior_hpdinf.parameters;
hpd_upper_chi02 = oo_chi02.posterior_hpdsup.parameters;

fprintf('Extracting parameters from MCMC results...\n');

% Create table with EXACT structure from original (2 parameters only)
table_data = {};

% Row 1: Column numbers
table_data{1, 2} = '1';
table_data{1, 3} = '2';

% Row 2: Header with column numbers
table_data{2, 2} = 'more earnings-based (χ = 0.8)';
table_data{2, 3} = 'more collateral (χ = 0.2)';

% Row 3: Rotemberg price adjustment parameter (phi in log)
if isfield(params_chi08, 'phi')
    table_data{3, 1} = 'Rotemberg price adjustment parameter';
    table_data{3, 2} = params_chi08.phi;
    table_data{3, 3} = params_chi02.phi;
else
    table_data{3, 1} = 'Rotemberg price adjustment parameter';
end

% Row 4: HPD interval for phi
if isfield(params_chi08, 'phi') && isfield(hpd_lower_chi08, 'phi')
    table_data{4, 1} = '(90% HPD interval)';
    table_data{4, 2} = sprintf('(%.2f,  %.2f)', hpd_lower_chi08.phi, hpd_upper_chi08.phi);
    table_data{4, 3} = sprintf('(%.2f,  %.2f)', hpd_lower_chi02.phi, hpd_upper_chi02.phi);
else
    table_data{4, 1} = '(90% HPD interval)';
end

% Row 5: Empty row for spacing

% Row 6: Calvo wage adjustment parameter (omega in log)
if isfield(params_chi08, 'omega')
    table_data{6, 1} = 'Calvo wage adjustment parameter';
    table_data{6, 2} = params_chi08.omega;
    table_data{6, 3} = params_chi02.omega;
else
    table_data{6, 1} = 'Calvo wage adjustment parameter';
end

% Row 7: HPD interval for omega
if isfield(params_chi08, 'omega') && isfield(hpd_lower_chi08, 'omega')
    table_data{7, 1} = '(90% HPD interval)';
    table_data{7, 2} = sprintf('(%.2f,  %.2f)', hpd_lower_chi08.omega, hpd_upper_chi08.omega);
    table_data{7, 3} = sprintf('(%.2f,  %.2f)', hpd_lower_chi02.omega, hpd_upper_chi02.omega);
else
    table_data{7, 1} = '(90% HPD interval)';
end

% Row 8: Empty row for spacing

% Row 9: Empty row for spacing

% Row 10: Footer information for column (1)
table_data{10, 1} = 'The parameter estimates in column (1) come from Estimation results full/Estimation_chi08_log';
table_data{11, 1} = 'See the section of the log file labeled ESTIMATION, parameters ''phi'' and ''omega''';

% Row 11: Footer information for column (2)
table_data{13, 1} = 'The parameter estimates in column (2) come from Estimation results full/Estimation_chi02_log';
table_data{14, 1} = 'See the section of the log file labeled ESTIMATION, parameters ''phi'' and ''omega''';

% Write to Excel file
cd('../Table 2');
filename = 'Table 2 Generated.xlsx';

try
    xlswrite(filename, table_data, 'Sheet1', 'A1');
    fprintf('\nTable 2 generated successfully: %s\n', filename);
    
    % Display summary
    fprintf('\n=== EXTRACTED PARAMETERS ===\n');
    fprintf('Rotemberg (phi): chi08=%.4f, chi02=%.4f\n', table_data{2, 2}, table_data{2, 3});
    fprintf('Calvo (omega): chi08=%.4f, chi02=%.4f\n', table_data{4, 2}, table_data{4, 3});
    fprintf('Tech persistence (rho_varsigma): chi08=%.4f, chi02=%.4f\n', table_data{8, 2}, table_data{8, 3});
    
catch ME
    fprintf('Error writing Excel file: %s\n', ME.message);
end
