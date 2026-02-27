function []=figure2(oo_1,oo_2,oo_3,T)
% This function draws debt response for different specifications
% Inputs: oo_1/oo_2/oo_3 - oo_ files for different pi-shares
%         T: IRFs length

% color scheme
colpi=[51 51 178]/255; 
colk=[254 140 25]/255;

% Panel (a): Debt response by type individual MEIs
    
figure()

plot((0:T),oo_2.irfs.b_pi_pct_eps_v_pi(1:T+1)*100,'LineWidth',4,'Color',colpi) 
hold on
plot((0:T),oo_2.irfs.b_k_pct_eps_v_k(1:T+1)*100,'LineWidth',4,'Color',colk,'LineStyle',':') 
plot((0:T),zeros(1,T+1),'Color','k')
xlim([0 T])
ylim([-2 2])    
grid on
xticks(0:2:T)    
box on
ylabel('%','FontSize',16)
xlabel('Quarters','FontSize',16)

leg=legend('Firms with earnings-based constraint','Firms with collateral constraint');
set(leg,'Interpreter','Latex','fontsize',16);
set(leg,'location','northwest');
legend boxoff 
    
set(gca,'fontsize',16)
    
print(gcf,'-depsc','./fig2_a')

% Panel (b): Aggregate debt response by aggregate MEIs for different pi-share

figure()

plot((0:T),oo_3.irfs.B_pct_eps_v(1:T+1)*100,'LineWidth',4,'Color','k') 
hold on
plot((0:T),oo_1.irfs.B_pct_eps_v(1:T+1)*100,'LineWidth',4,'Color','k','LineStyle','--') 
plot((0:T),zeros(1,T+1),'Color','k')

xlim([0 T])
ylim([-2 2])

grid on
xticks(0:2:T)   
box on

ylabel('%','FontSize',16)
xlabel('Quarters','FontSize',16)
leg=legend('Share of earnings-based borrowers = 80\%','Share of earnings-based borrowers = 20\%');
set(leg,'Interpreter','Latex','fontsize',15);
set(leg,'location','northwest');
legend boxoff

set(gca,'fontsize',16)

print(gcf,'-depsc','./fig2_b')

end