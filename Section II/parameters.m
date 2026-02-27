%% Parameterization

pars.betta       = 0.9752; % discount factor
pars.tau_k       = 0.35;  pars.tau_pi    = 0.35; % corporate tax rate 
pars.alpha_k     = 0.33;  pars.alpha_pi  = 0.33; % capital share
pars.delta_k     = 0.025; pars.delta_pi  = 0.025; % depreciation
pars.siggma      = 1; % risk aversion
pars.epsilon     = 2; % Frisch elasticity
pars.h           = 0; % habit parameter
pars.vv          = 77; % Rotemberg price adjustment cost
pars.omega       = 0; % wage rigidity
pars.pphi_k      = 4; pars.pphi_pi = 4; % investment adjustment cost
pars.xxi         = 0; % curvature in utilization cost
pars.ppsi        = 0.2; % equity payout cost
pars.upsilon_bar = 1.001; % SS wage markup
pars.iota        = 1.0;  % makes SS adjustment cost nonzero

pars.thek        = 0.37;  pars.thepi       = 4.6*4; % debt limit 

% Polynomial for flow constraint
pars.am3  = 0; pars.am2  =0; pars.am1  = 0; pars.a0  = 1; pars.ap1 = 0;

% Polynomial for historical capital price
pars.am4q = 0; pars.am3q =0; pars.am2q = 0; pars.am1q = 0; pars.a0q = 1; 

% stochastic processes
pars.rho_z       = 1.0;  pars.rho_z_k     = 1.0;  pars.rho_z_pi    = 1.0;  % TFP
pars.rho_v       = 1.0;  pars.rho_v_k     = 1.0;  pars.rho_v_pi    = 1.0;  % MEI
pars.rho_eta     = 0.95; pars.eta_bar     = 1.2;                           % price markup
pars.rho_gamma   = 0.95;                                                   % preference
pars.rho_theta   = 0.95; pars.theta_bar   = 1;                             % financial
pars.rho_G       = 0.95; pars.G_bar       = 0;    pars.rho_gz      = 0.95; % gov. spending
pars.rho_upsilon = 0.95;                                                   % wage markup

pars.rho_varsigma= 0.95; pars.rho_R       = 0;    
pars.nu_1        = 1.5;  pars.nu_2        = 0;    pars.nu_3        = 0;    % monetary & Taylor
pars.cmap        = 0;    pars.cmaw        = 0;                             % MA cofficients

pars.rho_phi     = 1.0;  pars.phi_bar     = 1;                             % adjustment cost
pars.rho_phi_k   = 1.0;  pars.rho_phi_pi  = 1.0;

if isshort == "long_term"
    pars.gamma_lt    = 0.05;     % for long-term debt     
    pars.cpn         = (1- pars.betta*(1-pars.gamma_lt)) - pars.gamma_lt; % steady state LT debt price = betta
elseif isshort == "short_term"
    pars.gamma_lt    = 1;     % for short-term debt     
    pars.cpn         = 0;
end  