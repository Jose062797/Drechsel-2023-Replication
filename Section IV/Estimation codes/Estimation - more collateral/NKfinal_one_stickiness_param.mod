% > Code for solving a revised version of New Keynesian model 
% > no investment constraint 
% > First version: 9/14/2021
% > This version: 11/16/2021
% > Changes relative to original code Drechsel (2021) !!!
% > Modifications are:
%       - two sectors (firms with ABC and EBC)
%       - use long-term bonds instead of short-term bonds
     
var  
    % Aggregate variables (14)
    c ${c}$ %(long_name='Consumption')
    P ${P}$ %(long_name='Price level')
    n ${n}$ %(long_name='Labor')
    d ${d}$ %(long_name='Dividend')
    w_opt ${w^*}$ %(long_name='Optimal Wage')
    W ${W}$ %(long_name='Aggregate Wage Index')
    Y ${Y}$ %(long_name='Output')
    T ${T}$ %(long_name='Lump sum taxes')
    B ${B}$ %(long_name='Bond (LT)')
    r ${r}$ %(long_name='One-period Interest Rate')
    ql ${q_l}$ %(long_name='Price of Long-term Bond')
    wopthat ${\hat w^*}$ %(long_name='optimal wage log deviations')   
    What ${\hat W}$ %(long_name='wage log deviations')   
    upsilonhat ${\hat \upsilon}$ %(long_name='wage markup log deviations')   
    chat  ${\hat c}$ %(long_name='consumption log deviations')
    invest ${i}$ %(long_name='Investment')

    % Sectoral variables (27)
    d_k ${d_k}$ %(long_name='k-Dividend')
    d_pi ${d_{\pi}}$ %(long_name='pi-Dividend') 
    y_k ${y_k}$ %(long_name='k-Output')
    y_pi ${y_{\pi}}$ %(long_name='pi-Output') 
    u_k ${u_k}$ %(long_name='k-Capital utilization')
    u_pi ${u_{\pi}}$ %(long_name='pi-Capital utilization') 
    k_k ${k_k}$ %(long_name='k-Capital')
    k_pi ${k_{\pi}}$ %(long_name='pi-Capital') 
    n_k ${n_k}$ %(long_name='k-Labor')
    n_pi ${n_{\pi}}$ %(long_name='pi-Labor')
    invest_k ${i_k}$ %(long_name='k-Investment')
    invest_pi ${i_{\pi}}$ %(long_name='pi-Investment')
    P_k ${p_k}$ %(long_name='k-Price')
    P_pi ${p_{\pi}}$ %(long_name='pi-Price')
    Q_k ${Q_k}$ %(long_name='k-Tobin Q')
    Q_pi ${Q_{\pi}}$ %(long_name='pi-Tobin Q')
    ql_k ${R_k}$ %(long_name='k-Effective long-term bond price')
    ql_pi ${R_{\pi}}$ %(long_name='pi-Effective long-term bond price')
    b_k ${b_k}$ %(long_name='k-Bond (LT)')
    b_pi ${b_{\pi}}$ %(long_name='pi-Bond (LT)')
    V_k ${V_k}$ %(long_name='k-Firm value')
    V_pi ${V_{\pi}}$ %(long_name='pi-Firm value')
    mu_k ${{\mu}_k}$ %(long_name='k-Lagrange Multiplier enforcement constraint')
    mu_pi ${{\mu}_{\pi}}$ %(long_name='pi-Lagrange Multiplier enforcement constraint')
    chi_k ${{\chi}_k}$ %(long_name='k-Lagrange Multiplier demand constraint')
    chi_pi ${{\chi}_{\pi}}$ %(long_name='pi-Lagrange Multiplier demand constraint') 
    pk_k ${pk_k}$ %(long_name='k-Capital price in constraint')
    pk_pi
    Pi_pi

    % Exogenous variables (15)
    z ${z}$ %(long_name='Common technology')
    z_k ${z_k}$ %(long_name='k-sector technology')
    z_pi ${z_{\pi}}$ %(long_name='pi-sector technology')

    zeta ${{\zeta}}$ %(long_name='Common MEI')
    zeta_k ${{\zeta}_k}$ %(long_name='k-sector MEI')
    zeta_pi ${{\zeta}_{\pi}}$ %(long_name='pi-sector MEI')

    dd ${dd}$ %(long_name='Common demand')
    dd_k ${{dd}_k}$ %(long_name='k-sector demand')
    dd_pi ${{dd}_{\pi}}$ %(long_name='pi-sector demand')
    gamma ${\gamma}$ %(long_name='Preference shock')
    eta ${\eta}$ %(long_name='Price Markup shock')
    upsilon ${\upsilon}$ %(long_name='Wage Markup shock')
    G ${G}$ %(long_name='Government spending shock')
    var_sigma ${\varsigma}$ %(long_name='Monetissueary policy shock')
    xi ${\xi}$ %(long_name='Common financial Conditions')
    xi_k ${\xi_k}$ %(long_name='k-financial Conditions')
    xi_pi ${\xi_k}$ %(long_name='pi-financial Conditions')

    y_obs
    c_obs
    invest_obs
    pi_obs
    r_obs
    n_obs
    W_obs
    debt_obs
    debt_k_obs
    debt_pi_obs
    ;
 
varexo
    eps_z ${\varepsilon_z}$ %(long_name='Common technology shock')
    eps_z_k ${\varepsilon_{z_k}}$ %(long_name='k-sector technology shock')
    eps_z_pi ${\varepsilon_{z_{\pi}}$ %(long_name='pi-sector technology shock')

    eps_zeta ${\varepsilon_{\zeta}}$ %(long_name='Common MEI shock')
    eps_zeta_k ${\varepsilon_{{\zeta}_k}}$ %(long_name='k-sector MEI shock')
    eps_zeta_pi ${\varepsilon_{{\zeta}_{\pi}}$ %(long_name='pi-sector MEI shock')

    eps_dd ${\varepsilon_{dd}}$ %(long_name='Common demand shock')
    eps_dd_k ${\varepsilon_{{dd}_k}}$ %(long_name='k-sector demand shock')
    eps_dd_pi ${\varepsilon_{{dd}_{\pi}}$ %(long_name='pi-sector demand shock')
    
    eps_gamma ${\varepsilon_{\gamma}}$ %(long_name='Preference shock')
    eps_eta ${\varepsilon_{\eta}}$ %(long_name='Price Markup shock')
    eps_upsilon ${\varepsilon_{\upsilon}}$ %(long_name='Wage Markup shock')
    eps_G ${\varepsilon_{g}}$ %(long_name='Government shock')
    eps_varsigma ${\varepsilon_{\varsigma}}$ %(long_name='Monetissueary shock')
    
    eps_xi ${\varepsilon_{\xi}}$ %(long_name='Common financial Shock')
    eps_xi_k ${\varepsilon_{\xi,k}}$ %(long_name='k-financial Shock')
    eps_xi_pi ${\varepsilon_{\xi,\pi}}$ %(long_name='pi-financial Shock')
;
 
parameters 
    betta ${\beta}$ %(long_name='discount factor')
    tau_k ${\tau_k}$ %(long_name='k-sector tax wedge')
    tau_pi ${\tau_{\pi}}$ %(long_name='pi-sector tax wedge')
    theta_k ${\theta_k}$ %(long_name='k-sector capital share')
    theta_pi ${\theta_{\pi}}$ %(long_name='pi-sector capital share')
    delta_k ${\delta_k}$ %(long_name='k-sector depreciation')
    delta_pi ${\delta_{\pi}}$ %(long_name='pi-sector depreciation')
    xi_bar ${\bar \xi}$ %(long_name='enforcement constraint') 
    G_bar ${\bar G}$ %(long_name='Average government purchases')
    siggma ${\sigma}$ %(long_name='risk aversion')
    epsilon ${\varepsilon}$ %(long_name='Frisch elasticity')
    h ${h}$ %(long_name='habit parameter')
    omega ${\omega}$ %(long_name='Calvo Wage adjustment')
    phi ${\phi}$ %(long_name='k-sector Rotemberg price adjustment cost')
    varrho ${\varrho}$ %(long_name='common investment adjustment cost')
    psi ${\psi}$ %(long_name='capital utilization cost')
    kappa ${\kappa}$ %(long_name='equity cost')
    eta_bar ${\bar \eta}$ %(long_name='average price markup ')
    upsilon_bar ${\bar \upsilon}$ %(long_name='average wage markup ')
    vartheta_k ${\vartheta_k}$ %(long_name='k-sector utilization cost')
    vartheta_pi ${\vartheta_pi}$ %(long_name='pi-sector utilization cost ')
    rho_z ${\rho_{z}}$ %(long_name='common productivity shock persistence')
    rho_z_k ${\rho_{z_k}}$ %(long_name='k-sector productivity shock persistence')
    rho_z_pi ${\rho_{z_{\pi}}}$ %(long_name='pi-sector productivity shock persistence')
    rho_zeta ${\rho_{\zeta}}$ %(long_name='common investment shock persistence')
    rho_zeta_k ${\rho_{\zeta_k}}$ %(long_name='k-sector investment shock persistence')
    rho_zeta_pi ${\rho_{\zeta_{\pi}}}$ %(long_name='pi-sector investment shock persistence')
    rho_dd ${\rho_{dd}}$ %(long_name='common demand shock persistence')
    rho_dd_k ${\rho_{{dd}_k}}$ %(long_name='k-sector demand shock persistence')
    rho_dd_pi ${\rho_{{dd}_{\pi}}}$ %(long_name='pi-sector demand shock persistence')
    rho_gamma ${\rho_{\gamma}}$ %(long_name='intertemporal shock persistence')
    rho_eta ${\rho_{\eta}}$ %(long_name='price markup shock persistence')
    rho_upsilon ${\rho_{\upsilon}}$ %(long_name='wage markup shock persistence')
    rho_G ${\rho_{G}}$ %(long_name='government shock persistence')
    rho_varsigma ${\rho_{\varsigma}}$ %(long_name='interest policy shock persistence')
    rho_xi ${\rho_{\xi}}$ %(long_name='common financial shock persistence')
    rho_xi_k ${\rho_{\xi,k}}$ %(long_name='k-financial shock persistence')
    rho_xi_pi ${\rho_{\xi,\pi}}$ %(long_name='pi-financial shock persistence')
    rho_gz ${\rho_{gz}}$ %(long_name='interaction production government ')
    cmap % coeff. lagged shock
    cmaw % coeff. lagged shock
    rho_R ${\rho_{R}}$ %(long_name='Taylor rule persistence')
    nu_1 ${\nu_{1}}$ %(long_name='Taylor rule feedback')
    nu_2 ${\nu_{2}}$ %(long_name='Taylor rule feedback')
    nu_3 ${\nu_{3}}$ %(long_name='Taylor rule feedback')
    thek ${\theta_{k}}$ %(long_name='Tightness of collateral constraint') 
    thepi ${\theta_{\pi}}$ %(long_name='Tightness of flow constraint')
    cpn ${cpn}$ %(long_name='Coupon payment of long-term bond')
    gamma_lt ${\gamma_{lt}}$ %(long_name='Decay rate of long-term bond')
    share_pi ${s_{\pi}}$ %(long_name='Share of pi-type firms')
    theta_u ${\theta_{u}}$ %(long_name='Exponent for capital utilization') 
    netissue netissueirf
    ap1 a0 am1 am2 am3
    a0q am1q am2q am3q am4q
    iota
    siggz_k siggz_pi
    siggzeta_k siggzeta_pi
    siggdd siggdd_k siggdd_pi
    siggxi siggxi_k siggxi_pi
    ;

% Parameter values

load params

set_param_value('betta',pars.betta)
set_param_value('tau_k',pars.tau_k)
set_param_value('tau_pi',pars.tau_pi)
set_param_value('theta_k',pars.theta_k)
set_param_value('theta_pi',pars.theta_pi)
set_param_value('delta_k',pars.delta_k)
set_param_value('delta_pi',pars.delta_pi)
set_param_value('xi_bar',pars.xi_bar)
set_param_value('G_bar',pars.G_bar)
set_param_value('siggma',pars.siggma)
set_param_value('epsilon',pars.epsilon)
set_param_value('h',pars.h)
set_param_value('omega',pars.omega)
set_param_value('phi',pars.phi)
set_param_value('varrho',pars.varrho)
set_param_value('psi',pars.psi)
set_param_value('kappa',pars.kappa)
set_param_value('eta_bar',pars.eta_bar)
set_param_value('upsilon_bar',pars.upsilon_bar)
set_param_value('rho_z',pars.rho_z)
set_param_value('rho_z_k',pars.rho_z_k)
set_param_value('rho_z_pi',pars.rho_z_pi)
set_param_value('rho_zeta',pars.rho_zeta)
set_param_value('rho_zeta_k',pars.rho_zeta_k)
set_param_value('rho_zeta_pi',pars.rho_zeta_pi)
set_param_value('rho_dd',pars.rho_dd)
set_param_value('rho_dd_k',pars.rho_dd_k)
set_param_value('rho_dd_pi',pars.rho_dd_pi)
set_param_value('rho_gamma',pars.rho_gamma)
set_param_value('rho_eta',pars.rho_eta)
set_param_value('rho_upsilon',pars.rho_upsilon)
set_param_value('rho_G',pars.rho_G)
set_param_value('rho_varsigma',pars.rho_varsigma)
set_param_value('rho_xi',pars.rho_xi)
set_param_value('rho_xi_k',pars.rho_xi_k)
set_param_value('rho_xi_pi',pars.rho_xi_pi)
set_param_value('rho_gz',pars.rho_gz)
set_param_value('cmap',pars.cmap)
set_param_value('cmaw',pars.cmaw)
set_param_value('rho_R',pars.rho_R)
set_param_value('nu_1',pars.nu_1)
set_param_value('nu_2',pars.nu_2)
set_param_value('nu_3',pars.nu_3)
set_param_value('thek',pars.thek)
set_param_value('thepi',pars.thepi)
set_param_value('cpn',pars.cpn)
set_param_value('gamma_lt',pars.gamma_lt)
set_param_value('theta_u',pars.theta_u)
set_param_value('share_pi',pars.share_pi)
set_param_value('netissue',pars.netissue)
set_param_value('netissueirf',pars.netissueirf)
set_param_value('iota',pars.iota) 
set_param_value('ap1',pars.ap1) 
set_param_value('a0',pars.a0)
set_param_value('am1',pars.am1)
set_param_value('am2',pars.am2)
set_param_value('am3',pars.am3) 
set_param_value('a0q',pars.a0q)
set_param_value('am1q',pars.am1q)
set_param_value('am2q',pars.am2q)
set_param_value('am3q',pars.am3q)
set_param_value('am4q',pars.am4q)

set_param_value('siggz_k',pars.siggz_k)
set_param_value('siggz_pi',pars.siggz_pi)
set_param_value('siggzeta_k',pars.siggzeta_k)
set_param_value('siggzeta_pi',pars.siggzeta_pi)
set_param_value('siggdd',pars.siggdd)
set_param_value('siggdd_k',pars.siggdd_k)
set_param_value('siggdd_pi',pars.siggdd_pi)
set_param_value('siggxi',pars.siggxi)
set_param_value('siggxi_k',pars.siggxi_k)
set_param_value('siggxi_pi',pars.siggxi_pi)
   
model;

% -----------------------------------------------------------------------
% Auxilary equations
% -----------------------------------------------------------------------

% stochastic discount factor
#lambda = (c-h*c(-1))^(-siggma) + (-h)*betta*gamma(+1)/gamma * (c(+1)-h*c)^(-siggma); % HH Lagrange multiplier for budget constraint
#lambda_plus_1 = (c(+1)-h*c)^(-siggma) + (-h)*betta*gamma(+2)/gamma(+1) * (c(+2)-h*c(+1))^(-siggma);
#lambda_plus_2 = (c(+2)-h*c(+1))^(-siggma) + (-h)*betta*gamma(+3)/gamma(+2) * (c(+3)-h*c(+2))^(-siggma);
#lambda_plus_3 = (c(+3)-h*c(+2))^(-siggma) + (-h)*betta*gamma(+4)/gamma(+3) * (c(+4)-h*c(+3))^(-siggma);
#lambda_plus_4 = (c(+4)-h*c(+3))^(-siggma) + (-h)*betta*gamma(+5)/gamma(+4) * (c(+5)-h*c(+4))^(-siggma);

#m_t_plus_1 = betta*gamma(+1)*lambda_plus_1/(gamma*lambda);
#m_t_plus_2 = betta^2*gamma(+2)*lambda_plus_2/(gamma*lambda);
#m_t_plus_3 = betta^3*gamma(+3)*lambda_plus_3/(gamma*lambda);
#m_t_plus_4 = betta^4*gamma(+4)*lambda_plus_4/(gamma*lambda);


% dividend adjustment cost
#varphi_k        =d_k    +   kappa*(d_k     - steady_state(d_k))^2;
#varphi_d_k      =1    + 2*kappa*(d_k     - steady_state(d_k));
#varphi_d_k_tp1  =1    + 2*kappa*(d_k(+1)     - steady_state(d_k));

#varphi_pi       =d_pi    +   kappa*(d_pi     - steady_state(d_pi))^2;
#varphi_d_pi     =1    + 2*kappa*(d_pi     - steady_state(d_pi));
#varphi_d_pi_tp1 =1    + 2*kappa*(d_pi(+1)     - steady_state(d_pi));

% Real revenue
#F_k = (dd*dd_k)*Y^((eta-1)/eta)*y_k^(1/eta);
#F_u_k = (dd*dd_k/eta) * Y^((eta-1)/eta) * (theta_k * theta_u) * y_k^(1/eta) / u_k;
#F_k_k_tp1 =  (dd(+1)*dd_k(+1)/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (theta_k) * y_k(+1)^(1/eta(+1)) / k_k;
#F_n_k = (dd*dd_k/eta) * Y^((eta-1)/eta) * (1 - theta_k) * y_k^(1/eta) / n_k;

#F_pi = (dd*dd_pi)*Y^((eta-1)/eta)*y_pi^(1/eta);
#F_u_pi = (dd*dd_pi/eta) * Y^((eta-1)/eta) * (theta_pi * theta_u) * y_pi^(1/eta) / u_pi;
#F_k_pi_tp1 =  (dd(+1)*dd_pi(+1)/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (theta_pi) * y_pi(+1)^(1/eta(+1)) / k_pi;
#F_n_pi = (dd*dd_pi/eta) * Y^((eta-1)/eta) * (1 - theta_pi) * y_pi^(1/eta) / n_pi;

% Intermediate goods demand
#D_u_k = (dd*dd_k *(1-eta)/eta) * Y^((eta-1)/eta) * (theta_k * theta_u) * y_k^(1/eta - 1) / u_k;
#D_k_k_tp1 = (dd(+1)*dd_k(+1) *(1-eta(+1))/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (theta_k) * y_k(+1)^(1/eta(+1) - 1) / k_k;
#D_n_k = (dd*dd_k *(1-eta)/eta) * Y^((eta-1)/eta) * (1- theta_k) * y_k^(1/eta - 1) / n_k;

#D_u_pi = (dd*dd_pi *(1-eta)/eta) * Y^((eta-1)/eta) * (theta_pi * theta_u) * y_pi^(1/eta - 1) / u_pi;
#D_k_pi_tp1 = (dd(+1)*dd_pi(+1) *(1-eta(+1))/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (theta_pi) * y_pi(+1)^(1/eta(+1) - 1) / k_pi;
#D_n_pi = (dd*dd_pi *(1-eta)/eta) * Y^((eta-1)/eta) * (1- theta_pi) * y_pi^(1/eta - 1) / n_pi;

% Upper bound of enforcement constraint
#b_bar_u_k = 0;
#b_bar_k_prime_k = (1-delta_k)*pk_k(+1);

#b_bar_u_pi = F_u_pi;
#b_bar_k_prime_pi = 0;

% Utilization costs
#Psi_k         =vartheta_k*(u_k^(1+psi)-1)/(1+psi);
#Psi_k_tp1     =vartheta_k*(u_k(+1)^(1+psi)-1)/(1+psi); %!!!!!!!!!!!!!!!!!!!
#Psi_u_k       =vartheta_k*u_k^(psi);

#Psi_pi        =vartheta_pi*(u_pi^(1+psi)-1)/(1+psi);
#Psi_pi_tp1    =vartheta_pi*(u_pi(+1)^(1+psi)-1)/(1+psi); %!!!!!!!!!!!!!!!!!
#Psi_u_pi      =vartheta_pi*u_pi^(psi);

% Investment adjustment costs
#Upsilon_k                = (zeta*zeta_k)*(1-varrho*(invest_k/invest_k(-1)-iota)^2)*invest_k; % Jermann and Quadrini 2012 p.263
#Upsilon_i_k              = (zeta*zeta_k)*(-2*varrho*(invest_k/invest_k(-1)-iota)*(1/invest_k(-1)))*invest_k+(zeta*zeta_k)*(1-varrho*(invest_k/invest_k(-1)-iota)^2);
#Upsilon_iminus1_at_k_tp1 = (zeta(+1)*zeta_k(+1))*(-2*varrho*(invest_k(+1)/invest_k-iota)*(-invest_k(+1)/invest_k^2))*invest_k(+1);

#Upsilon_pi                = (zeta*zeta_pi)*(1-varrho*(invest_pi/invest_pi(-1)-iota)^2)*invest_pi; % Jermann and Quadrini 2012 p.263
#Upsilon_i_pi              = (zeta*zeta_pi)*(-2*varrho*(invest_pi/invest_pi(-1)-iota)*(1/invest_pi(-1)))*invest_pi+(zeta*zeta_pi)*(1-varrho*(invest_pi/invest_pi(-1)-iota)^2);
#Upsilon_iminus1_at_pi_tp1 = (zeta(+1)*zeta_pi(+1))*(-2*varrho*(invest_pi(+1)/invest_pi-iota)*(-invest_pi(+1)/invest_pi^2))*invest_pi(+1);

% Price adjustment costs
#G_cost_k                 = phi/2*(P_k/P_k(-1)-1)^2*Y; % Jermann and Quadrini 2012 eq. (25)
#G_cost_p_k               = phi*(P_k/P_k(-1)-1)*Y/P_k(-1);
#G_cost_pminus1_k_at_tp1  = phi*(P_k(+1)/P_k-1)*Y(+1)*(-P_k(+1)/(P_k^2));

#G_cost_pi                 = phi/2*(P_pi/P_pi(-1)-1)^2*Y; 
#G_cost_p_pi               = phi*(P_pi/P_pi(-1)-1)*Y/P_pi(-1);
#G_cost_pminus1_pi_at_tp1  = phi*(P_pi(+1)/P_pi-1)*Y(+1)*(-P_pi(+1)/(P_pi^2));

% Wage equation
#Phi = (epsilon*(upsilon_bar-1)*(1-betta*omega))/(epsilon*(upsilon_bar-1)+upsilon_bar);

% Value functions
#V_k_k_tp1 = (F_k_k_tp1 - Psi_k_tp1)/varphi_d_k_tp1 - chi_k(+1)*D_k_k_tp1 + (1-delta_k)*Q_k(+1);
#V_b_k_tp1 = -(1/(P(+1)*varphi_d_k_tp1)) * ((1-gamma_lt)*ql_k(+1) + (cpn + gamma_lt)) + netissue*mu_k(+1) * (1-gamma_lt) * ql(+1)/P(+1);

#V_k_pi_tp1 = (F_k_pi_tp1 - Psi_pi_tp1)/varphi_d_pi_tp1 + (xi(+1)*xi_pi(+1))*mu_pi(+1)*thepi*F_k_pi_tp1* a0/(ap1+a0+am1+am2+am3) - chi_pi(+1)*D_k_pi_tp1 + (1-delta_pi)*Q_pi(+1); 
#V_b_pi_tp1 = -(1/(P(+1)*varphi_d_pi_tp1)) * ((1-gamma_lt)*ql_pi(+1) + (cpn + gamma_lt)) + netissue*mu_pi(+1) * (1-gamma_lt) * ql(+1)/P(+1);

% marginal products
#mpn_k  = (1-theta_k)*y_k/n_k;
#mpn_pi = (1-theta_pi)*y_pi/n_pi;

% -----------------------------------------------------------------------
% Equilibrium conditions for endogenous variables (41 equations)
% -----------------------------------------------------------------------

[name='1.) HH Euler equation for bonds'] % 1 equation
1=m_t_plus_1*((cpn + gamma_lt) + (1 - gamma_lt)*ql(+1))/ql *P/P(+1); % long-term
ql = 1/(1+r);


[name='2.) Capital utilization'] % 2 equations
F_u_k  - Psi_u_k * k_k(-1) + varphi_d_k * ((xi*xi_k)*mu_k *thek * b_bar_u_k - chi_k*D_u_k) = 0;
F_u_pi - Psi_u_pi * k_pi(-1) + varphi_d_pi * ((xi*xi_pi)*mu_pi *thepi * b_bar_u_pi - chi_pi*D_u_pi) = 0;

[name='3.) Euler equation for capital'] % 2 equations
Q_k = (xi*xi_k)*mu_k*thek*b_bar_k_prime_k + m_t_plus_1 * V_k_k_tp1;
Q_pi = (xi*xi_pi)*mu_pi*thepi*b_bar_k_prime_pi + (xi*xi_pi)*mu_pi*thepi*ap1/(ap1+a0+am1+am2+am3)*F_k_pi_tp1 
                                       + m_t_plus_1 * V_k_pi_tp1
                                       + m_t_plus_2 * mu_pi(+2)*(xi(+2)*xi_pi(+2))*thepi*am1/(ap1+a0+am1+am2+am3)*F_k_pi_tp1 
                                       + m_t_plus_3 * mu_pi(+3)*(xi(+3)*xi_pi(+3))*thepi*am2/(ap1+a0+am1+am2+am3)*F_k_pi_tp1 
                                       + m_t_plus_4 * mu_pi(+4)*(xi(+4)*xi_pi(+4))*thepi*am3/(ap1+a0+am1+am2+am3)*F_k_pi_tp1;

[name='4.) Price of capital'] % 2 equations
Q_k*Upsilon_i_k + m_t_plus_1 *Q_k(+1)*Upsilon_iminus1_at_k_tp1 - 1/varphi_d_k  = 0;
Q_pi*Upsilon_i_pi + m_t_plus_1 *Q_pi(+1)*Upsilon_iminus1_at_pi_tp1 - 1/varphi_d_pi  = 0;

[name='5.) Law of motion for capital'] % 2 equations
k_k=(1-delta_k)*k_k(-1) + Upsilon_k;
k_pi=(1-delta_pi)*k_pi(-1) + Upsilon_pi;

[name='6.) Wage FOC'] % originally 1 equation, but adding 4 log-difference variables makes this 5 equations.
chat=log(c)-log(steady_state(c));
upsilonhat=(log(upsilon)-log(upsilon_bar));
wopthat=(log(w_opt)-log(steady_state(w_opt)));
What=(log(W)-log(steady_state(W)));
%-((h*siggma*Phi)/(1-h))*chat(-1)+((siggma*Phi)/(1-h))*chat+Phi*(log(P)-log(steady_state(P)))+Phi*upsilonhat
%    +Phi/epsilon*(log(n)-log(steady_state(n)))+(upsilon_bar*Phi)/((upsilon_bar-1)*epsilon)*What
%    +betta*omega*wopthat(+1)-wopthat=0; % Jermann and Quadrini 2012 Specification

1/(1-betta*h)*(-(h*siggma*Phi)/(1-h)*chat(-1) + (siggma*Phi)/(1-h)*chat) + 
(betta*h)/(1-betta*h)*(-(siggma*Phi)/(1-h)*chat(+1) + (h*siggma*Phi)/(1-h)*chat + gamma(+1) - gamma) +
Phi*(log(P)-log(steady_state(P)))+Phi*upsilonhat+
Phi/epsilon*(log(n)-log(steady_state(n)))+
(upsilon_bar*Phi)/((upsilon_bar-1)*epsilon)*What+betta*omega*wopthat(+1)-wopthat=0;

[name='7.)Wage index'] % 1 equation
W=(omega*W(-1)^(1/(1-upsilon))+(1-omega)*w_opt^(1/(1-upsilon)))^(1-upsilon);

[name='8.) Labor Demand'] % 2 equations
(F_n_k - W/P) / varphi_d_k - chi_k*D_n_k = 0;
(F_n_pi - W/P) / varphi_d_pi - chi_pi*D_n_pi + (xi*xi_pi)*mu_pi*thepi*(F_n_pi - W/P)*a0/(ap1+a0+am1+am2+am3)
                                             + m_t_plus_1 * (mu_pi(+1)*(xi(+1)*xi_pi(+1))*thepi*(F_n_pi - W/P)*am1/(ap1+a0+am1+am2+am3))
                                             + m_t_plus_2 * (mu_pi(+2)*(xi(+2)*xi_pi(+2))*thepi*(F_n_pi - W/P)*am2/(ap1+a0+am1+am2+am3))
                                             + m_t_plus_3 * (mu_pi(+3)*(xi(+3)*xi_pi(+3))*thepi*(F_n_pi - W/P)*am3/(ap1+a0+am1+am2+am3))
                                             = 0;

[name='9.) Bond demand'] % 2 equations
(1/(P*varphi_d_k))*(ql_k) - mu_k *(ql/(P)) + m_t_plus_1*V_b_k_tp1 = 0;
(1/(P*varphi_d_pi))*(ql_pi) - mu_pi *(ql/(P)) + m_t_plus_1*V_b_pi_tp1 = 0;

[name='10.) Nominal price setting FOC'] % 2 equations
G_cost_p_k/varphi_d_k + m_t_plus_1*G_cost_pminus1_k_at_tp1/varphi_d_k_tp1 - chi_k/P = 0;
G_cost_p_pi/varphi_d_pi + m_t_plus_1*G_cost_pminus1_pi_at_tp1/varphi_d_pi_tp1 - chi_pi/P = 0;

[name='11.) Firm value'] % 3 equations
V_k=d_k+m_t_plus_1*V_k(+1);
V_pi=d_pi+m_t_plus_1*V_pi(+1);

[name='12.) Enforcement constraint'] % 2 equations
ql*(b_k - netissue*(1-gamma_lt)*b_k(-1))/(P) = (xi*xi_k)*thek*pk_k(+1)*(1-delta_k)*k_k;
ql*(b_pi - netissue*(1-gamma_lt)*b_pi(-1))/(P) = (xi*xi_pi)*thepi*((ap1*Pi_pi(+1)+a0*Pi_pi+am1*Pi_pi(-1)+am2*Pi_pi(-2)+am3*Pi_pi(-3))/(ap1+a0+am1+am2+am3));

[name='13.) Firm budget'] % 2 equations 
P*(F_k - Psi_k * k_k(-1)) + (b_k - (1-gamma_lt)*b_k(-1))*ql_k - (cpn + gamma_lt)*b_k(-1) = W*n_k + P*G_cost_k + P*varphi_k + P*invest_k;
P*(F_pi - Psi_pi * k_pi(-1)) + (b_pi - (1-gamma_lt)*b_pi(-1))*ql_pi - (cpn + gamma_lt)*b_pi(-1) = W*n_pi + P*G_cost_pi + P*varphi_pi + P*invest_pi;

[name='14.) HH budget constraint'] % 1 equation
P*c + (B - (1-gamma_lt) * B(-1))*ql + T = W*n + (cpn + gamma_lt)*B(-1) + P*d;

[name='15.) Government budget'] % 1 equation
P*G+ (1-share_pi)*(b_k - (1-gamma_lt)*b_k(-1))*(ql_k-ql) + share_pi*(b_pi - (1-gamma_lt)*b_pi(-1))*(ql_pi-ql)-T=0;

[name='16.) Monetary policy'] % 1 equation 
rho_R*(r(-1)-steady_state(r))+(1-rho_R)*nu_1*(P-P(-1))+((1-rho_R)*nu_2+nu_3)*(Y-steady_state(Y))-nu_3*(Y(-1)-steady_state(Y))+var_sigma-(r-steady_state(r))=0;

[name='17.)Definition output'] % 2 equations
y_k=exp(z + z_k)*((u_k^theta_u)*k_k(-1))^theta_k*n_k^(1-theta_k);
y_pi=exp(z + z_pi)*((u_pi^theta_u)*k_pi(-1))^theta_pi*n_pi^(1-theta_pi);

[name='18.) Definition of relevant capital price'] % 2 equations
pk_k = (a0q*Q_k + am1q*Q_k(-1) + am2q*Q_k(-2) + am3q*Q_k(-3) + am4q*Q_k(-4))/(a0q+am1q+am2q+am3q+am4q);
pk_pi = (a0q*Q_pi + am1q*Q_pi(-1) + am2q*Q_pi(-2) + am3q*Q_pi(-3) + am4q*Q_pi(-4))/(a0q+am1q+am2q+am3q+am4q);

[name='19.) Definition of the interest rates'] % 3 equations
ql_k   = 1/(1+(1-tau_k)*(1/ql - 1));
ql_pi  = 1/(1+(1-tau_pi)*(1/ql - 1));

[name='20.) Demand equation for one sector'] % 1 equations
P_k/P = (dd*dd_k) * (Y/y_k)^((eta-1)/eta);

[name='21.) Aggregation'] % 7 equations
Y = ((1-share_pi)*(dd)*(dd_k)*y_k^(1/eta) + share_pi*(dd)*(dd_pi)*y_pi^(1/eta))^eta;
P = ((1-share_pi)/((dd*dd_k)^(eta/(1-eta)))*P_k^(1/(1-eta)) + (share_pi)/((dd*dd_pi)^(eta/(1-eta)))*P_pi^(1/(1-eta)))^(1-eta);
n = (1-share_pi)*n_k + share_pi*n_pi;
B = (1-share_pi)*b_k + share_pi*b_pi;
d = (1-share_pi)*d_k + share_pi*d_pi;
invest = (1-share_pi)*invest_k + share_pi*invest_pi;

[name='22.) Definition of earnings'] % 2 equations (only for pi-sector)
Pi_pi = F_pi - W/P*n_pi;

% -----------------------------------------------------------------------
% Exogenous process (15 equations)
% -----------------------------------------------------------------------

[name='LOM common TFP shock']
z=rho_z*z(-1)+eps_z;
[name='LOM k-sector TFP shock']
z_k=rho_z_k*z_k(-1)+eps_z_k;
[name='LOM pi-sector TFP shock']
z_pi=rho_z_pi*z_pi(-1)+eps_z_pi;

[name='LOM common MEI shock']
log(zeta/1)=rho_zeta*log(zeta(-1)/1)+eps_zeta;
[name='LOM k-sector MEI shock']
log(zeta_k/1)=rho_zeta_k*log(zeta_k(-1)/1)+eps_zeta_k;
[name='LOM pi-sector MEI shock']
log(zeta_pi/1)=rho_zeta_pi*log(zeta_pi(-1)/1)+eps_zeta_pi;

[name='LOM common demand shock']
log(dd/1)=rho_dd*log(dd(-1)/1)+eps_dd;
[name='LOM k-sector demand shock']
log(dd_k/1)=rho_dd_k*log(dd_k(-1)/1)+eps_dd_k;
[name='LOM pi-sector demand shock']
log(dd_pi/1)=rho_dd_pi*log(dd_pi(-1)/1)+eps_dd_pi;

[name='LOM preference shock']
log(gamma/1)=rho_gamma*log(gamma(-1)/1)+eps_gamma;

[name='LOM price shock']
log(eta/eta_bar)=rho_eta*log(eta(-1)/eta_bar)+eps_eta-cmap*eps_eta(-1);

[name='LOM wage markup shock']
log(upsilon/upsilon_bar) = rho_upsilon*log(upsilon(-1)/upsilon_bar)+eps_upsilon-cmaw*eps_upsilon(-1);

[name='LOM spending shock']
log(G/G_bar)=rho_G*log(G(-1)/G_bar)+rho_gz*(z-z(-1))+eps_G;
%G - G_bar=rho_G*(G(-1)-G_bar)+rho_gz*(z-z(-1))+eps_G; % to make zero steady state government spending

[name='LOM monetissueary shock']
var_sigma = rho_varsigma*var_sigma(-1)+eps_varsigma;

[name='LOM financial shock']
log(xi/xi_bar)=rho_xi*log(xi(-1)/xi_bar)+eps_xi;
log(xi_k/xi_bar)=rho_xi_k*log(xi_k(-1)/xi_bar)+eps_xi_k;
log(xi_pi/xi_bar)=rho_xi_pi*log(xi_pi(-1)/xi_bar)+eps_xi_pi;

% -----------------------------------------------------------------------
% Variables for observations
% -----------------------------------------------------------------------
y_obs =log(Y) - log(Y(-1));
c_obs =log(c) - log(c(-1));
invest_obs =log(invest)- log(invest(-1));
pi_obs= log(P) - log(P(-1));
r_obs= r-steady_state(r);
n_obs = log(n) - log(n(-1));
W_obs= log(W/P) - log(W(-1)/P(-1));
debt_obs = log(B/(P*(1+r))) - log(B(-1)/(P(-1)*(1+r(-1))));
debt_k_obs = log(b_k/(P*(1+r))) - log(b_k(-1)/(P(-1)*(1+r(-1))));
debt_pi_obs = log(b_pi/(P*(1+r))) - log(b_pi(-1)/(P(-1)*(1+r(-1))));

end;

shocks;
    var eps_z = 0.001;
    var eps_z_k; stderr siggz_k;
    var eps_z_pi; stderr siggz_pi; 
    var eps_zeta =0.001;
    var eps_zeta_k; stderr siggzeta_k;
    var eps_zeta_pi; stderr siggzeta_k;
    var eps_dd; stderr siggdd;
    var eps_dd_k; stderr siggdd_k;
    var eps_dd_pi; stderr siggdd_pi; 
    var eps_gamma =0.001;
    var eps_eta = 0.001;
    var eps_upsilon = 0.001;
    var eps_G = 0.001;
    var eps_varsigma = 0.001;
    var eps_xi; stderr siggxi;
    var eps_xi_k; stderr siggxi_k;
    var eps_xi_pi; stderr siggxi_pi;
end;

estimated_params; % !!! initial values added !!!
siggma,         2, normal_pdf, 1.5, 0.37;
epsilon,        1.75, normal_pdf, 2, 0.75;
h,              0.8, beta_pdf, 0.5, 0.15; % !!! changed !!!
omega,          0.5, beta_pdf, 0.5, 0.15; % !!! changed !!!
phi,          0.1, inv_gamma_pdf, 0.1, 0.3;
varrho,         0.75, inv_gamma_pdf, 0.1, 0.3;
psi,            0.5, beta_pdf, 0.5, 0.15;
kappa,          0.1, inv_gamma_pdf, 0.2, 0.1;
eta_bar,        1.137, beta_pdf, 1.2, 0.1, 1, 2;
upsilon_bar,    1.025, beta_pdf, 1.2, 0.1, 1, 2;
rho_z,          0.5, beta_pdf, 0.5, 0.2;
rho_zeta,       0.5, beta_pdf, 0.5, 0.2;
rho_gamma,      0.5, beta_pdf, 0.5, 0.2;
rho_eta,        0.5, beta_pdf, 0.5, 0.2;
rho_upsilon,    0.5, beta_pdf, 0.5, 0.2;
rho_G,          0.5, beta_pdf, 0.5, 0.2;
rho_varsigma,   0.5, beta_pdf, 0.5, 0.2;
rho_gz,         0.5, beta_pdf, 0.5, 0.2;
cmap,         0.5, beta_pdf, 0.5, 0.2;
cmaw,         0.5, beta_pdf, 0.5, 0.2;
stderr eps_z,           0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_zeta,        0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_gamma,       0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_eta,         0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_upsilon,     0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_G,           0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
stderr eps_varsigma,    0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
rho_R,          0.5, beta_pdf, 0.75, 0.1;
nu_1,           1.5, normal_pdf, 1.5, 0.25;
nu_2,           0.1, normal_pdf, 0.12, 0.05;
nu_3,           0.12, normal_pdf, 0.12, 0.05;

% variables to be commented out depending on the specification
rho_xi,         0.5, beta_pdf, 0.5, 0.2;
%rho_xi_k,       0.5, beta_pdf, 0.5, 0.2;
%rho_xi_pi,       0.5, beta_pdf, 0.5, 0.2;

stderr eps_xi,          0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
%stderr eps_xi_k,        0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
%stderr eps_xi_pi,       0.001*10, inv_gamma_pdf, 0.001*10, 0.05;
%share_pi,       0.5, uniform_pdf, 0.5, sqrt(1/12);
end;

varobs y_obs c_obs invest_obs pi_obs r_obs n_obs W_obs debt_obs;
%varobs y_obs c_obs invest_obs pi_obs r_obs n_obs W_obs debt_k_obs debt_pi_obs;

estimation(mh_jscale=0.25,
    mode_compute=6,
    datafile=dataest,
    mh_nblocks=1,
    mode_check,
    diffuse_filter,
    mh_replic=1000000,
    mh_drop=0.25,
    plot_priors=1,
    bayesian_irf) y_obs c_obs invest_obs pi_obs r_obs n_obs W_obs debt_obs debt_k_obs debt_pi_obs;


stoch_simul(order=1,irf=24,conditional_variance_decomposition=[1,4,8,20,1000],nograph,nodisplay);
shock_decomposition y_obs c_obs invest_obs pi_obs r_obs n_obs W_obs debt_obs debt_k_obs debt_pi_obs;
