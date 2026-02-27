% Load data
close all; clear;

for ii=1:4

switch ii
    case 1
        panel='panel_a';
    case 2
        panel='panel_b';
    case 3
        panel='panel_c';
    case 4
        panel='panel_d';
end
    
    
YY_icr=xlsread('../Figure 1.xlsx',panel,'D2:F97');
load('quartnum1994_2017')


figure
set(gcf,'Position',[50 50 850 350])
switch ii
    case 1
        ylim([0 10])
    case 2
        ylim([0 5])
    case 3
       ylim([0 1])
    case 4
     ylim([0 3])
end

hold on
plot(quartnum,YY_icr(:,1),'Color',[120 200 255]/255,'LineWidth',4,'LineStyle',':')
plot(quartnum,YY_icr(:,2),'Color',[51 51 178]/255,'LineWidth',4)
plot(quartnum,YY_icr(:,3),'Color',[120 200 255]/255,'LineWidth',4,'LineStyle',':')
plot(quartnum,zeros(96,1),'k')
hBands=recessionplot;
set(hBands,'FaceColor','k','FaceAlpha',0.2)
ax = gca;
ax.XTick = quartnum(1:16:end);
datetick('x','yyyy','keepticks')
xlim([quartnum(1) quartnum(end)])

if ii==1
legend('25th/75th percentile ','Median','Location','Northwest')
legend boxoff
end
set(gca,'FontSize',18)
box on; grid on;

switch ii
    case 1
        print -depsc fig1_a
    case 2
        print -depsc fig1_b
    case 3
        print -depsc fig1_c
    case 4
        print -depsc fig1_d
end

end
