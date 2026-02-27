% > simple mod-file for the DSGE model in Drechsel 2022
     
var  
    % Aggregate variables 
    c ${c}$ %(long_name='Consumption')
    P ${P}$ %(long_name='Price level')
    n ${n}$ %(long_name='Labor')
    d ${d}$ %(long_name='Dividend')
    w_opt ${w^*}$ %(long_name='Optimal Wage')
    W ${W}$ %(long_name='Aggregate Wage Index')
    Y ${Y}$ %(long_name='Output')
    T ${T}$ %(long_name='Lump sum taxes')
    B ${B}$ %(long_name='Bond')
    r ${r}$ %(long_name='One-period Interest Rate')
    wopthat ${\hat w^*}$ %(long_name='optimal wage log deviations')   
    What ${\hat W}$ %(long_name='wage log deviations')   
    upsilonhat ${\hat \upsilon}$ %(long_name='wage markup log deviations')   
    chat  ${\hat c}$ %(long_name='consumption log deviations')

    % Sectoral variables 
    d_k ${d_k}$ %(long_name='k-Dividend')
    d_pi ${d_{\pi}}$ %(long_name='pi-Dividend') 
    y_k ${y_k}$ %(long_name='k-Output')
    y_pi ${y_{\pi}}$ %(long_name='pi-Output')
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
    Qk_pi ${Qk_{\pi}}$ %(long_name='pi-Market value of capital')
    b_k ${b_k}$ %(long_name='k-Bond')
    b_pi ${b_{\pi}}$ %(long_name='pi-Bond')
    V_k ${V_k}$ %(long_name='k-Firm value')
    V_pi ${V_{\pi}}$ %(long_name='pi-Firm value')
    V_Pi_pi ${V^{\pi}_{\pi}}$ %(long_name='pi-Earnings value')
    mu_k ${{\mu}_k}$ %(long_name='k-Lagrange Multiplier enforcement constraint')
    mu_pi ${{\mu}_{\pi}}$ %(long_name='pi-Lagrange Multiplier enforcement constraint')
    zeta_k ${{\zeta}_k}$ %(long_name='k-Lagrange Multiplier demand constraint')
    zeta_pi ${{\zeta}_{\pi}}$ %(long_name='pi-Lagrange Multiplier demand constraint') 
    pk_k ${pk_k}$ %(long_name='k-Capital price in constraint')
    pk_pi ${pk_{pi}}$ %(long_name='pi-Capital price in constraint')
    R_k ${R_{k}}$ %(long_name='k-Gross rate')
    R_pi ${R_{pi}}$ %(long_name='pi-Gross rate')
    
    Pi_k ${\pi_{pi}}$ %(long_name='k-earnings')
    Pi_pi ${\pi_{pi}}$ %(long_name='pi-earnings')
    Pi ${\pi_{pi}}$ %(long_name='Agg earnings')

    % Exogenous variables 
    z ${z}$ %(long_name='Common technology')
    z_k ${z_k}$ %(long_name='k-sector technology')
    z_pi ${z_{\pi}}$ %(long_name='pi-sector technology')

    v ${{v}}$ %(long_name='Common MEI')
    v_k ${{v}_k}$ %(long_name='k-sector MEI')
    v_pi ${{v}_{\pi}}$ %(long_name='pi-sector MEI')

    gamma ${\gamma}$ %(long_name='Preference')
    eta ${\eta}$ %(long_name='Price Markup')
    upsilon ${\upsilon}$ %(long_name='Wage Markup')
    G ${G}$ %(long_name='Government spending')
    var_sigma ${\varsigma}$ %(long_name='Monetary policy shock')
    theta ${\theta}$ %(long_name='Financial Conditions')

    % Variables for IRFs
    b_k_pct         
    b_pi_pct        
    B_pct
    k_pi_rpl
    ;
 
varexo
    eps_v ${\varepsilon_{v}}$ %(long_name='Common MEI shock')
    eps_v_k ${\varepsilon_{{v}_k}}$ %(long_name='k-sector MEI shock')
    eps_v_pi ${\varepsilon_{{v}_{\pi}}$ %(long_name='pi-sector MEI shock')
    ;
 
parameters 
    betta ${\beta}$ %(long_name='discount factor')
    tau_k ${\tau_k}$ %(long_name='k-sector tax wedge')
    tau_pi ${\tau_{\pi}}$ %(long_name='pi-sector tax wedge')
    alpha_k ${\alpha_k}$ %(long_name='k-sector capital share')
    alpha_pi ${\theta_{\pi}}$ %(long_name='pi-sector capital share')
    delta_k ${\delta_k}$ %(long_name='k-sector depreciation')
    delta_pi ${\delta_{\pi}}$ %(long_name='pi-sector depreciation')
    theta_bar ${\bar \theta}$ %(long_name='enforcement constraint') 
    G_bar ${\bar G}$ %(long_name='Average government purchases')
    siggma ${\sigma}$ %(long_name='risk aversion')
    epsilon ${\varepsilon}$ %(long_name='Frisch elasticity')
    vv ${vv}$ %(long_name='Rotemberg price adjustment cost')
    pphi_k ${\phi_k}$ %(long_name='k-sector investment adjustment cost')
    pphi_pi ${\phi_{\pi}}$ %(long_name='pi-sector investment adjustment cost')
    ppsi ${\ppsi}$ %(long_name='equity cost')
    eta_bar ${\bar \eta}$ %(long_name='average price markup ')
    upsilon_bar ${\bar \upsilon}$ %(long_name='average wage markup ')
    rho_v ${\rho_{\v}}$ %(long_name='common investment shock persistence')
    rho_v_k ${\rho_{\v_k}}$ %(long_name='k-sector investment shock persistence')
    rho_v_pi ${\rho_{\v_{\pi}}}$ %(long_name='pi-sector investment shock persistence')
    rho_R ${\rho_{R}}$ %(long_name='Taylor rule persistence')
    nu_1 ${\nu_{1}}$ %(long_name='Taylor rule feedback')
    nu_2 ${\nu_{2}}$ %(long_name='Taylor rule feedback')
    nu_3 ${\nu_{3}}$ %(long_name='Taylor rule feedback')
    thek ${\theta_{k}}$ %(long_name='Tightness of collateral constraint') 
    thepi ${\theta_{\pi}}$ %(long_name='Tightness of flow constraint')
    chi ${\chi}$ %(long_name='Share of pi-type firms')
    ;

% Parameter values

load params

set_param_value('betta',pars.betta)
set_param_value('tau_k',pars.tau_k)
set_param_value('tau_pi',pars.tau_pi)
set_param_value('alpha_k',pars.alpha_k)
set_param_value('alpha_pi',pars.alpha_pi)
set_param_value('delta_k',pars.delta_k)
set_param_value('delta_pi',pars.delta_pi)
set_param_value('theta_bar',pars.theta_bar)
set_param_value('G_bar',pars.G_bar)
set_param_value('siggma',pars.siggma)
set_param_value('epsilon',pars.epsilon)
set_param_value('vv',pars.vv)
set_param_value('pphi_k',pars.pphi_k)
set_param_value('pphi_pi',pars.pphi_pi)
set_param_value('ppsi',pars.ppsi)
set_param_value('eta_bar',pars.eta_bar)
set_param_value('upsilon_bar',pars.upsilon_bar)
set_param_value('rho_v',pars.rho_v)
set_param_value('rho_v_k',pars.rho_v_k)
set_param_value('rho_v_pi',pars.rho_v_pi)
set_param_value('rho_R',pars.rho_R)
set_param_value('nu_1',pars.nu_1)
set_param_value('nu_2',pars.nu_2)
set_param_value('nu_3',pars.nu_3)
set_param_value('thek',pars.thek)
set_param_value('thepi',pars.thepi)
set_param_value('chi',pars.chi)
   
model;

% -----------------------------------------------------------------------
% Authetalary equations
% -----------------------------------------------------------------------

% stochastic discount factor
#lambda = (c)^(-siggma); % HH Lagrange multiplier for budget constraint
#lambda_plus_1 = (c(+1))^(-siggma);

#m_t_plus_1 = betta*gamma(+1)*lambda_plus_1/(gamma*lambda);

% dividend adjustment cost
#varphi_k        =d_k    +   ppsi*(d_k     - steady_state(d_k))^2;
#varphi_d_k      =1    + 2*ppsi*(d_k     - steady_state(d_k));
#varphi_d_k_tp1  =1    + 2*ppsi*(d_k(+1)     - steady_state(d_k));

#varphi_pi        =d_pi    +   ppsi*(d_pi     - steady_state(d_pi))^2;
#varphi_d_pi     =1    + 2*ppsi*(d_pi     - steady_state(d_pi));
#varphi_d_pi_tp1 =1    + 2*ppsi*(d_pi(+1)     - steady_state(d_pi));

% Real revenue
#F_k = Y^((eta-1)/eta)*y_k^(1/eta);
#F_k_k_tp1 =  (1/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (alpha_k) * y_k(+1)^(1/eta(+1)) / k_k;
#F_n_k = (1/eta) * Y^((eta-1)/eta) * (1 - alpha_k) * y_k^(1/eta) / n_k;

#F_pi = Y^((eta-1)/eta)*y_pi^(1/eta);
#F_k_pi_tp1 =  (1/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (alpha_pi) * y_pi(+1)^(1/eta(+1)) / k_pi;
#F_n_pi = (1/eta) * Y^((eta-1)/eta) * (1 - alpha_pi) * y_pi^(1/eta) / n_pi;

% Intermediate goods demand
#D_k_k_tp1 = ((1-eta(+1))/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (alpha_k) * y_k(+1)^(1/eta(+1) - 1) / k_k;
#D_n_k = ((1-eta)/eta) * Y^((eta-1)/eta) * (1- alpha_k) * y_k^(1/eta - 1) / n_k;

#D_k_pi_tp1 = ((1-eta(+1))/eta(+1)) * Y(+1)^((eta(+1)-1)/eta(+1)) * (alpha_pi) * y_pi(+1)^(1/eta(+1) - 1) / k_pi;
#D_n_pi = ((1-eta)/eta) * Y^((eta-1)/eta) * (1- alpha_pi) * y_pi^(1/eta - 1) / n_pi;

% Upper bound of enforcement constraint
#b_bar_k_prime_k = (1-delta_k)*pk_k(+1);

#b_bar_k_prime_pi = 0;

% Investment adjustment costs
#Upsilon_k                = (v*v_k)*(1-pphi_k*(invest_k/invest_k(-1)-1)^2)*invest_k; % Jermann and Quadrini 2012 p.263
#Upsilon_i_k              = (v*v_k)*(-2*pphi_k*(invest_k/invest_k(-1)-1)*(1/invest_k(-1)))*invest_k+(v*v_k)*(1-pphi_k*(invest_k/invest_k(-1)-1)^2);
#Upsilon_iminus1_at_k_tp1 = (v(+1)*v_k(+1))*(-2*pphi_k*(invest_k(+1)/invest_k-1)*(-invest_k(+1)/invest_k^2))*invest_k(+1);

#Upsilon_pi                = (v*v_pi)*(1-pphi_pi*(invest_pi/invest_pi(-1)-1)^2)*invest_pi; % Jermann and Quadrini 2012 p.263
#Upsilon_i_pi              = (v*v_pi)*(-2*pphi_pi*(invest_pi/invest_pi(-1)-1)*(1/invest_pi(-1)))*invest_pi+(v*v_pi)*(1-pphi_pi*(invest_pi/invest_pi(-1)-1)^2);
#Upsilon_iminus1_at_pi_tp1 = (v(+1)*v_pi(+1))*(-2*pphi_pi*(invest_pi(+1)/invest_pi-1)*(-invest_pi(+1)/invest_pi^2))*invest_pi(+1);

% Price adjustment costs
#G_cost_k                 = vv/2*(P_k/P_k(-1)-1)^2*Y; 
#G_cost_p_k               = vv*(P_k/P_k(-1)-1)*Y/P_k(-1);
#G_cost_pminus1_k_at_tp1  = vv*(P_k(+1)/P_k-1)*Y(+1)*(-P_k(+1)/(P_k^2));

#G_cost_pi                 = vv/2*(P_pi/P_pi(-1)-1)^2*Y; 
#G_cost_p_pi               = vv*(P_pi/P_pi(-1)-1)*Y/P_pi(-1);
#G_cost_pminus1_pi_at_tp1  = vv*(P_pi(+1)/P_pi-1)*Y(+1)*(-P_pi(+1)/(P_pi^2));

% Wage equation
#Phi = (epsilon*(upsilon_bar-1))/(epsilon*(upsilon_bar-1)+upsilon_bar);

% Value functions
#V_k_k_tp1 = (F_k_k_tp1)/varphi_d_k_tp1 - zeta_k(+1)*D_k_k_tp1 + (1-delta_k)*Q_k(+1);
#V_b_k_tp1 = -(1/(P(+1)*varphi_d_k_tp1));

#V_k_pi_tp1 = (F_k_pi_tp1)/varphi_d_pi_tp1 + theta(+1)*mu_pi(+1)*thepi*F_k_pi_tp1 - zeta_pi(+1)*D_k_pi_tp1 + (1-delta_pi)*Q_pi(+1); 
#V_b_pi_tp1 = -(1/(P(+1)*varphi_d_pi_tp1));

% marginal products
#mpn_k  = (1-alpha_k)*y_k/n_k;
#mpn_pi = (1-alpha_pi)*y_pi/n_pi;

% -----------------------------------------------------------------------
% Equilibrium conditions for endogenous variables 
% -----------------------------------------------------------------------

[name='1.) HH Euler equation for bonds'] 
1=m_t_plus_1*(1+r)*P/P(+1);

[name='2.) Euler equation for capital'] 
Q_k = theta*mu_k*thek*b_bar_k_prime_k + m_t_plus_1 * V_k_k_tp1;
Q_pi = theta*mu_pi*thepi*b_bar_k_prime_pi + m_t_plus_1 * V_k_pi_tp1;

[name='3.) Price of capital'] 
Q_k*Upsilon_i_k + m_t_plus_1 *Q_k(+1)*Upsilon_iminus1_at_k_tp1 - 1/varphi_d_k  = 0;
Q_pi*Upsilon_i_pi + m_t_plus_1 *Q_pi(+1)*Upsilon_iminus1_at_pi_tp1 - 1/varphi_d_pi  = 0;

[name='4.) Law of motion for capital'] 
k_k=(1-delta_k)*k_k(-1) + Upsilon_k;
k_pi=(1-delta_pi)*k_pi(-1) + Upsilon_pi;

[name='5.) Wage FOC'] 
chat=log(c)-log(steady_state(c));
upsilonhat=(log(upsilon)-log(upsilon_bar));
wopthat=(log(w_opt)-log(steady_state(w_opt)));
What=(log(W)-log(steady_state(W)));
(siggma*Phi)*chat +
Phi*(log(P)-log(steady_state(P)))+Phi*upsilonhat+
Phi/epsilon*(log(n)-log(steady_state(n)))+
(upsilon_bar*Phi)/((upsilon_bar-1)*epsilon)*What-wopthat=0;

[name='6.)Wage index'] 
W=w_opt;

[name='7.) Labor Demand'] 
(F_n_k - W/P) / varphi_d_k - zeta_k*D_n_k = 0;
(F_n_pi - W/P) / varphi_d_pi - zeta_pi*D_n_pi + theta*mu_pi*thepi*(F_n_pi - W/P) = 0;

[name='8.) Bond demand'] 
(1/(P*varphi_d_k))*(1/R_k) - mu_k *((1/(1+r))/(P)) + m_t_plus_1*V_b_k_tp1 = 0;
(1/(P*varphi_d_pi))*(1/R_pi) - mu_pi *((1/(1+r))/(P)) + m_t_plus_1*V_b_pi_tp1 = 0;

[name='9.) Nominal price setting FOC'] 
G_cost_p_k/varphi_d_k + m_t_plus_1*G_cost_pminus1_k_at_tp1/varphi_d_k_tp1 - zeta_k/P = 0;
G_cost_p_pi/varphi_d_pi + m_t_plus_1*G_cost_pminus1_pi_at_tp1/varphi_d_pi_tp1 - zeta_pi/P = 0;

[name='10.) Firm value'] 
V_k=d_k+m_t_plus_1*V_k(+1);
V_pi=d_pi+m_t_plus_1*V_pi(+1);

V_Pi_pi=Pi_pi+m_t_plus_1*V_Pi_pi(+1);

[name='11.) Enforcement constraint'] 
(1/(1+r))*(b_k)/(P) = theta*thek*pk_k(+1)*(1-delta_k)*k_k;
(1/(1+r))*(b_pi)/(P) = theta*thepi*Pi_pi;

[name='12.) Firm budget']  
P*(F_k) + b_k/R_k - b_k(-1) = W*n_k + P*G_cost_k + P*varphi_k + P*invest_k;
P*(F_pi) + b_pi/R_pi - b_pi(-1) = W*n_pi + P*G_cost_pi + P*varphi_pi + P*invest_pi;

[name='13.) HH budget constraint'] 
P*c + B*(1/(1+r)) + T = W*n + B(-1) + P*d;

[name='14.) Government budget'] 
P*G+ (1-chi)*(b_k)*(1/R_k-1/(1+r)) + chi*(b_pi)*(1/R_pi-1/(1+r))-T=0;

[name='15.) Monetary policy']  
rho_R*(r(-1)-steady_state(r))+(1-rho_R)*nu_1*(P-P(-1))+((1-rho_R)*nu_2+nu_3)*(Y-steady_state(Y))-nu_3*(Y(-1)-steady_state(Y))+var_sigma-(r-steady_state(r))=0;

[name='16.) Definition output']
y_k=exp(z + z_k)*(k_k(-1))^alpha_k*n_k^(1-alpha_k);
y_pi=exp(z + z_pi)*(k_pi(-1))^alpha_pi*n_pi^(1-alpha_pi);

[name='17.) Definition of relevant capital price'] 
pk_k = Q_k;
pk_pi = Q_pi;

[name='18.) Definition of the interest rates'] 
R_k   = 1+(1-tau_k)*r;
R_pi  = 1+(1-tau_pi)*r;

[name='19.) Demand equation for one sector'] 
P_k/P = (Y/y_k)^((eta-1)/eta);

[name='20.) Aggregation'] 
Y = ((1-chi)*y_k^(1/eta) + chi*y_pi^(1/eta))^eta;
P = ((1-chi)*P_k^(1/(1-eta)) + chi*P_pi^(1/(1-eta)))^(1-eta);
n = (1-chi)*n_k + chi*n_pi;
B = (1-chi)*b_k + chi*b_pi;
d = (1-chi)*d_k + chi*d_pi;
Pi = (1-chi)*Pi_k + chi*Pi_pi;

[name='21.) Definition of earnings']
Pi_k = F_k - W/P*n_k;
Pi_pi = F_pi - W/P*n_pi;

[name='22.) Market value of capital']
Qk_pi = Q_pi*k_pi(-1);
k_pi_rpl = k_pi(-1)/(v*v_pi);

% -----------------------------------------------------------------------
% Fix irrelvant exogenous variables
% -----------------------------------------------------------------------

z=0; z_k = 0; z_pi = 0;
gamma    = 1;
eta      = eta_bar;
upsilon  = upsilon_bar;
G        = G_bar;
var_sigma = 0;
theta    = theta_bar;

% -----------------------------------------------------------------------
% Exogenous process 
% -----------------------------------------------------------------------

[name='LOM common MEI shock']
log(v/1)=rho_v*log(v(-1)/1)+eps_v;
[name='LOM k-sector MEI shock']
log(v_k/1)=rho_v_k*log(v_k(-1)/1)+eps_v_k;
[name='LOM pi-sector MEI shock']
log(v_pi/1)=rho_v_pi*log(v_pi(-1)/1)+eps_v_pi;

% -----------------------------------------------------------------------
% Variables for IRFs
% -----------------------------------------------------------------------

b_k_pct         = log((b_k)/(P*(1+r))+ 1e-6); % new debt issuance
b_pi_pct        = log((b_pi)/(P*(1+r))+ 1e-6);
B_pct           = log((B)/(P*(1+r))+ 1e-6);

end;

steady;

check;

shocks;
    var eps_v =0.001;
    var eps_v_k =0.001;
    var eps_v_pi =0.001;
end;

stoch_simul(order=1, irf = 200, nograph, noprint, nodisplay); 
