% Load data [see xls file for some comments on construction]
close all; clear;
YY=xlsread('../Figure 4.xlsx','Sheet1','B2:Y8');
years=linspace(1994,2017,24);

%% FIGURE: Debt-to-earnings covenante over time (2 panels)
figure

set(gcf,'Position',[50 50 850 500])


hold on
plot(years,YY(1,:),'Color',[120 200 255]/255,'LineWidth',2.5)
plot(years,YY(2,:),'Color',[120 200 255]/255,'LineWidth',2.5,'LineStyle',':')
plot(years,YY(3,:),'Color',[120 200 255]/255,'LineWidth',2.5,'LineStyle','--')
plot(years,YY(4,:),'Color',[120 200 255]/255,'LineWidth',2.5,'LineStyle','-.')
plot(years,YY(5,:),'Color',[51 51 178]/255,'LineWidth',2.5,'LineStyle',':')
plot(years,YY(6,:),'Color',[51 51 178]/255,'LineWidth',2.5,'LineStyle','--')
plot(years,YY(7,:),'Color',[51 51 178]/255,'LineWidth',2.5)
plot(years,ones(1,24),'k','LineWidth',1.5)
hBands=recessionplot;
set(hBands,'FaceColor','k','FaceAlpha',0.2)
ax = gca;
ax.XTick = years(1:4:end);
%datetick('x','yyyy','keepticks')
xlim([years(1) years(end)])
axis tight
legend('Construction','Retail trade','Air transportation','Broadcasting and telecommunications',...
    'Legal services','Food services and drinking places','Manufacturing of motor vehicles','Location','Southwest')
legend boxoff
set(gca,'FontSize',12)
box on; grid on;

print -depsc fig4
