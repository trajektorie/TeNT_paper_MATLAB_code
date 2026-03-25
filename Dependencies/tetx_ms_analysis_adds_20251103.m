EEG_20251101.Others.mean_BL = mean(Others(1:44,1))
EEG_20251101.Others.mean_post = mean(Others(:,2))
EEG_20251101.Others.sem_BL = std(Others(1:44,1))/sqrt(44)
EEG_20251101.Others.sem_post = std(Others(:,2))/sqrt(92)


[p,tbl,stats] = kruskalwallis(ms_dur_l23)
[c,m,h,gnames] = multcompare(stats)

ms_res.ms_dur_l23.c = c;
ms_res.ms_dur_l23.ms_dur_l23 = ms_dur_l23;

[p,tbl,stats] = kruskalwallis(ms_amp_l23)
[c,m,h,gnames] = multcompare(stats)

ms_res.ms_amp_l23.c = c;
ms_res.ms_amp_l23.ms_amp_l23 = ms_amp_l23;


[p,tbl,stats] = kruskalwallis(ms_dur_l4)
[c,m,h,gnames] = multcompare(stats)

ms_res.ms_dur_l4.c = c;
ms_res.ms_dur_l4.ms_dur_l4 = ms_dur_l4;

[p,tbl,stats] = kruskalwallis(ms_amp_l4)
[c,m,h,gnames] = multcompare(stats)

ms_res.ms_amp_l4.c = c;
ms_res.ms_amp_l4.ms_amp_l4 = ms_amp_l4;

mean_ms_dur_L23 = nanmean(ms_dur_l23)
std_ms_dur_L23 = nanstd(ms_dur_l23)

mean_ms_dur_L4 = nanmean(ms_dur_l4)
std_ms_dur_L4 = nanstd(ms_dur_l4)


mean_ms_amp_L23 = nanmean(ms_amp_l23)
std_ms_amp_L23 = nanstd(ms_amp_l23)

mean_ms_amp_L4 = nanmean(ms_amp_l4)
std_ms_amp_L4 = nanstd(ms_amp_l4)

