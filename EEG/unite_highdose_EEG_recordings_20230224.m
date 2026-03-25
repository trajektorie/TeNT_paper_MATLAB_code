
%concatenate each of these, respectively adn respectfully.

%days_of_tet
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,1)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,1),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,1))

%nothing
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,18)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,18),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,18))

%artifacts
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,19)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,19),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,19))

%SWs
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,20)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,20),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,20))

%seizures
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,21)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,21),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,21))

%int_spikes
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,22)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,22),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,22))

%others
highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,23)=...
    cat(1,highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,23),...
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,23))



highdose.EEGsunified.sorted_activity_params.unnormed = ...
    sortrows(highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens);



gc1 = highdose.EEGsunified.sorted_activity_params.unnormed



%nothing
highdose.EEGsunified.binned.unnormed_nothing_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_nothing_per_min(1:h1,1) = gc1(1:h1,18);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_nothing_per_min(1:h2,2) = gc1(h1+1:h1+h2,18);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_nothing_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,18);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_nothing_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,18);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_nothing_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,18);


xc = size(highdose.EEGsunified.binned.unnormed_nothing_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_nothing_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_nothing_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_nothing_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_nothing_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_nothing_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_nothing_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_nothing_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_nothing_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_nothing_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_nothing_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_nothing_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_nothing_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_nothing_per_min' '.png'], 'png')



%artifacts
highdose.EEGsunified.binned.unnormed_artifacts_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_artifacts_per_min(1:h1,1) = gc1(1:h1,19);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_artifacts_per_min(1:h2,2) = gc1(h1+1:h1+h2,19);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_artifacts_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,19);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_artifacts_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,19);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_artifacts_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,19);


xc = size(highdose.EEGsunified.binned.unnormed_artifacts_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_artifacts_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_artifacts_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_artifacts_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_artifacts_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_artifacts_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_artifacts_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_artifacts_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_artifacts_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_artifacts_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_artifacts_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_artifacts_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_artifacts_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_artifacts_per_min' '.png'], 'png')






%SW
highdose.EEGsunified.binned.unnormed_SW_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_SW_per_min(1:h1,1) = gc1(1:h1,20);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_SW_per_min(1:h2,2) = gc1(h1+1:h1+h2,20);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_SW_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,20);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_SW_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,20);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_SW_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,20);


xc = size(highdose.EEGsunified.binned.unnormed_SW_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_SW_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_SW_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_SW_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_SW_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_SW_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_SW_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_SW_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_SW_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_SW_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_SW_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_SW_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_SW_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_SW_per_min' '.png'], 'png')






%seizures
highdose.EEGsunified.binned.unnormed_seizures_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_seizures_per_min(1:h1,1) = gc1(1:h1,21);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_seizures_per_min(1:h2,2) = gc1(h1+1:h1+h2,21);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_seizures_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,21);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_seizures_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,21);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_seizures_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,21);


xc = size(highdose.EEGsunified.binned.unnormed_seizures_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_seizures_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_seizures_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_seizures_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_seizures_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_seizures_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_seizures_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_seizures_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_seizures_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_seizures_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_seizures_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_seizures_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_seizures_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_seizures_per_min' '.png'], 'png')








%int_spikes
highdose.EEGsunified.binned.unnormed_int_spikes_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(1:h1,1) = gc1(1:h1,22);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(1:h2,2) = gc1(h1+1:h1+h2,22);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,22);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,22);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,22);


xc = size(highdose.EEGsunified.binned.unnormed_int_spikes_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_int_spikes_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_int_spikes_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_int_spikes_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_int_spikes_per_min' '.png'], 'png')






%others
highdose.EEGsunified.binned.unnormed_others_per_min=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
highdose.EEGsunified.binned.unnormed_others_per_min(1:h1,1) = gc1(1:h1,23);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
highdose.EEGsunified.binned.unnormed_others_per_min(1:h2,2) = gc1(h1+1:h1+h2,23);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
highdose.EEGsunified.binned.unnormed_others_per_min(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,23);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
highdose.EEGsunified.binned.unnormed_others_per_min(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,23);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
highdose.EEGsunified.binned.unnormed_others_per_min(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,23);


xc = size(highdose.EEGsunified.binned.unnormed_others_per_min,1);
if (h1+1)<xc
highdose.EEGsunified.binned.unnormed_others_per_min(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.EEGsunified.binned.unnormed_others_per_min(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.EEGsunified.binned.unnormed_others_per_min(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.EEGsunified.binned.unnormed_others_per_min(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.EEGsunified.binned.unnormed_others_per_min(h5+1:xc,5) = NaN;
end

close all
[p1,t1,stats1] = kruskalwallis(highdose.EEGsunified.binned.unnormed_others_per_min);
saveas(2,['boxplot_kruskalwallis_highdose_EEGsunified_binned_unnormed_others_per_min' '.png'], 'png');
[c1,m1,h1,gnames1] = multcompare(stats1);
highdose.EEGsunified.binned.unnormed_others_per_min_kruskalwallis_anova_p = p1;
highdose.EEGsunified.binned.unnormed_others_per_min_kruskalwallis_anova_tab = t1;
highdose.EEGsunified.binned.unnormed_others_per_min_kruskalwallis_multcomp_c = c1;
highdose.EEGsunified.binned.unnormed_others_per_min_kruskalwallis_multcomp_m = m1;
highdose.EEGsunified.binned.unnormed_others_per_min_kruskalwallis_multcomp_stats = stats1;
saveas(h1,['multcomp_kruskalwallis_highdose_EEGsunified_binned_unnormed_others_per_min' '.png'], 'png')






xvals = 1:5;


clear meansku stderrsku
yvals1 = highdose.EEGsunified.binned.unnormed_SW_per_min;
%first calculate means and stderrs separately
a=1
for i = 1:size(yvals1,2)
    sku = yvals1(:,i)
    sku(find(isnan(sku)),:) = [];
    meansku(a,i) = mean(sku);
    stderrsku(a,i) = std(sku) ./ sqrt(size(sku, 1));
    absmeanplusstd(a,i) = abs(meansku(a,i)) + abs(stderrsku(a,i));
    
    x = sku;                      % Create Data
    SEM = stderrsku(a,i);               % Standard Error
    ts = tinv([0.05  0.95],length(x)-1)      % T-Score
    CI = mean(x) + ts*SEM
    
    highdose.EEGsunified.binned.unnormed_SW_per_min_CI5perc(i,:) = CI;
    %     if CI(1,2)<1 || CI(1,1)>1
    %         lowdose.L23.binned.unnormed_mean_evsps_cell_CI5perc_sig(i,1) = 1
    %     end
end
highdose.EEGsunified.binned.unnormed_SW_per_min_meansku = meansku(a,:);
highdose.EEGsunified.binned.unnormed_SW_per_min_stderrsku = stderrsku(a,:);

yvals1i =highdose.EEGsunified.binned.unnormed_seizures_per_min;
a=a+1
for i = 1:size(yvals1i,2)
    sku = yvals1i(:,i)
    sku(find(isnan(sku)),:) = [];
    meansku(a,i) = mean(sku);
    stderrsku(a,i) = std(sku) ./ sqrt(size(sku, 1));
    absmeanplusstd(a,i) = abs(meansku(a,i)) + abs(stderrsku(a,i));
    
    x = sku;                      % Create Data
    SEM = stderrsku(a,i);               % Standard Error
    ts = tinv([0.05  0.95],length(x)-1)      % T-Score
    CI = mean(x) + ts*SEM
    
    highdose.EEGsunified.binned.unnormed_seizures_per_min_CI5perc(i,:) = CI;
    %     if CI(1,2)<1 || CI(1,1)>1
    %         highdose.L23.binned.unnormed_mean_evsps_cell_CI5perc_sig(i,1) = 1
    %     end
end
highdose.EEGsunified.binned.unnormed_seizures_per_min_meansku = meansku(a,:);
highdose.EEGsunified.binned.unnormed_seizures_per_min_stderrsku = stderrsku(a,:);

yvals1ii = highdose.EEGsunified.binned.unnormed_int_spikes_per_min;
a=a+1
for i = 1:size(yvals1ii,2)
    sku = yvals1ii(:,i)
    sku(find(isnan(sku)),:) = [];
    meansku(a,i) = mean(sku);
    stderrsku(a,i) = std(sku) ./ sqrt(size(sku, 1));
    absmeanplusstd(a,i) = abs(meansku(a,i)) + abs(stderrsku(a,i));
    
    x = sku;                      % Create Data
    SEM = stderrsku(a,i);               % Standard Error
    ts = tinv([0.05  0.95],length(x)-1)      % T-Score
    CI = mean(x) + ts*SEM
    
    highdose.EEGsunified.binned.unnormed_int_spikes_per_min_CI5perc(i,:) = CI;
    %     if CI(1,2)<1 || CI(1,1)>1
    %         highdose.L4.binned.unnormed_mean_evsps_cell_CI5perc_sig(i,1) = 1
    %     end
end
maxamps = 1.05*max(absmeanplusstd);
markerstyles = {'o', '^','square'}; % triangular and round markers
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_meansku = meansku(a,:);
highdose.EEGsunified.binned.unnormed_int_spikes_per_min_stderrsku = stderrsku(a,:);


yvals1iii = highdose.EEGsunified.binned.unnormed_others_per_min;
a=a+1
for i = 1:size(yvals1iii,2)
    sku = yvals1iii(:,i)
    sku(find(isnan(sku)),:) = [];
    meansku(a,i) = mean(sku);
    stderrsku(a,i) = std(sku) ./ sqrt(size(sku, 1));
    absmeanplusstd(a,i) = abs(meansku(a,i)) + abs(stderrsku(a,i));
    
    x = sku;                      % Create Data
    SEM = stderrsku(a,i);               % Standard Error
    ts = tinv([0.05  0.95],length(x)-1)      % T-Score
    CI = mean(x) + ts*SEM
    
    highdose.EEGsunified.binned.unnormed_others_per_min_CI5perc(i,:) = CI;
    %     if CI(1,2)<1 || CI(1,1)>1
    %         highdose.L4.binned.unnormed_mean_evsps_cell_CI5perc_sig(i,1) = 1
    %     end
end
maxamps = 1.05*max(absmeanplusstd);
markerstyles = {'o', '^','square','x'}; % triangular and round markers
highdose.EEGsunified.binned.unnormed_others_per_min_meansku = meansku(a,:);
highdose.EEGsunified.binned.unnormed_others_per_min_stderrsku = stderrsku(a,:);





close all
figure(567)
% loop over each different-looking errorbar
for i = 1:size(meansku,1)%:2,
    subplot(1,4,i);
    % in this case, we don't have any variability on the x axis.
    % therefore, the 3rd argument into ploterr is empty, and only 2 handles
    % (1 for the datapoints, 1 for the y errorbars) are returned.
    h = ploterrr(xvals, meansku(i,:), ...
        [], stderrsku(i,:), ...
        '-', 'abshhxy', 0);
    %      h = ploterrr(xvals, mean(yvals(:,:,i)), ...
    %         [], std(yvals(:,:,i)) ./ sqrt(size(yvals, 1)), ...
    %         '-', 'abshhxy', 0);
    set([h(: )],  'color', colors(i+2, : )); % set a nice color for the lines
    % how does the marker look?
    set(h(1), 'markersize', 4, 'marker', markerstyles{i}, 'markerfacecolor', 'w',...
        'markeredgecolor',colors(i+2, : )); % make the marker open
    % save handle to each line to use in legend
    handles(i) = h(1);
    %     axis tight; ylims = get(gca, 'ylim');
    %     allylims(i,:) = ylims
    % set reasonable y limits
    axis tight; ylims = max(maxamps); %ylims = get(gca, 'ylim');
    ylim([-ylims*0.05 ylims]); % symmetrical around 0
    % make the rest look good
    xlim([0.5 max(xvals) + 0.5]); % some space at the sides
    xlabel('Bins'); set(gca, 'xtick', xvals); ylabel('Value');
    hold on;
end
saveas(567,['barplots_binned_unnormed_SW_seizures_intspikes_others' '.png'], 'png')







