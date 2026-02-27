% Generate Figure 2 and 3 in Section 3 
% Date: 04/14/2022

close all; clear; clc; 

isshort = 'short_term';

SpecBox = [1 2 3 4]; % specifications for different share of pi-firms
NumSpec = length(SpecBox);
flag    = NaN(1,NumSpec); % contains error flags

%% Run Dynare

% Set invariant parameters

parameters_simple;

% loop over different pi-share

for i = 1:NumSpec
    
    spec = SpecBox(i); % different pi-shares

    % set share_pi
    switch spec
        case 1
            pars.chi = 0.2;
        case 2
            pars.chi = 0.5;
        case 3
            pars.chi = 0.8;
        case 4 % for figure 3
            pars.chi = 1;
            pars.thepi    = 0;            
    end
    
    save params pars
    
    dynare model_simple noclearall 
    
    if ~exist('./oo_box/','dir')
        mkdir('./oo_box/') % save output files
    end
    save(strcat('./oo_box/','/oo_',num2str(spec)),'oo_')
    clear -regexp _eps_
    clear oo_
    
    flag(i) = info(1); 
    clear info

end

%% Figure 2

T = 12;
  
filename1 = strcat('./oo_box/','/oo_1','.mat'); % pi-share = 20%
filename2 = strcat('./oo_box/','/oo_2','.mat'); % pi-share = 50%
filename3 = strcat('./oo_box/','/oo_3','.mat'); % pi-share = 80% 

load(filename1); oo_1 = oo_; clear oo_
load(filename2); oo_2 = oo_; clear oo_
load(filename3); oo_3 = oo_; clear oo_

figure2(oo_1,oo_2,oo_3,T)
clear oo_1 oo_2 oo_3  

%% Figure 3

T = 40;

load(strcat('./oo_box/','/oo_4','.mat')); oo_4 = oo_; clear oo_
figure3(oo_4,T)
clear oo_4


