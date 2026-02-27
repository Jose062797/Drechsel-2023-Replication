function [ys,params,check] = model_simple_steadystate(ys,exo,M_,options_)
% function [ys,params,check] = model_simple_steadystate(ys,exo,M_,options_)
% computes the steady state for the Jermann_Quadrini_2012_NK.mod and uses a numerical
% solver to do so
% Compatible with Dynare 6.x (signature with M_, options_).
% Inputs: 
%   - ys        [vector] vector of initial values for the steady state of
%                   the endogenous variables
%   - exo       [vector] vector of values for the exogenous variables
%   - M_        [struct] Dynare model structure (Dynare 6)
%   - options_  [struct] Dynare options (Dynare 6)
%
% Output: 
%   - ys        [vector] vector of steady state values for the endogenous variables
%   - params    [vector] updated parameter vector (Dynare 6)
%   - check     [scalar] set to 0 if steady state computation worked and to
%                    1 if not (allows to impose restriction on parameters)
%
% Copyright (C) 2014-2016 Johannes Pfeifer
% 
%  This is free software: you can redistribute it and/or modify
%  it under the terms of the GNU General Public License as published by
%  the Free Software Foundation, either version 3 of the License, or
%  (at your option) any later version.
% 
%  It is distributed in the hope that it will be useful,
%  but WITHOUT ANY WARRANTY; without even the implied warranty of
%  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
%  GNU General Public License for more details.
% 
%  For a copy of the GNU General Public License,
%  see <http://www.gnu.org/licenses/>.

% read out parameters to access them with their name
% Dynare 6 uses cell array for param_names; Dynare 4 used char matrix
NumberOfParameters = M_.param_nbr;
for ii = 1:NumberOfParameters
  if iscell(M_.param_names)
    paramname = M_.param_names{ii};
  else
    paramname = deblank(M_.param_names(ii,:));
  end
  paramname = char(paramname);
  eval([ paramname ' = M_.params(' int2str(ii) ');']);
end

% initialize indicator
check = 0;

%% Enter model equations here

% endogenous variables (41 variables)

% two normalization is possible as Eq 6 and Eq 16 are redundant in SS.
P = 1; % normalization
Y = 0.75181; % normalization 

r  = 1/betta - 1; % Equation 1 (HH bond: ST)
R_k   = 1+(1-tau_k)*r;
R_pi  = 1+(1-tau_pi)*r;

Q_k = 1; 
Q_pi = 1;% Equation 4 (Price of capital)
pk_k = Q_k; % Equation 18 (Price of capital in constraint)
pk_pi = Q_pi;
chat = 0; upsilonhat = 0; wopthat = 0; What = 0; % Equation 6 (SS deviation)

zeta_k = 0; zeta_pi = 0; % Equation 10 (Price FOC)

% Equation 9 (Bond demand)
mu_k = (1/R_k - betta) * (1+r);
mu_pi = (1/R_pi - betta) * (1+r);

% shock variables (16 variables)

z = 0; z_k = 0; z_pi = 0;
v = 1; v_k = 1; v_pi = 1;
gamma = 1;
eta = eta_bar;
upsilon = upsilon_bar;
G = G_bar;
var_sigma = 0;
theta = theta_bar;

% numerically find thek
tol = 1e-6;
diff = 1e6;
thek0 = 0.8;
iter = 0;
maxiter = 1000;

while diff > tol && iter < maxiter
    
    if ~isnan(thek) && iter == 0
        thek0 = thek;
    end

    % find y_k numerically

    if chi > 0 
        options=optimset('display','off'); % set options for numerical solver
        y_k_0 = 0.5;
        [y_k,fval,exitflag]=fsolve(@(y_k)find_y_k(y_k,betta,delta_k,delta_pi,eta,thek,thepi,alpha_k,alpha_pi,mu_k,mu_pi,theta,chi,Y,Q_k,pk_k,Q_pi),y_k_0,options);

        k_k = ((betta/eta)*alpha_k*Y^((eta-1)/eta)*y_k^(1/eta)) / (Q_k-theta*mu_k*thek*(1-delta_k)*pk_k-Q_k*betta*(1-delta_k)); % Equation 3
        y_pi =  ((Y^(1/eta) - (1-chi)*y_k^(1/eta))/chi)^eta; % Equation 21
        k_pi = ((betta/eta)*(1+theta*mu_pi*thepi))*alpha_pi*Y^((eta-1)/eta)*y_pi^(1/eta) / (Q_pi-Q_pi*betta*(1-delta_pi)); % Equation 3
        
        % Equation 17 (Output)
        n_k = (y_k / k_k^alpha_k)^(1/(1-alpha_k)); 
        n_pi = (y_pi / k_pi^alpha_pi)^(1/(1-alpha_pi)); 

        W = (1/eta) *Y^((eta-1)/eta)*(1-alpha_k)*y_k^(1/eta) / n_k; % Equation 8 (Labor demand)    

    elseif chi == 0

        y_k  = Y;
        k_k = ((betta/eta)*alpha_k*Y^((eta-1)/eta)*y_k^(1/eta)) / (Q_k-theta*mu_k*thek*(1-delta_k)*pk_k-Q_k*betta*(1-delta_k));

        % Equation 17 (Output)
        n_k = (y_k / k_k^alpha_k)^(1/(1-alpha_k)); 

        W = (1/eta) *(1-alpha_k)*Y^((eta-1)/eta)*y_k^(1/eta) / n_k; % Equation 8 (Labor demand)

        options=optimset('display','off'); % set options for numerical solver
        y_pi_0 = 0.5;
        [y_pi,fval,exitflag] = fsolve(@(y_pi)find_y_pi(y_pi,W,betta,delta_pi,eta,thepi,alpha_pi,mu_pi,theta,Y,Q_pi),y_pi_0,options);

        k_pi = ((betta/eta)*(1+theta*mu_pi*thepi))*alpha_pi*Y^((eta-1)/eta)*y_pi^(1/eta) / (Q_pi-Q_pi*betta*(1-delta_pi)); % Equation 3
        n_pi = (y_pi / k_pi^alpha_pi)^(1/(1-alpha_pi));    

    end

    invest_k = delta_k*k_k; invest_pi = delta_pi*k_pi; % Equation 5 (LOM capital)


    w_opt = W; % Equation 7 (Wage index)

    % Equation 12 (Enforcement)


    b_pi = (theta*thepi * (Y^((eta-1)/eta)*y_pi^(1/eta) - W/P * n_pi)) * (1+r);
    if isnan(thek) || iter > 0
        thek = ((b_pi/y_pi)*y_k)/(theta*(1-delta_k)*k_k*(1+r));
    end
    b_k = (theta*thek*(1-delta_k)*pk_k*k_k) * (1+r);
    

    diff = abs((thek - thek0)/thek0);
    thek0 = thek;
    iter = iter + 1;

end

if iter == maxiter
   error('Cannot find thek numerically') 
end

% Equation 13 (Firm BC)
d_k = Y^((eta-1)/eta)*y_k^(1/eta) + (1/R_k - 1)*b_k - W*n_k - invest_k;
d_pi = Y^((eta-1)/eta)*y_pi^(1/eta) + (1/R_pi - 1)*b_pi - W*n_pi - invest_pi;

V_k = d_k/(1-betta); V_pi = d_pi/(1-betta); % Equation 11 (Firm value)

T = G + (1-chi)*b_k*(1/R_k - 1/(1+r)) + (chi)*b_pi*(1/R_pi - 1/(1+r)); % Equation 15 (Govt)

% Equation 21 (Agg.)
n = (1-chi)*n_k + chi*n_pi;
B = (1-chi)*b_k + chi*b_pi;
d = (1-chi)*d_k + chi*d_pi;

c = W*n + (1 - 1/(1+r))*B + d - T; % Equation 14 (HH BC)

P_k = (Y/y_k)^((eta-1)/eta); % Equation 20 (Demand equation)
if chi > 0
    P_pi = ((1-(1-chi)*P_k^(1/(1-eta)))/chi)^(1-eta);
elseif chi == 0
    P_pi = (Y/y_pi)^((eta-1)/eta);
end

Pi_k = Y^((eta-1)/eta)*y_k^(1/eta) - W/P*n_k;
Pi_pi = Y^((eta-1)/eta)*y_pi^(1/eta) - W/P*n_pi;
Pi = (1-chi)*Pi_k + chi*Pi_pi;

Qk_pi = Q_pi*k_pi;
V_Pi_pi = Pi_pi/(1-betta);

% Variables for IRFs

b_k_pct         = log((b_k)/(P*(1+r)) + 1e-6); % new debt issuance
b_pi_pct        = log((b_pi)/(P*(1+r)) + 1e-6);
B_pct           = log((B)/(P*(1+r)) + 1e-6);

k_pi_rpl = k_pi;

%% end own model equations

for iter = 1:length(M_.params) %update parameters set in the file
  if iscell(M_.param_names)
    pname = char(M_.param_names{iter});
  else
    pname = deblank(M_.param_names(iter,:));
  end
  eval([ 'M_.params(' num2str(iter) ') = ' pname ';' ])
end

params = M_.params; % required as second output in Dynare 6

NumberOfEndogenousVariables = M_.orig_endo_nbr; %auxiliary variables are set automatically

for ii = 1:NumberOfEndogenousVariables
  if iscell(M_.endo_names)
    varname = char(M_.endo_names{ii});
  else
    varname = deblank(M_.endo_names(ii,:));
  end
  eval(['ys(' int2str(ii) ') = ' varname ';']);
end

end

function resid = find_y_k(y_k,betta,delta_k,delta_pi,eta,thek,thepi,alpha_k,alpha_pi,mu_k,mu_pi,theta,chi,Y,Q_k,pk_k,Q_pi)
% compute y_k numerically

k_k = ((betta/eta)*alpha_k*Y^((eta-1)/eta)*y_k^(1/eta)) / (Q_k-theta*mu_k*thek*(1-delta_k)*pk_k-Q_k*betta*(1-delta_k)); % Equation 3
y_pi =  ((Y^(1/eta) - (1-chi)*y_k^(1/eta))/chi)^eta; % Equation 21
k_pi = ((betta/eta)*(1+theta*mu_pi*thepi))*alpha_pi*Y^((eta-1)/eta)*y_pi^(1/eta) / (Q_pi-Q_pi*betta*(1-delta_pi)); % Equation 3
n_k = (y_k / k_k^alpha_k)^(1/(1-alpha_k)); % Equation 17
n_pi = (y_pi / k_pi^alpha_pi)^(1/(1-alpha_pi)); % Equation 17

resid = ((1-alpha_k) * y_k^(1/eta)/n_k - (1-alpha_pi)*y_pi^(1/eta)/n_pi); % Equation 8

if imag(resid) ~= 0
    resid = 1e5;
end

end

function resid = find_y_pi(y_pi,W,betta,delta_pi,eta,thepi,alpha_pi,mu_pi,theta,Y,Q_pi)
% compute y_pi numerically for chi = 0

k_pi = ((betta/eta)*(1+theta*mu_pi*thepi))*alpha_pi*Y^((eta-1)/eta)*y_pi^(1/eta) / (Q_pi-Q_pi*betta*(1-delta_pi)); % Equation 3
n_pi = (y_pi / k_pi^alpha_pi)^(1/(1-alpha_pi));

resid = ((1/eta) *(1-alpha_pi)*Y^((eta-1)/eta)*y_pi^(1/eta) / n_pi - W); % Equation 8 (labor demand)

if imag(resid) ~= 0
    resid = 1e5;
end

end



