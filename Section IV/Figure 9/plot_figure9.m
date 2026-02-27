% Load data [see xls file for some comments on construction]
close all; clear;
YY_icr=xlsread('Figure 9.xlsx','Level multiplier and covdist','D2:E58');
load('quartnum1995q1_2009q1')

%% FIGURE: Debt-to-earnings covenante over time (2 panels)
figure

set(gcf,'Position',[50 50 850 450])

hold on
plot(quartnum,YY_icr(:,1),'Color',[51 51 178]/255,'LineWidth',3)
ylim([0.975 1.025])
ylabel('Lagrange multiplier')
yyaxis right
plot(quartnum,YY_icr(:,2),'Color',[120 200 255]/255,'LineWidth',3,'LineStyle',':')
ylim([-0.25 2.25])
ylabel('Distance measure')
hBands=recessionplot;
%plot(quartnum,zeros(57,1),'k')

set(hBands,'FaceColor','k','FaceAlpha',0.2)
ax = gca;
ax.XTick = quartnum(1:8:end);
datetick('x','yyyy','keepticks')
xlim([quartnum(1) quartnum(end)])
ax.YAxis(1).Color = 'k';
ax.YAxis(2).Color = 'k';
legend('Lagrange multplier on earnings-based constraint (smoothed estimate in DSGE)','Measure of distance to earnings covenant (weighted mean in Compustat-Dealscan)','Location','Southeast')
legend boxoff
set(gca,'FontSize',12)
box on; grid on;

print -depsc fig9