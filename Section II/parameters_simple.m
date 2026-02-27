%% Parameterization

pars.betta       = 0.9752; % discount factor
pars.tau_k       = 0.35;  pars.tau_pi    = 0.35; % corporate tax rate 
pars.alpha_k     = 0.33;  pars.alpha_pi  = 0.33; % capital share
pars.delta_k     = 0.025; pars.delta_pi  = 0.025; % depreciation
pars.siggma      = 1; % risk aversion
pars.epsilon     = 2; % Frisch elasticity
pars.vv          = 77; % Rotemberg price adjustment cost
pars.pphi_k      = 4; pars.pphi_pi = 4; % investment adjustment cost
pars.ppsi        = 0.2; % equity payout cost
pars.upsilon_bar = 1.001; % SS wage markup
pars.theta_bar   = 1;
pars.G_bar       = 0;
pars.eta_bar     = 1.2;

pars.thek        = 0.37;  pars.thepi       = 4.6*4; % debt limit

% stochastic processes
pars.rho_v       = 1.0;  pars.rho_v_k     = 1.0;  pars.rho_v_pi    = 1.0;  % MEI

pars.rho_R       = 0;    
pars.nu_1        = 1.5;  pars.nu_2        = 0;    pars.nu_3        = 0;    % monetary & Taylor