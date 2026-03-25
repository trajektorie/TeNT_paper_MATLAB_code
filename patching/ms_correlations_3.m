
msc = msc_2_1percell;

load ccmap_15bins

[p,h,stats] = ranksum(msc.all_pre_start_Vm_neg2to1point5sec_mean,...
    msc.all_post_start_Vm_pos1to1point5sec_mean);

recs = size(msc.fr100_start_segs,1)

 fr100_start_mean = mean(msc.fr100_start_segs,1);
 fr100_start_std = std(msc.fr100_start_segs,0,1);
 fr100_start_sem = std(msc.fr100_start_segs,0,1)/sqrt(recs);
 
 fr100_end_mean = mean(msc.fr100_end_segs,1);
 fr100_end_std = std(msc.fr100_end_segs,0,1);
 fr100_end_sem = std(msc.fr100_end_segs,0,1)/sqrt(recs);
 
 vnap_start_mean = mean(msc.vnap_start_segs,1);
 vnap_start_std = std(msc.vnap_start_segs,0,1);
 vnap_start_sem = std(msc.vnap_start_segs,0,1)/sqrt(recs);

 vnap_end_mean = mean(msc.vnap_end_segs,1);
 vnap_end_std = std(msc.vnap_end_segs,0,1);
 vnap_end_sem = std(msc.vnap_end_segs,0,1)/sqrt(recs);

 pop_ca_start_mean = mean(msc.pop_ca_start_mean,1);
 pop_ca_start_std = std(msc.pop_ca_start_mean,0,1);
 pop_ca_start_sem = std(msc.pop_ca_start_mean,0,1)/sqrt(recs);

 pop_ca_end_mean = mean(msc.pop_ca_end_mean,1);
 pop_ca_end_std = std(msc.pop_ca_end_mean,0,1);
 pop_ca_end_sem = std(msc.pop_ca_end_mean,0,1)/sqrt(recs);

 
lef = length(fr100_start_mean)


j=4
close all
figure(567+j)
H = shadedErrorBar([1:lef],fr100_start_mean',...
    cat(2,fr100_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
saveas(567+j,['patchD30to45_fr100start_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_fr100start_mean_shadederrorbar' '.tif'], 'tif')

j=5
figure(567+j)
H = shadedErrorBar([1:lef],fr100_end_mean',...
    cat(2,fr100_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
saveas(567+j,['patchD30to45_fr100end_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_fr100end_mean_shadederrorbar' '.tif'], 'tif')

j=6
close all
figure(567+j)
H = shadedErrorBar([1:lef],vnap_start_mean',...
    cat(2,vnap_start_sem',vnap_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
saveas(567+j,['patchD30to45_vnap_start_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_vnap_start_mean_shadederrorbar' '.tif'], 'tif')

j=7
figure(567+j)
H = shadedErrorBar([1:lef],vnap_end_mean',...
    cat(2,vnap_end_sem',vnap_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
saveas(567+j,['patchD30to45_vnap_end_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_vnap_end_mean_shadederrorbar' '.tif'], 'tif')

j=8
close all
figure(567+j)
H = shadedErrorBar([1:lef],pop_ca_start_mean',...
    cat(2,pop_ca_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
saveas(567+j,['patchD30to45_pop_ca_start_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_pop_ca_start_mean_shadederrorbar' '.tif'], 'tif')

j=9
figure(567+j)
H = shadedErrorBar([1:lef],pop_ca_end_mean',...
    cat(2,pop_ca_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
saveas(567+j,['patchD30to45_pop_ca_end_mean_shadederrorbar' '.svg'], 'svg')
saveas(567+j,['patchD30to45_pop_ca_end_mean_shadederrorbar' '.tif'], 'tif')

%%%%%%%%%%%%%%%%%%%

j=5
close all
figure(567+j+345)
H = shadedErrorBar([1:lef],fr100_start_mean',...
    cat(2,fr100_start_sem',fr100_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,fr100_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
ax.XLim = [200,650]
saveas(567+j+345,['patchD30to45_fr100start_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+345,['patchD30to45_fr100start_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')

j=5
figure(567+j+543)
H = shadedErrorBar([1:lef],fr100_end_mean',...
    cat(2,fr100_end_sem',fr100_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,fr100_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
ax.XLim = [200,650]
saveas(567+j+543,['patchD30to45_fr100end_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+543,['patchD30to45_fr100end_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')

j=7
close all
figure(567+j+567)
H = shadedErrorBar([1:lef],vnap_start_mean',...
    cat(2,vnap_start_sem',vnap_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
ax.XLim = [200,650]
saveas(567+j+567,['patchD30to45_vnap_start_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+567,['patchD30to45_vnap_start_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')

j=7
figure(567+j+765)
H = shadedErrorBar([1:lef],vnap_end_mean',...
    cat(2,vnap_end_sem',vnap_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
ax.XLim = [200,650]
saveas(567+j+765,['patchD30to45_vnap_end_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+765,['patchD30to45_vnap_end_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')

j=9
close all
figure(567+j+987)
H = shadedErrorBar([1:lef],pop_ca_start_mean',...
    cat(2,pop_ca_start_sem',pop_ca_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,pop_ca_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
ax.XLim = [200,650]
saveas(567+j+987,['patchD30to45_pop_ca_start_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+987,['patchD30to45_pop_ca_start_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')

j=9
figure(567+j+234)
H = shadedErrorBar([1:lef],pop_ca_end_mean',...
    cat(2,pop_ca_end_sem',pop_ca_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,pop_ca_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
ax.XLim = [200,650]
saveas(567+j+234,['patchD30to45_pop_ca_end_mean_shadederrorbar_2secbefandaft' '.svg'], 'svg')
saveas(567+j+234,['patchD30to45_pop_ca_end_mean_shadederrorbar_2secbefandaft' '.tif'], 'tif')





%%%%%%%%%%%%%%%%%%%

j=5
close all
figure(567+j+345)
H = shadedErrorBar([1:lef],fr100_start_mean',...
    cat(2,fr100_start_sem',fr100_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,fr100_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
ax.XLim = [100,900]
saveas(567+j+345,['patchD30to45_fr100start_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+345,['patchD30to45_fr100start_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')

j=5
figure(567+j+543)
H = shadedErrorBar([1:lef],fr100_end_mean',...
    cat(2,fr100_end_sem',fr100_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,fr100_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,50]
ax.XLim = [100,900]
saveas(567+j+543,['patchD30to45_fr100end_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+543,['patchD30to45_fr100end_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')

j=7
close all
figure(567+j+567)
H = shadedErrorBar([1:lef],vnap_start_mean',...
    cat(2,vnap_start_sem',vnap_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
ax.XLim = [100,900]
saveas(567+j+567,['patchD30to45_vnap_start_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+567,['patchD30to45_vnap_start_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')

j=7
figure(567+j+765)
H = shadedErrorBar([1:lef],vnap_end_mean',...
    cat(2,vnap_end_sem',vnap_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [-0.7,0.1]
ax.XLim = [100,900]
saveas(567+j+765,['patchD30to45_vnap_end_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+765,['patchD30to45_vnap_end_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')

j=9
close all
figure(567+j+987)
H = shadedErrorBar([1:lef],pop_ca_start_mean',...
    cat(2,pop_ca_start_sem',pop_ca_start_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,pop_ca_start_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
ax.XLim = [100,900]
saveas(567+j+987,['patchD30to45_pop_ca_start_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+987,['patchD30to45_pop_ca_start_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')

j=9
figure(567+j+234)
H = shadedErrorBar([1:lef],pop_ca_end_mean',...
    cat(2,pop_ca_end_sem',pop_ca_end_sem'),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
    %cat(2,pop_ca_end_sem',zeros(lef,1)),{'markerfacecolor','r'},1) %{'-or','markerfacecolor','r'},1)
H.mainLine.Color = ccmap_15bins(j+1,:)
H.mainLine.LineWidth = 2
H.patch.FaceColor = ccmap_15bins(j+1,:)
H.patch.FaceAlpha = 0.15
H.edge(1,1).Color = ccmap_15bins(j+1,:)
H.edge(1,2).Color = ccmap_15bins(j+1,:)
ax=gca;
ax.YLim = [0,0.3]
ax.XLim = [100,900]
saveas(567+j+234,['patchD30to45_pop_ca_end_mean_shadederrorbar_4secbefandaft' '.svg'], 'svg')
saveas(567+j+234,['patchD30to45_pop_ca_end_mean_shadederrorbar_4secbefandaft' '.tif'], 'tif')











%vnap
[p,h,stats] = ranksum(msc.all_pre_start_Vm_neg3to2sec_mean,...
    msc.all_post_start_Vm_pos2to3sec_mean)
msc.stats.vnap.pre_start_median = median(msc.all_pre_start_Vm_neg3to2sec_mean);
msc.stats.vnap.pre_start_mean = mean(msc.all_pre_start_Vm_neg3to2sec_mean);
msc.stats.vnap.post_start_median = median(msc.all_post_start_Vm_pos2to3sec_mean);
msc.stats.vnap.post_start_mean = mean(msc.all_post_start_Vm_pos2to3sec_mean);

msc.all_pre_vs_post_start_Vm_p = p;
msc.all_pre_vs_post_start_Vm_stats = stats;
kl = cat(2,msc.all_pre_start_Vm_neg3to2sec_mean,...
    msc.all_post_start_Vm_pos2to3sec_mean);
close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_Vm_start_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_Vm_start_boxplot' '.pdf'], 'pdf')


[p,h,stats] = ranksum(msc.all_pre_end_Vm_neg3to2sec_mean,...
    msc.all_post_end_Vm_pos2to3sec_mean)
msc.stats.vnap.pre_end_median = median(msc.all_pre_end_Vm_neg3to2sec_mean);
msc.stats.vnap.pre_end_mean = mean(msc.all_pre_end_Vm_neg3to2sec_mean);
msc.stats.vnap.post_end_median = median(msc.all_post_end_Vm_pos2to3sec_mean);
msc.stats.vnap.post_end_mean = mean(msc.all_post_end_Vm_pos2to3sec_mean);

msc.all_pre_vs_post_end_Vm_p = p;
msc.all_pre_vs_post_end_Vm_stats = stats;
kl = cat(2,msc.all_pre_end_Vm_neg3to2sec_mean,...
    msc.all_post_end_Vm_pos2to3sec_mean);
close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_Vm_end_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_Vm_end_boxplot' '.pdf'], 'pdf')


%same for pop_ca

[p,h,stats] = ranksum(msc.all_pre_start_oopsi100_neg3to2sec_mean,...
    msc.all_post_start_oopsi100_pos2to3sec_mean)
msc.stats.popca.pre_start_median = median(msc.all_pre_start_oopsi100_neg3to2sec_mean);
msc.stats.popca.pre_start_mean = mean(msc.all_pre_start_oopsi100_neg3to2sec_mean);
msc.stats.popca.post_start_median = median(msc.all_post_start_oopsi100_pos2to3sec_mean);
msc.stats.popca.post_start_mean = mean(msc.all_post_start_oopsi100_pos2to3sec_mean);

msc.all_pre_vs_post_start_popca_p = p;
msc.all_pre_vs_post_start_popca_stats = stats;
kl = cat(2,msc.all_pre_start_oopsi100_neg3to2sec_mean,...
    msc.all_post_start_oopsi100_pos2to3sec_mean);

close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_popca_start_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_popca_start_boxplot' '.pdf'], 'pdf')


[p,h,stats] = ranksum(msc.all_pre_end_oopsi100_neg3to2sec_mean,...
    msc.all_post_end_oopsi100_pos2to3sec_mean)
msc.stats.popca.pre_end_median = median(msc.all_pre_end_oopsi100_neg3to2sec_mean);
msc.stats.popca.pre_end_mean = mean(msc.all_pre_end_oopsi100_neg3to2sec_mean);
msc.stats.popca.post_end_median = median(msc.all_post_end_oopsi100_pos2to3sec_mean);
msc.stats.popca.post_end_mean = mean(msc.all_post_end_oopsi100_pos2to3sec_mean);

msc.all_pre_vs_post_end_popca_p = p;
msc.all_pre_vs_post_end_popca_stats = stats;
kl = cat(2,msc.all_pre_end_oopsi100_neg3to2sec_mean,...
    msc.all_post_end_oopsi100_pos2to3sec_mean);

close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_popca_end_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_popca_end_boxplot' '.pdf'], 'pdf')



%same for fr_100

[p,h,stats] = ranksum(msc.all_pre_start_fr100_neg3to2sec_mean,...
    msc.all_post_start_fr100_pos2to3sec_mean)
msc.stats.fr100.pre_start_median = median(msc.all_pre_start_fr100_neg3to2sec_mean);
msc.stats.fr100.pre_start_mean = mean(msc.all_pre_start_fr100_neg3to2sec_mean);
msc.stats.fr100.post_start_median = median(msc.all_post_start_fr100_pos2to3sec_mean);
msc.stats.fr100.post_start_mean = mean(msc.all_post_start_fr100_pos2to3sec_mean);

msc.all_pre_vs_post_start_fr100_p = p;
msc.all_pre_vs_post_start_fr100_stats = stats;
kl = cat(2,msc.all_pre_start_fr100_neg3to2sec_mean,...
    msc.all_post_start_fr100_pos2to3sec_mean);

close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_fr_100_start_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_fr_100_start_boxplot' '.pdf'], 'pdf')


[p,h,stats] = ranksum(msc.all_pre_end_fr100_neg3to2sec_mean,...
    msc.all_post_end_fr100_pos2to3sec_mean)
msc.stats.fr100.pre_end_median = median(msc.all_pre_end_fr100_neg3to2sec_mean);
msc.stats.fr100.pre_end_mean = mean(msc.all_pre_end_fr100_neg3to2sec_mean);
msc.stats.fr100.post_end_median = median(msc.all_post_end_fr100_pos2to3sec_mean);
msc.stats.fr100.post_end_mean = mean(msc.all_post_end_fr100_pos2to3sec_mean);

msc.all_pre_vs_post_end_fr100_p = p;
msc.all_pre_vs_post_end_fr100_stats = stats;
kl = cat(2,msc.all_pre_end_fr100_neg3to2sec_mean,...
    msc.all_post_end_fr100_pos2to3sec_mean);

close all
[p1,t1,stats1] = kruskalwallis(kl);
saveas(2,['patchD30to45_fr_100_end_boxplot' '.tif'], 'tif')
saveas(2,['patchD30to45_fr_100_end_boxplot' '.pdf'], 'pdf')





