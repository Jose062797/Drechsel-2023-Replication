% Read in the original Excel file that works
DD_y_obs=xlsread('Fgure 8.xlsx','y_obs');
DD_debt_obs=xlsread('Fgure 8.xlsx','debt_obs');

% Split coll vs. earn
DD_y_obs_coll = DD_y_obs(:,1:3);
DD_y_obs_earn = DD_y_obs(:,4:6);
DD_debt_obs_coll = DD_debt_obs(:,1:3);
DD_debt_obs_earn = DD_debt_obs(:,4:6);

% Earnings-constraint, output
figure
colormap([51 51 178; 120 200 255; 255 255 255]/255);
b=bar(DD_y_obs_earn','stacked','BarWidth',0.85,'EdgeColor','black'); 
set(gca,'xticklabel',{'1 quarter','1 year','2 years'},'FontSize',15)
title('Contribution to output growth fluctuations','FontSize',15)
box on
grid on
ylim([0 100])
ylabel('%')
[hleg1, hobj1]=legend('Demand shocks','Supply shock','Financial shocks','Location','Northeast');
textobj = findobj(hobj1, 'type', 'text');
xlabel('Variance decomposition horizon')
set(textobj, 'fontsize', 13);
set(gcf,'Position',[50 50 700 550])
print -depsc Fig8_a

% Earnings-constraint, credit
figure
colormap([51 51 178; 120 200 255; 255 255 255]/255);
b=bar(DD_debt_obs_earn','stacked','BarWidth',0.85,'EdgeColor','black'); 
set(gca,'xticklabel',{'1 quarter','1 year','2 years'},'FontSize',15)
title('Contribution to credit growth fluctuations','FontSize',15)
box on
grid on
ylim([0 100])
ylabel('%')
textobj = findobj(hobj1, 'type', 'text');
xlabel('Variance decomposition horizon')
set(textobj, 'fontsize', 13);
set(gcf,'Position',[50 50 700 550])
print -depsc Fig8_b

% Earnings-constraint, output
figure
colormap([254 140 25; 255 225 160; 255 255 255]/255);
b=bar(DD_y_obs_coll','stacked','BarWidth',0.85,'EdgeColor','black'); 
set(gca,'xticklabel',{'1 quarter','1 year','2 years'},'FontSize',15)
title('Contribution to output growth fluctuations','FontSize',15)
box on
grid on
ylim([0 100])
ylabel('%')
[hleg1, hobj1]=legend('Demand shocks','Supply shock','Financial shocks','Location','Northeast');
textobj = findobj(hobj1, 'type', 'text');
xlabel('Variance decomposition horizon')
set(textobj, 'fontsize', 13);
set(gcf,'Position',[50 50 700 550])
print -depsc Fig8_c

% Earnings-constraint, credit
figure
colormap([254 140 25; 255 225 160; 255 255 255]/255);
b=bar(DD_debt_obs_coll','stacked','BarWidth',0.85,'EdgeColor','black'); 
set(gca,'xticklabel',{'1 quarter','1 year','2 years'},'FontSize',15)
title('Contribution to credit growth fluctuations','FontSize',15)
box on
grid on
ylim([0 100])
ylabel('%')
textobj = findobj(hobj1, 'type', 'text');
xlabel('Variance decomposition horizon')
set(textobj, 'fontsize', 13);
set(gcf,'Position',[50 50 700 550])
print -depsc Fig8_d