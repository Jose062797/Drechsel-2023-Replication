function []=figure3(oo_4,T)
% This function draws flow vs. stock variables.
% Inputs: oo_4 - oo_ files for pi-shares = 100%
%         T: IRFs length

% color scheme
colpi=[51 51 178]/255; 
colk=[254 140 25]/255;

X = NaN(6,T);

scaler = 10;

X(1,:) = oo_4.irfs.d_pi_eps_v(1:T).*scaler;
X(2,:) = oo_4.irfs.V_pi_eps_v(1:T);
X(3,:) = oo_4.irfs.Pi_pi_eps_v(1:T).*scaler;
X(4,:) = oo_4.irfs.V_Pi_pi_eps_v(1:T);
X(5,:) = oo_4.irfs.Qk_pi_eps_v(1:T);
X(6,:) = oo_4.irfs.k_pi_rpl_eps_v(1:T);

% Responses by stock vs. flow

titles = {'Dividends','Earnings','Capital'};  

figure()

for j = 1:3
    
    subplot(1,3,j)
    plot((1:T),X(2*j-1,:),'LineWidth',3,'Color',colpi) 
    hold on
    plot((1:T),X(2*j,:),'LineWidth',3,'Color',colpi,'LineStyle',':') 
    plot((1:T),zeros(1,T),'Color','k')
    xlim([1 T])

    grid on
    box on
    
    xlabel('Quarters')

    switch j
        case 1
            leg=legend('Current flow (scaled)','Net present value');
        case 2
            leg=legend('Current flow (scaled)','Net present value');
        case 3
            leg=legend('Market value','Replacement value');
    end
    
    set(leg,'Interpreter','Latex','fontsize',14);
    set(leg,'location','best');
    legend boxoff
    set(gca,'fontsize',15)
    title(titles(j),'Interpreter','Latex','FontSize',18)
    
end

set(gcf,'Position',[50 75 1250 325])

print(gcf,'-depsc','./fig3')

end