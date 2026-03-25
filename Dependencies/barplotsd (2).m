close all
figure(45)
set(gcf,'color','white')

%x =   Cr86.all_FOVs_pooled.apm_below_and_above_10tothe5(:,1)
x = PV_normed_density_binned(:,1)
x(find(isnan(x)),:) = [];
%xx = GPC6.all_FOVs_pooled.apm_below_and_above_10tothe5(:,1)
xx = SST_normed_density_binned(:,1)
xx(find(isnan(xx)),:) = [];
%y =   Cr86.all_FOVs_pooled.apm_below_and_above_10tothe5(:,2)
y = PV_normed_density_binned(:,2)
y(find(isnan(y)),:) = [];
%yy =   GPC6.all_FOVs_pooled.apm_below_and_above_10tothe5(:,2)
yy = SST_normed_density_binned(:,2)
yy(find(isnan(yy)),:) = [];
z = PV_normed_density_binned(:,3)
z(find(isnan(z)),:) = [];
%xx = GPC6.all_FOVs_pooled.apm_below_and_above_10tothe5(:,1)
zz = SST_normed_density_binned(:,3)
zz(find(isnan(zz)),:) = [];
%y =   Cr86.all_FOVs_pooled.apm_below_and_above_10tothe5(:,2)
a = PV_normed_density_binned(:,4)
a(find(isnan(a)),:) = [];
%yy =   GPC6.all_FOVs_pooled.apm_below_and_above_10tothe5(:,2)
aa = SST_normed_density_binned(:,4)
aa(find(isnan(aa)),:) = [];

h=bar([mean(x) mean(y) mean(z) mean(a); mean(xx) mean(yy) mean(zz) mean(aa)]);
hold on
h(1).FaceColor='w';
h(1).LineWidth = 2;
h(1).EdgeColor = 'r';
pos = [std(x)/sqrt(length(x)) std(xx)/sqrt(length(xx))];
neg = [0 0]
errorbar(h(1).XEndPoints,[mean(x) mean(xx)],pos,'LineStyle','none','Color','r','LineWidth',2)
hold on
h(2).FaceColor='w';
h(2).LineWidth = 2;
h(2).EdgeColor = 'b';
pos = [std(y)/sqrt(length(y)) std(yy)/sqrt(length(yy))];
neg = [0 0]
errorbar(h(2).XEndPoints,[mean(y) mean(yy)],pos,'LineStyle','none','Color','b','LineWidth',2)
hold on

pos = [std(z)/sqrt(length(z)) std(zz)/sqrt(length(zz))];
neg = [0 0]
errorbar(h(3).XEndPoints,[mean(z) mean(zz)],pos,'LineStyle','none','Color','g','LineWidth',2)
hold on
h(3).FaceColor='w';
h(3).LineWidth = 2;
h(3).EdgeColor = 'g';
pos = [std(a)/sqrt(length(a)) std(aa)/sqrt(length(aa))];
neg = [0 0]
errorbar(h(4).XEndPoints,[mean(a) mean(aa)],pos,'LineStyle','none','Color','m','LineWidth',2)
h(4).FaceColor='w';
h(4).LineWidth = 2;
h(4).EdgeColor = 'm';
hold on
scatter(h(1).XEndPoints(1,1)*ones(length(x),1),x,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(1).XEndPoints(1,2)*ones(length(xx),1),xx,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(2).XEndPoints(1,1)*ones(length(y),1),y,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(2).XEndPoints(1,2)*ones(length(yy),1),yy,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(3).XEndPoints(1,1)*ones(length(z),1),z,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(3).XEndPoints(1,2)*ones(length(zz),1),zz,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(4).XEndPoints(1,1)*ones(length(a),1),a,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on
scatter(h(4).XEndPoints(1,2)*ones(length(aa),1),aa,50,[0.4 0.4 0.4],'jitter','on','jitterAmount',0.05)
hold on

%set(gca, 'YScale', 'log')
%set(gca, 'YLim', [0.1 40])
set(gca,'FontSize',24)
set(gca,'FontName','Arial')

% simple version
%scatter(repmat(h(1).XEndPoints(1), length(x), 1),x,60,'MarkerFaceColor','w','MarkerEdgeColor','k','LineWidth',1)
%scatter(repmat(h(1).XEndPoints(2), length(y), 1),y,60,'MarkerFaceColor','w','MarkerEdgeColor','k','LineWidth',1)
%
saveas(45,['Binned_normed_PV_SST_density' '.pdf'], 'pdf')
saveas(45,['Binned_normed_PV_SST_density' '.emf'], 'emf')
saveas(45,['Binned_normed_PV_SST_density' '.svg'], 'svg')
saveas(45,['Binned_normed_PV_SST_density' '.tif'], 'tif')

