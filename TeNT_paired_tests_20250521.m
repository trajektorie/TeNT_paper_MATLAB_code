load fisheriris

%L4
animal = 1
%mean_synchr

param = 2
L4_mean_synchr_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_synchr_binned_avg(1,1) = L4_mean_synchr_all(1,1)
L4_mean_synchr_binned_avg(1,2) = L4_mean_synchr_all(2,1)
L4_mean_synchr_binned_avg(1,3) = NaN
L4_mean_synchr_binned_avg(1,4) = L4_mean_synchr_all(3,1)
L4_mean_synchr_binned_avg(1,5) = mean(L4_mean_synchr_all(4:6,1))
L4_mean_synchr_binned_avg(1,6) = NaN

L4_mean_synchr_binned_avg(2,1) = NaN
L4_mean_synchr_binned_avg(2,2) = L4_mean_synchr_all(7,1)
L4_mean_synchr_binned_avg(2,3) = mean(L4_mean_synchr_all(8:9,1))
L4_mean_synchr_binned_avg(2,4) = L4_mean_synchr_all(10,1)
L4_mean_synchr_binned_avg(2,5) = L4_mean_synchr_all(11,1)
L4_mean_synchr_binned_avg(2,6) = NaN

L4_mean_synchr_binned_avg(3,1) = mean(L4_mean_synchr_all(13:14,1))
L4_mean_synchr_binned_avg(3,2) = L4_mean_synchr_all(15,1)
L4_mean_synchr_binned_avg(3,3) = mean(L4_mean_synchr_all(16,1))
L4_mean_synchr_binned_avg(3,4) = mean(L4_mean_synchr_all(17:18,1))
L4_mean_synchr_binned_avg(3,5) = NaN
L4_mean_synchr_binned_avg(3,6) = L4_mean_synchr_all(12,1)

L4_mean_synchr_binned_avg(4,1) = mean(L4_mean_synchr_all(20:22,1))
L4_mean_synchr_binned_avg(4,2) = L4_mean_synchr_all(23,1)
L4_mean_synchr_binned_avg(4,3) = mean(L4_mean_synchr_all(24:25,1))
L4_mean_synchr_binned_avg(4,4) = L4_mean_synchr_all(26,1)
L4_mean_synchr_binned_avg(4,5) = mean(L4_mean_synchr_all(27:28,1))
L4_mean_synchr_binned_avg(4,6) = NaN

L4_mean_synchr_binned_avg(5,1) = L4_mean_synchr_all(30,1)
L4_mean_synchr_binned_avg(5,2) = L4_mean_synchr_all(31,1)
L4_mean_synchr_binned_avg(5,3) = L4_mean_synchr_all(32,1)
L4_mean_synchr_binned_avg(5,4) = L4_mean_synchr_all(33,1)
L4_mean_synchr_binned_avg(5,5) = mean(L4_mean_synchr_all(34:36,1))
L4_mean_synchr_binned_avg(5,6) = NaN

L4_mean_synchr_binned_avg(6,1) = L4_mean_synchr_all(37,1)
L4_mean_synchr_binned_avg(6,2) = L4_mean_synchr_all(38,1)
L4_mean_synchr_binned_avg(6,3) = L4_mean_synchr_all(39,1)
L4_mean_synchr_binned_avg(6,4) = L4_mean_synchr_all(40,1)
L4_mean_synchr_binned_avg(6,5) = mean(L4_mean_synchr_all(41:42,1))
L4_mean_synchr_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_synchr_binned_avg(:,6)
% data2 = L4_mean_synchr_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_synchr_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_synchr_binned_avg(:,1)
data2 = L4_mean_synchr_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_synchr_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_synchr_binned_avg(:,1)
data2 = L4_mean_synchr_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_synchr_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_synchr_binned_avg(:,1)
data2 = L4_mean_synchr_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_synchr_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_synchr_binned_avg(:,1)
data2 = L4_mean_synchr_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_synchr_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 3


L4_mean_DF_cells_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_DF_cells_binned_avg(1,1) = L4_mean_DF_cells_all(1,1)
L4_mean_DF_cells_binned_avg(1,2) = L4_mean_DF_cells_all(2,1)
L4_mean_DF_cells_binned_avg(1,3) = NaN
L4_mean_DF_cells_binned_avg(1,4) = L4_mean_DF_cells_all(3,1)
L4_mean_DF_cells_binned_avg(1,5) = mean(L4_mean_DF_cells_all(4:6,1))
L4_mean_DF_cells_binned_avg(1,6) = NaN

L4_mean_DF_cells_binned_avg(2,1) = NaN
L4_mean_DF_cells_binned_avg(2,2) = L4_mean_DF_cells_all(7,1)
L4_mean_DF_cells_binned_avg(2,3) = mean(L4_mean_DF_cells_all(8:9,1))
L4_mean_DF_cells_binned_avg(2,4) = L4_mean_DF_cells_all(10,1)
L4_mean_DF_cells_binned_avg(2,5) = L4_mean_DF_cells_all(11,1)
L4_mean_DF_cells_binned_avg(2,6) = NaN

L4_mean_DF_cells_binned_avg(3,1) = mean(L4_mean_DF_cells_all(13:14,1))
L4_mean_DF_cells_binned_avg(3,2) = L4_mean_DF_cells_all(15,1)
L4_mean_DF_cells_binned_avg(3,3) = mean(L4_mean_DF_cells_all(16,1))
L4_mean_DF_cells_binned_avg(3,4) = mean(L4_mean_DF_cells_all(17:18,1))
L4_mean_DF_cells_binned_avg(3,5) = NaN
L4_mean_DF_cells_binned_avg(3,6) = L4_mean_DF_cells_all(12,1)

L4_mean_DF_cells_binned_avg(4,1) = mean(L4_mean_DF_cells_all(20:22,1))
L4_mean_DF_cells_binned_avg(4,2) = L4_mean_DF_cells_all(23,1)
L4_mean_DF_cells_binned_avg(4,3) = mean(L4_mean_DF_cells_all(24:25,1))
L4_mean_DF_cells_binned_avg(4,4) = L4_mean_DF_cells_all(26,1)
L4_mean_DF_cells_binned_avg(4,5) = mean(L4_mean_DF_cells_all(27:28,1))
L4_mean_DF_cells_binned_avg(4,6) = NaN

L4_mean_DF_cells_binned_avg(5,1) = L4_mean_DF_cells_all(30,1)
L4_mean_DF_cells_binned_avg(5,2) = L4_mean_DF_cells_all(31,1)
L4_mean_DF_cells_binned_avg(5,3) = L4_mean_DF_cells_all(32,1)
L4_mean_DF_cells_binned_avg(5,4) = L4_mean_DF_cells_all(33,1)
L4_mean_DF_cells_binned_avg(5,5) = mean(L4_mean_DF_cells_all(34:36,1))
L4_mean_DF_cells_binned_avg(5,6) = NaN

L4_mean_DF_cells_binned_avg(6,1) = L4_mean_DF_cells_all(37,1)
L4_mean_DF_cells_binned_avg(6,2) = L4_mean_DF_cells_all(38,1)
L4_mean_DF_cells_binned_avg(6,3) = L4_mean_DF_cells_all(39,1)
L4_mean_DF_cells_binned_avg(6,4) = L4_mean_DF_cells_all(40,1)
L4_mean_DF_cells_binned_avg(6,5) = mean(L4_mean_DF_cells_all(41:42,1))
L4_mean_DF_cells_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_DF_cells_binned_avg(:,6)
% data2 = L4_mean_DF_cells_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_DF_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_DF_cells_binned_avg(:,1)
data2 = L4_mean_DF_cells_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_DF_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_DF_cells_binned_avg(:,1)
data2 = L4_mean_DF_cells_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_DF_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_DF_cells_binned_avg(:,1)
data2 = L4_mean_DF_cells_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_DF_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_DF_cells_binned_avg(:,1)
data2 = L4_mean_DF_cells_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_DF_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 4



L4_mean_evsps_cells_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_evsps_cells_binned_avg(1,1) = L4_mean_evsps_cells_all(1,1)
L4_mean_evsps_cells_binned_avg(1,2) = L4_mean_evsps_cells_all(2,1)
L4_mean_evsps_cells_binned_avg(1,3) = NaN
L4_mean_evsps_cells_binned_avg(1,4) = L4_mean_evsps_cells_all(3,1)
L4_mean_evsps_cells_binned_avg(1,5) = mean(L4_mean_evsps_cells_all(4:6,1))
L4_mean_evsps_cells_binned_avg(1,6) = NaN

L4_mean_evsps_cells_binned_avg(2,1) = NaN
L4_mean_evsps_cells_binned_avg(2,2) = L4_mean_evsps_cells_all(7,1)
L4_mean_evsps_cells_binned_avg(2,3) = mean(L4_mean_evsps_cells_all(8:9,1))
L4_mean_evsps_cells_binned_avg(2,4) = L4_mean_evsps_cells_all(10,1)
L4_mean_evsps_cells_binned_avg(2,5) = L4_mean_evsps_cells_all(11,1)
L4_mean_evsps_cells_binned_avg(2,6) = NaN

L4_mean_evsps_cells_binned_avg(3,1) = mean(L4_mean_evsps_cells_all(13:14,1))
L4_mean_evsps_cells_binned_avg(3,2) = L4_mean_evsps_cells_all(15,1)
L4_mean_evsps_cells_binned_avg(3,3) = mean(L4_mean_evsps_cells_all(16,1))
L4_mean_evsps_cells_binned_avg(3,4) = mean(L4_mean_evsps_cells_all(17:18,1))
L4_mean_evsps_cells_binned_avg(3,5) = NaN
L4_mean_evsps_cells_binned_avg(3,6) = L4_mean_evsps_cells_all(12,1)

L4_mean_evsps_cells_binned_avg(4,1) = mean(L4_mean_evsps_cells_all(20:22,1))
L4_mean_evsps_cells_binned_avg(4,2) = L4_mean_evsps_cells_all(23,1)
L4_mean_evsps_cells_binned_avg(4,3) = mean(L4_mean_evsps_cells_all(24:25,1))
L4_mean_evsps_cells_binned_avg(4,4) = L4_mean_evsps_cells_all(26,1)
L4_mean_evsps_cells_binned_avg(4,5) = mean(L4_mean_evsps_cells_all(27:28,1))
L4_mean_evsps_cells_binned_avg(4,6) = NaN

L4_mean_evsps_cells_binned_avg(5,1) = L4_mean_evsps_cells_all(30,1)
L4_mean_evsps_cells_binned_avg(5,2) = L4_mean_evsps_cells_all(31,1)
L4_mean_evsps_cells_binned_avg(5,3) = L4_mean_evsps_cells_all(32,1)
L4_mean_evsps_cells_binned_avg(5,4) = L4_mean_evsps_cells_all(33,1)
L4_mean_evsps_cells_binned_avg(5,5) = mean(L4_mean_evsps_cells_all(34:36,1))
L4_mean_evsps_cells_binned_avg(5,6) = NaN

L4_mean_evsps_cells_binned_avg(6,1) = L4_mean_evsps_cells_all(37,1)
L4_mean_evsps_cells_binned_avg(6,2) = L4_mean_evsps_cells_all(38,1)
L4_mean_evsps_cells_binned_avg(6,3) = L4_mean_evsps_cells_all(39,1)
L4_mean_evsps_cells_binned_avg(6,4) = L4_mean_evsps_cells_all(40,1)
L4_mean_evsps_cells_binned_avg(6,5) = mean(L4_mean_evsps_cells_all(41:42,1))
L4_mean_evsps_cells_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_evsps_cells_binned_avg(:,6)
% data2 = L4_mean_evsps_cells_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_evsps_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_evsps_cells_binned_avg(:,1)
data2 = L4_mean_evsps_cells_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_evsps_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_evsps_cells_binned_avg(:,1)
data2 = L4_mean_evsps_cells_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_evsps_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_evsps_cells_binned_avg(:,1)
data2 = L4_mean_evsps_cells_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_evsps_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_evsps_cells_binned_avg(:,1)
data2 = L4_mean_evsps_cells_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_evsps_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')







param = 5


L4_mean_length_cells_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_length_cells_binned_avg(1,1) = L4_mean_length_cells_all(1,1)
L4_mean_length_cells_binned_avg(1,2) = L4_mean_length_cells_all(2,1)
L4_mean_length_cells_binned_avg(1,3) = NaN
L4_mean_length_cells_binned_avg(1,4) = L4_mean_length_cells_all(3,1)
L4_mean_length_cells_binned_avg(1,5) = mean(L4_mean_length_cells_all(4:6,1))
L4_mean_length_cells_binned_avg(1,6) = NaN

L4_mean_length_cells_binned_avg(2,1) = NaN
L4_mean_length_cells_binned_avg(2,2) = L4_mean_length_cells_all(7,1)
L4_mean_length_cells_binned_avg(2,3) = mean(L4_mean_length_cells_all(8:9,1))
L4_mean_length_cells_binned_avg(2,4) = L4_mean_length_cells_all(10,1)
L4_mean_length_cells_binned_avg(2,5) = L4_mean_length_cells_all(11,1)
L4_mean_length_cells_binned_avg(2,6) = NaN

L4_mean_length_cells_binned_avg(3,1) = mean(L4_mean_length_cells_all(13:14,1))
L4_mean_length_cells_binned_avg(3,2) = L4_mean_length_cells_all(15,1)
L4_mean_length_cells_binned_avg(3,3) = mean(L4_mean_length_cells_all(16,1))
L4_mean_length_cells_binned_avg(3,4) = mean(L4_mean_length_cells_all(17:18,1))
L4_mean_length_cells_binned_avg(3,5) = NaN
L4_mean_length_cells_binned_avg(3,6) = L4_mean_length_cells_all(12,1)

L4_mean_length_cells_binned_avg(4,1) = mean(L4_mean_length_cells_all(20:22,1))
L4_mean_length_cells_binned_avg(4,2) = L4_mean_length_cells_all(23,1)
L4_mean_length_cells_binned_avg(4,3) = mean(L4_mean_length_cells_all(24:25,1))
L4_mean_length_cells_binned_avg(4,4) = L4_mean_length_cells_all(26,1)
L4_mean_length_cells_binned_avg(4,5) = mean(L4_mean_length_cells_all(27:28,1))
L4_mean_length_cells_binned_avg(4,6) = NaN

L4_mean_length_cells_binned_avg(5,1) = L4_mean_length_cells_all(30,1)
L4_mean_length_cells_binned_avg(5,2) = L4_mean_length_cells_all(31,1)
L4_mean_length_cells_binned_avg(5,3) = L4_mean_length_cells_all(32,1)
L4_mean_length_cells_binned_avg(5,4) = L4_mean_length_cells_all(33,1)
L4_mean_length_cells_binned_avg(5,5) = mean(L4_mean_length_cells_all(34:36,1))
L4_mean_length_cells_binned_avg(5,6) = NaN

L4_mean_length_cells_binned_avg(6,1) = L4_mean_length_cells_all(37,1)
L4_mean_length_cells_binned_avg(6,2) = L4_mean_length_cells_all(38,1)
L4_mean_length_cells_binned_avg(6,3) = L4_mean_length_cells_all(39,1)
L4_mean_length_cells_binned_avg(6,4) = L4_mean_length_cells_all(40,1)
L4_mean_length_cells_binned_avg(6,5) = mean(L4_mean_length_cells_all(41:42,1))
L4_mean_length_cells_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_length_cells_binned_avg(:,6)
% data2 = L4_mean_length_cells_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_length_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_length_cells_binned_avg(:,1)
data2 = L4_mean_length_cells_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_length_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_length_cells_binned_avg(:,1)
data2 = L4_mean_length_cells_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_length_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_length_cells_binned_avg(:,1)
data2 = L4_mean_length_cells_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_length_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_length_cells_binned_avg(:,1)
data2 = L4_mean_length_cells_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_length_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')







param = 6


L4_mean_amplitude_cells_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_amplitude_cells_binned_avg(1,1) = L4_mean_amplitude_cells_all(1,1)
L4_mean_amplitude_cells_binned_avg(1,2) = L4_mean_amplitude_cells_all(2,1)
L4_mean_amplitude_cells_binned_avg(1,3) = NaN
L4_mean_amplitude_cells_binned_avg(1,4) = L4_mean_amplitude_cells_all(3,1)
L4_mean_amplitude_cells_binned_avg(1,5) = mean(L4_mean_amplitude_cells_all(4:6,1))
L4_mean_amplitude_cells_binned_avg(1,6) = NaN

L4_mean_amplitude_cells_binned_avg(2,1) = NaN
L4_mean_amplitude_cells_binned_avg(2,2) = L4_mean_amplitude_cells_all(7,1)
L4_mean_amplitude_cells_binned_avg(2,3) = mean(L4_mean_amplitude_cells_all(8:9,1))
L4_mean_amplitude_cells_binned_avg(2,4) = L4_mean_amplitude_cells_all(10,1)
L4_mean_amplitude_cells_binned_avg(2,5) = L4_mean_amplitude_cells_all(11,1)
L4_mean_amplitude_cells_binned_avg(2,6) = NaN

L4_mean_amplitude_cells_binned_avg(3,1) = mean(L4_mean_amplitude_cells_all(13:14,1))
L4_mean_amplitude_cells_binned_avg(3,2) = L4_mean_amplitude_cells_all(15,1)
L4_mean_amplitude_cells_binned_avg(3,3) = mean(L4_mean_amplitude_cells_all(16,1))
L4_mean_amplitude_cells_binned_avg(3,4) = mean(L4_mean_amplitude_cells_all(17:18,1))
L4_mean_amplitude_cells_binned_avg(3,5) = NaN
L4_mean_amplitude_cells_binned_avg(3,6) = L4_mean_amplitude_cells_all(12,1)

L4_mean_amplitude_cells_binned_avg(4,1) = mean(L4_mean_amplitude_cells_all(20:22,1))
L4_mean_amplitude_cells_binned_avg(4,2) = L4_mean_amplitude_cells_all(23,1)
L4_mean_amplitude_cells_binned_avg(4,3) = mean(L4_mean_amplitude_cells_all(24:25,1))
L4_mean_amplitude_cells_binned_avg(4,4) = L4_mean_amplitude_cells_all(26,1)
L4_mean_amplitude_cells_binned_avg(4,5) = mean(L4_mean_amplitude_cells_all(27:28,1))
L4_mean_amplitude_cells_binned_avg(4,6) = NaN

L4_mean_amplitude_cells_binned_avg(5,1) = L4_mean_amplitude_cells_all(30,1)
L4_mean_amplitude_cells_binned_avg(5,2) = L4_mean_amplitude_cells_all(31,1)
L4_mean_amplitude_cells_binned_avg(5,3) = L4_mean_amplitude_cells_all(32,1)
L4_mean_amplitude_cells_binned_avg(5,4) = L4_mean_amplitude_cells_all(33,1)
L4_mean_amplitude_cells_binned_avg(5,5) = mean(L4_mean_amplitude_cells_all(34:36,1))
L4_mean_amplitude_cells_binned_avg(5,6) = NaN

L4_mean_amplitude_cells_binned_avg(6,1) = L4_mean_amplitude_cells_all(37,1)
L4_mean_amplitude_cells_binned_avg(6,2) = L4_mean_amplitude_cells_all(38,1)
L4_mean_amplitude_cells_binned_avg(6,3) = L4_mean_amplitude_cells_all(39,1)
L4_mean_amplitude_cells_binned_avg(6,4) = L4_mean_amplitude_cells_all(40,1)
L4_mean_amplitude_cells_binned_avg(6,5) = mean(L4_mean_amplitude_cells_all(41:42,1))
L4_mean_amplitude_cells_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_amplitude_cells_binned_avg(:,6)
% data2 = L4_mean_amplitude_cells_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_amplitude_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_amplitude_cells_binned_avg(:,1)
data2 = L4_mean_amplitude_cells_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_amplitude_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_amplitude_cells_binned_avg(:,1)
data2 = L4_mean_amplitude_cells_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_amplitude_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_amplitude_cells_binned_avg(:,1)
data2 = L4_mean_amplitude_cells_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_amplitude_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_amplitude_cells_binned_avg(:,1)
data2 = L4_mean_amplitude_cells_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_amplitude_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





% 
param = 10


L4_mean_nodes_cells_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_nodes_cells_binned_avg(1,1) = L4_mean_nodes_cells_all(1,1)
L4_mean_nodes_cells_binned_avg(1,2) = L4_mean_nodes_cells_all(2,1)
L4_mean_nodes_cells_binned_avg(1,3) = NaN
L4_mean_nodes_cells_binned_avg(1,4) = L4_mean_nodes_cells_all(3,1)
L4_mean_nodes_cells_binned_avg(1,5) = mean(L4_mean_nodes_cells_all(4:6,1))
L4_mean_nodes_cells_binned_avg(1,6) = NaN

L4_mean_nodes_cells_binned_avg(2,1) = NaN
L4_mean_nodes_cells_binned_avg(2,2) = L4_mean_nodes_cells_all(7,1)
L4_mean_nodes_cells_binned_avg(2,3) = mean(L4_mean_nodes_cells_all(8:9,1))
L4_mean_nodes_cells_binned_avg(2,4) = L4_mean_nodes_cells_all(10,1)
L4_mean_nodes_cells_binned_avg(2,5) = L4_mean_nodes_cells_all(11,1)
L4_mean_nodes_cells_binned_avg(2,6) = NaN

L4_mean_nodes_cells_binned_avg(3,1) = mean(L4_mean_nodes_cells_all(13:14,1))
L4_mean_nodes_cells_binned_avg(3,2) = L4_mean_nodes_cells_all(15,1)
L4_mean_nodes_cells_binned_avg(3,3) = mean(L4_mean_nodes_cells_all(16,1))
L4_mean_nodes_cells_binned_avg(3,4) = mean(L4_mean_nodes_cells_all(17:18,1))
L4_mean_nodes_cells_binned_avg(3,5) = NaN
L4_mean_nodes_cells_binned_avg(3,6) = L4_mean_nodes_cells_all(12,1)

L4_mean_nodes_cells_binned_avg(4,1) = mean(L4_mean_nodes_cells_all(20:22,1))
L4_mean_nodes_cells_binned_avg(4,2) = L4_mean_nodes_cells_all(23,1)
L4_mean_nodes_cells_binned_avg(4,3) = mean(L4_mean_nodes_cells_all(24:25,1))
L4_mean_nodes_cells_binned_avg(4,4) = L4_mean_nodes_cells_all(26,1)
L4_mean_nodes_cells_binned_avg(4,5) = mean(L4_mean_nodes_cells_all(27:28,1))
L4_mean_nodes_cells_binned_avg(4,6) = NaN

L4_mean_nodes_cells_binned_avg(5,1) = L4_mean_nodes_cells_all(30,1)
L4_mean_nodes_cells_binned_avg(5,2) = L4_mean_nodes_cells_all(31,1)
L4_mean_nodes_cells_binned_avg(5,3) = L4_mean_nodes_cells_all(32,1)
L4_mean_nodes_cells_binned_avg(5,4) = L4_mean_nodes_cells_all(33,1)
L4_mean_nodes_cells_binned_avg(5,5) = mean(L4_mean_nodes_cells_all(34:36,1))
L4_mean_nodes_cells_binned_avg(5,6) = NaN

L4_mean_nodes_cells_binned_avg(6,1) = L4_mean_nodes_cells_all(37,1)
L4_mean_nodes_cells_binned_avg(6,2) = L4_mean_nodes_cells_all(38,1)
L4_mean_nodes_cells_binned_avg(6,3) = L4_mean_nodes_cells_all(39,1)
L4_mean_nodes_cells_binned_avg(6,4) = L4_mean_nodes_cells_all(40,1)
L4_mean_nodes_cells_binned_avg(6,5) = mean(L4_mean_nodes_cells_all(41:42,1))
L4_mean_nodes_cells_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_nodes_cells_binned_avg(:,6)
% data2 = L4_mean_nodes_cells_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_nodes_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_nodes_cells_binned_avg(:,1)
data2 = L4_mean_nodes_cells_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_nodes_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_nodes_cells_binned_avg(:,1)
data2 = L4_mean_nodes_cells_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_nodes_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_nodes_cells_binned_avg(:,1)
data2 = L4_mean_nodes_cells_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_nodes_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_nodes_cells_binned_avg(:,1)
data2 = L4_mean_nodes_cells_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_nodes_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 8


L4_mean_overlap_index_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_overlap_index_binned_avg(1,1) = L4_mean_overlap_index_all(1,1)
L4_mean_overlap_index_binned_avg(1,2) = L4_mean_overlap_index_all(2,1)
L4_mean_overlap_index_binned_avg(1,3) = NaN
L4_mean_overlap_index_binned_avg(1,4) = L4_mean_overlap_index_all(3,1)
L4_mean_overlap_index_binned_avg(1,5) = mean(L4_mean_overlap_index_all(4:6,1))
L4_mean_overlap_index_binned_avg(1,6) = NaN

L4_mean_overlap_index_binned_avg(2,1) = NaN
L4_mean_overlap_index_binned_avg(2,2) = L4_mean_overlap_index_all(7,1)
L4_mean_overlap_index_binned_avg(2,3) = mean(L4_mean_overlap_index_all(8:9,1))
L4_mean_overlap_index_binned_avg(2,4) = L4_mean_overlap_index_all(10,1)
L4_mean_overlap_index_binned_avg(2,5) = L4_mean_overlap_index_all(11,1)
L4_mean_overlap_index_binned_avg(2,6) = NaN

L4_mean_overlap_index_binned_avg(3,1) = mean(L4_mean_overlap_index_all(13:14,1))
L4_mean_overlap_index_binned_avg(3,2) = L4_mean_overlap_index_all(15,1)
L4_mean_overlap_index_binned_avg(3,3) = mean(L4_mean_overlap_index_all(16,1))
L4_mean_overlap_index_binned_avg(3,4) = mean(L4_mean_overlap_index_all(17:18,1))
L4_mean_overlap_index_binned_avg(3,5) = NaN
L4_mean_overlap_index_binned_avg(3,6) = L4_mean_overlap_index_all(12,1)

L4_mean_overlap_index_binned_avg(4,1) = mean(L4_mean_overlap_index_all(20:22,1))
L4_mean_overlap_index_binned_avg(4,2) = L4_mean_overlap_index_all(23,1)
L4_mean_overlap_index_binned_avg(4,3) = mean(L4_mean_overlap_index_all(24:25,1))
L4_mean_overlap_index_binned_avg(4,4) = L4_mean_overlap_index_all(26,1)
L4_mean_overlap_index_binned_avg(4,5) = mean(L4_mean_overlap_index_all(27:28,1))
L4_mean_overlap_index_binned_avg(4,6) = NaN

L4_mean_overlap_index_binned_avg(5,1) = L4_mean_overlap_index_all(30,1)
L4_mean_overlap_index_binned_avg(5,2) = L4_mean_overlap_index_all(31,1)
L4_mean_overlap_index_binned_avg(5,3) = L4_mean_overlap_index_all(32,1)
L4_mean_overlap_index_binned_avg(5,4) = L4_mean_overlap_index_all(33,1)
L4_mean_overlap_index_binned_avg(5,5) = mean(L4_mean_overlap_index_all(34:36,1))
L4_mean_overlap_index_binned_avg(5,6) = NaN

L4_mean_overlap_index_binned_avg(6,1) = L4_mean_overlap_index_all(37,1)
L4_mean_overlap_index_binned_avg(6,2) = L4_mean_overlap_index_all(38,1)
L4_mean_overlap_index_binned_avg(6,3) = L4_mean_overlap_index_all(39,1)
L4_mean_overlap_index_binned_avg(6,4) = L4_mean_overlap_index_all(40,1)
L4_mean_overlap_index_binned_avg(6,5) = mean(L4_mean_overlap_index_all(41:42,1))
L4_mean_overlap_index_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_overlap_index_binned_avg(:,6)
% data2 = L4_mean_overlap_index_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_overlap_index_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_overlap_index_binned_avg(:,1)
data2 = L4_mean_overlap_index_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_overlap_index_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_overlap_index_binned_avg(:,1)
data2 = L4_mean_overlap_index_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_overlap_index_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_overlap_index_binned_avg(:,1)
data2 = L4_mean_overlap_index_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_overlap_index_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_overlap_index_binned_avg(:,1)
data2 = L4_mean_overlap_index_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_overlap_index_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')






param = 9


L4_mean_num_clusts_norm_by_FOV_squm_pre_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,1) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(1,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(2,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,3) = NaN
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,4) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(3,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,5) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(4:6,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(1,6) = NaN

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,1) = NaN
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(7,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,3) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(8:9,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,4) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(10,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,5) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(11,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(2,6) = NaN

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,1) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(13:14,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(15,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,3) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(16,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,4) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(17:18,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,5) = NaN
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(3,6) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(12,1)

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,1) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(20:22,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(23,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,3) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(24:25,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,4) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(26,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,5) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(27:28,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(4,6) = NaN

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,1) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(30,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(31,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,3) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(32,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,4) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(33,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,5) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(34:36,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(5,6) = NaN

L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,1) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(37,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,2) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(38,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,3) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(39,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,4) = L4_mean_num_clusts_norm_by_FOV_squm_pre_all(40,1)
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,5) = mean(L4_mean_num_clusts_norm_by_FOV_squm_pre_all(41:42,1))
L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,6)
% data2 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,1)
data2 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,1)
data2 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,1)
data2 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,1)
data2 = L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 11



L4_mean_avg_area_per_module_pre_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_avg_area_per_module_pre_binned_avg(1,1) = L4_mean_avg_area_per_module_pre_all(1,1)
L4_mean_avg_area_per_module_pre_binned_avg(1,2) = L4_mean_avg_area_per_module_pre_all(2,1)
L4_mean_avg_area_per_module_pre_binned_avg(1,3) = NaN
L4_mean_avg_area_per_module_pre_binned_avg(1,4) = L4_mean_avg_area_per_module_pre_all(3,1)
L4_mean_avg_area_per_module_pre_binned_avg(1,5) = mean(L4_mean_avg_area_per_module_pre_all(4:6,1))
L4_mean_avg_area_per_module_pre_binned_avg(1,6) = NaN

L4_mean_avg_area_per_module_pre_binned_avg(2,1) = NaN
L4_mean_avg_area_per_module_pre_binned_avg(2,2) = L4_mean_avg_area_per_module_pre_all(7,1)
L4_mean_avg_area_per_module_pre_binned_avg(2,3) = mean(L4_mean_avg_area_per_module_pre_all(8:9,1))
L4_mean_avg_area_per_module_pre_binned_avg(2,4) = L4_mean_avg_area_per_module_pre_all(10,1)
L4_mean_avg_area_per_module_pre_binned_avg(2,5) = L4_mean_avg_area_per_module_pre_all(11,1)
L4_mean_avg_area_per_module_pre_binned_avg(2,6) = NaN

L4_mean_avg_area_per_module_pre_binned_avg(3,1) = mean(L4_mean_avg_area_per_module_pre_all(13:14,1))
L4_mean_avg_area_per_module_pre_binned_avg(3,2) = L4_mean_avg_area_per_module_pre_all(15,1)
L4_mean_avg_area_per_module_pre_binned_avg(3,3) = mean(L4_mean_avg_area_per_module_pre_all(16,1))
L4_mean_avg_area_per_module_pre_binned_avg(3,4) = mean(L4_mean_avg_area_per_module_pre_all(17:18,1))
L4_mean_avg_area_per_module_pre_binned_avg(3,5) = NaN
L4_mean_avg_area_per_module_pre_binned_avg(3,6) = L4_mean_avg_area_per_module_pre_all(12,1)

L4_mean_avg_area_per_module_pre_binned_avg(4,1) = mean(L4_mean_avg_area_per_module_pre_all(20:22,1))
L4_mean_avg_area_per_module_pre_binned_avg(4,2) = L4_mean_avg_area_per_module_pre_all(23,1)
L4_mean_avg_area_per_module_pre_binned_avg(4,3) = mean(L4_mean_avg_area_per_module_pre_all(24:25,1))
L4_mean_avg_area_per_module_pre_binned_avg(4,4) = L4_mean_avg_area_per_module_pre_all(26,1)
L4_mean_avg_area_per_module_pre_binned_avg(4,5) = mean(L4_mean_avg_area_per_module_pre_all(27:28,1))
L4_mean_avg_area_per_module_pre_binned_avg(4,6) = NaN

L4_mean_avg_area_per_module_pre_binned_avg(5,1) = L4_mean_avg_area_per_module_pre_all(30,1)
L4_mean_avg_area_per_module_pre_binned_avg(5,2) = L4_mean_avg_area_per_module_pre_all(31,1)
L4_mean_avg_area_per_module_pre_binned_avg(5,3) = L4_mean_avg_area_per_module_pre_all(32,1)
L4_mean_avg_area_per_module_pre_binned_avg(5,4) = L4_mean_avg_area_per_module_pre_all(33,1)
L4_mean_avg_area_per_module_pre_binned_avg(5,5) = mean(L4_mean_avg_area_per_module_pre_all(34:36,1))
L4_mean_avg_area_per_module_pre_binned_avg(5,6) = NaN

L4_mean_avg_area_per_module_pre_binned_avg(6,1) = L4_mean_avg_area_per_module_pre_all(37,1)
L4_mean_avg_area_per_module_pre_binned_avg(6,2) = L4_mean_avg_area_per_module_pre_all(38,1)
L4_mean_avg_area_per_module_pre_binned_avg(6,3) = L4_mean_avg_area_per_module_pre_all(39,1)
L4_mean_avg_area_per_module_pre_binned_avg(6,4) = L4_mean_avg_area_per_module_pre_all(40,1)
L4_mean_avg_area_per_module_pre_binned_avg(6,5) = mean(L4_mean_avg_area_per_module_pre_all(41:42,1))
L4_mean_avg_area_per_module_pre_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_avg_area_per_module_pre_binned_avg(:,6)
% data2 = L4_mean_avg_area_per_module_pre_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_avg_area_per_module_pre_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_avg_area_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_area_per_module_pre_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_avg_area_per_module_pre_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_avg_area_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_area_per_module_pre_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_avg_area_per_module_pre_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_avg_area_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_area_per_module_pre_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_avg_area_per_module_pre_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_avg_area_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_area_per_module_pre_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_avg_area_per_module_pre_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')







param = 12


L4_mean_avg_dens_per_module_pre_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_avg_dens_per_module_pre_binned_avg(1,1) = L4_mean_avg_dens_per_module_pre_all(1,1)
L4_mean_avg_dens_per_module_pre_binned_avg(1,2) = L4_mean_avg_dens_per_module_pre_all(2,1)
L4_mean_avg_dens_per_module_pre_binned_avg(1,3) = NaN
L4_mean_avg_dens_per_module_pre_binned_avg(1,4) = L4_mean_avg_dens_per_module_pre_all(3,1)
L4_mean_avg_dens_per_module_pre_binned_avg(1,5) = mean(L4_mean_avg_dens_per_module_pre_all(4:6,1))
L4_mean_avg_dens_per_module_pre_binned_avg(1,6) = NaN

L4_mean_avg_dens_per_module_pre_binned_avg(2,1) = NaN
L4_mean_avg_dens_per_module_pre_binned_avg(2,2) = L4_mean_avg_dens_per_module_pre_all(7,1)
L4_mean_avg_dens_per_module_pre_binned_avg(2,3) = mean(L4_mean_avg_dens_per_module_pre_all(8:9,1))
L4_mean_avg_dens_per_module_pre_binned_avg(2,4) = L4_mean_avg_dens_per_module_pre_all(10,1)
L4_mean_avg_dens_per_module_pre_binned_avg(2,5) = L4_mean_avg_dens_per_module_pre_all(11,1)
L4_mean_avg_dens_per_module_pre_binned_avg(2,6) = NaN

L4_mean_avg_dens_per_module_pre_binned_avg(3,1) = mean(L4_mean_avg_dens_per_module_pre_all(13:14,1))
L4_mean_avg_dens_per_module_pre_binned_avg(3,2) = L4_mean_avg_dens_per_module_pre_all(15,1)
L4_mean_avg_dens_per_module_pre_binned_avg(3,3) = mean(L4_mean_avg_dens_per_module_pre_all(16,1))
L4_mean_avg_dens_per_module_pre_binned_avg(3,4) = mean(L4_mean_avg_dens_per_module_pre_all(17:18,1))
L4_mean_avg_dens_per_module_pre_binned_avg(3,5) = NaN
L4_mean_avg_dens_per_module_pre_binned_avg(3,6) = L4_mean_avg_dens_per_module_pre_all(12,1)

L4_mean_avg_dens_per_module_pre_binned_avg(4,1) = mean(L4_mean_avg_dens_per_module_pre_all(20:22,1))
L4_mean_avg_dens_per_module_pre_binned_avg(4,2) = L4_mean_avg_dens_per_module_pre_all(23,1)
L4_mean_avg_dens_per_module_pre_binned_avg(4,3) = mean(L4_mean_avg_dens_per_module_pre_all(24:25,1))
L4_mean_avg_dens_per_module_pre_binned_avg(4,4) = L4_mean_avg_dens_per_module_pre_all(26,1)
L4_mean_avg_dens_per_module_pre_binned_avg(4,5) = mean(L4_mean_avg_dens_per_module_pre_all(27:28,1))
L4_mean_avg_dens_per_module_pre_binned_avg(4,6) = NaN

L4_mean_avg_dens_per_module_pre_binned_avg(5,1) = L4_mean_avg_dens_per_module_pre_all(30,1)
L4_mean_avg_dens_per_module_pre_binned_avg(5,2) = L4_mean_avg_dens_per_module_pre_all(31,1)
L4_mean_avg_dens_per_module_pre_binned_avg(5,3) = L4_mean_avg_dens_per_module_pre_all(32,1)
L4_mean_avg_dens_per_module_pre_binned_avg(5,4) = L4_mean_avg_dens_per_module_pre_all(33,1)
L4_mean_avg_dens_per_module_pre_binned_avg(5,5) = mean(L4_mean_avg_dens_per_module_pre_all(34:36,1))
L4_mean_avg_dens_per_module_pre_binned_avg(5,6) = NaN

L4_mean_avg_dens_per_module_pre_binned_avg(6,1) = L4_mean_avg_dens_per_module_pre_all(37,1)
L4_mean_avg_dens_per_module_pre_binned_avg(6,2) = L4_mean_avg_dens_per_module_pre_all(38,1)
L4_mean_avg_dens_per_module_pre_binned_avg(6,3) = L4_mean_avg_dens_per_module_pre_all(39,1)
L4_mean_avg_dens_per_module_pre_binned_avg(6,4) = L4_mean_avg_dens_per_module_pre_all(40,1)
L4_mean_avg_dens_per_module_pre_binned_avg(6,5) = mean(L4_mean_avg_dens_per_module_pre_all(41:42,1))
L4_mean_avg_dens_per_module_pre_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_avg_dens_per_module_pre_binned_avg(:,6)
% data2 = L4_mean_avg_dens_per_module_pre_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_avg_dens_per_module_pre_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_avg_dens_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_dens_per_module_pre_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_avg_dens_per_module_pre_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_avg_dens_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_dens_per_module_pre_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_avg_dens_per_module_pre_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_avg_dens_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_dens_per_module_pre_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_avg_dens_per_module_pre_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_avg_dens_per_module_pre_binned_avg(:,1)
data2 = L4_mean_avg_dens_per_module_pre_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_avg_dens_per_module_pre_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')






param = 13


L4_mean_DF_neurop_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_DF_neurop_binned_avg(1,1) = L4_mean_DF_neurop_all(1,1)
L4_mean_DF_neurop_binned_avg(1,2) = L4_mean_DF_neurop_all(2,1)
L4_mean_DF_neurop_binned_avg(1,3) = NaN
L4_mean_DF_neurop_binned_avg(1,4) = L4_mean_DF_neurop_all(3,1)
L4_mean_DF_neurop_binned_avg(1,5) = mean(L4_mean_DF_neurop_all(4:6,1))
L4_mean_DF_neurop_binned_avg(1,6) = NaN

L4_mean_DF_neurop_binned_avg(2,1) = NaN
L4_mean_DF_neurop_binned_avg(2,2) = L4_mean_DF_neurop_all(7,1)
L4_mean_DF_neurop_binned_avg(2,3) = mean(L4_mean_DF_neurop_all(8:9,1))
L4_mean_DF_neurop_binned_avg(2,4) = L4_mean_DF_neurop_all(10,1)
L4_mean_DF_neurop_binned_avg(2,5) = L4_mean_DF_neurop_all(11,1)
L4_mean_DF_neurop_binned_avg(2,6) = NaN

L4_mean_DF_neurop_binned_avg(3,1) = mean(L4_mean_DF_neurop_all(13:14,1))
L4_mean_DF_neurop_binned_avg(3,2) = L4_mean_DF_neurop_all(15,1)
L4_mean_DF_neurop_binned_avg(3,3) = mean(L4_mean_DF_neurop_all(16,1))
L4_mean_DF_neurop_binned_avg(3,4) = mean(L4_mean_DF_neurop_all(17:18,1))
L4_mean_DF_neurop_binned_avg(3,5) = NaN
L4_mean_DF_neurop_binned_avg(3,6) = L4_mean_DF_neurop_all(12,1)

L4_mean_DF_neurop_binned_avg(4,1) = mean(L4_mean_DF_neurop_all(20:22,1))
L4_mean_DF_neurop_binned_avg(4,2) = L4_mean_DF_neurop_all(23,1)
L4_mean_DF_neurop_binned_avg(4,3) = mean(L4_mean_DF_neurop_all(24:25,1))
L4_mean_DF_neurop_binned_avg(4,4) = L4_mean_DF_neurop_all(26,1)
L4_mean_DF_neurop_binned_avg(4,5) = mean(L4_mean_DF_neurop_all(27:28,1))
L4_mean_DF_neurop_binned_avg(4,6) = NaN

L4_mean_DF_neurop_binned_avg(5,1) = L4_mean_DF_neurop_all(30,1)
L4_mean_DF_neurop_binned_avg(5,2) = L4_mean_DF_neurop_all(31,1)
L4_mean_DF_neurop_binned_avg(5,3) = L4_mean_DF_neurop_all(32,1)
L4_mean_DF_neurop_binned_avg(5,4) = L4_mean_DF_neurop_all(33,1)
L4_mean_DF_neurop_binned_avg(5,5) = mean(L4_mean_DF_neurop_all(34:36,1))
L4_mean_DF_neurop_binned_avg(5,6) = NaN

L4_mean_DF_neurop_binned_avg(6,1) = L4_mean_DF_neurop_all(37,1)
L4_mean_DF_neurop_binned_avg(6,2) = L4_mean_DF_neurop_all(38,1)
L4_mean_DF_neurop_binned_avg(6,3) = L4_mean_DF_neurop_all(39,1)
L4_mean_DF_neurop_binned_avg(6,4) = L4_mean_DF_neurop_all(40,1)
L4_mean_DF_neurop_binned_avg(6,5) = mean(L4_mean_DF_neurop_all(41:42,1))
L4_mean_DF_neurop_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_DF_neurop_binned_avg(:,6)
% data2 = L4_mean_DF_neurop_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_DF_neurop_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_DF_neurop_binned_avg(:,1)
data2 = L4_mean_DF_neurop_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_DF_neurop_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_DF_neurop_binned_avg(:,1)
data2 = L4_mean_DF_neurop_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_DF_neurop_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_DF_neurop_binned_avg(:,1)
data2 = L4_mean_DF_neurop_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_DF_neurop_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_DF_neurop_binned_avg(:,1)
data2 = L4_mean_DF_neurop_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_DF_neurop_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_DF_neurop_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')






param = 14


L4_mean_evsps_neurop_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_evsps_neurop_binned_avg(1,1) = L4_mean_evsps_neurop_all(1,1)
L4_mean_evsps_neurop_binned_avg(1,2) = L4_mean_evsps_neurop_all(2,1)
L4_mean_evsps_neurop_binned_avg(1,3) = NaN
L4_mean_evsps_neurop_binned_avg(1,4) = L4_mean_evsps_neurop_all(3,1)
L4_mean_evsps_neurop_binned_avg(1,5) = mean(L4_mean_evsps_neurop_all(4:6,1))
L4_mean_evsps_neurop_binned_avg(1,6) = NaN

L4_mean_evsps_neurop_binned_avg(2,1) = NaN
L4_mean_evsps_neurop_binned_avg(2,2) = L4_mean_evsps_neurop_all(7,1)
L4_mean_evsps_neurop_binned_avg(2,3) = mean(L4_mean_evsps_neurop_all(8:9,1))
L4_mean_evsps_neurop_binned_avg(2,4) = L4_mean_evsps_neurop_all(10,1)
L4_mean_evsps_neurop_binned_avg(2,5) = L4_mean_evsps_neurop_all(11,1)
L4_mean_evsps_neurop_binned_avg(2,6) = NaN

L4_mean_evsps_neurop_binned_avg(3,1) = mean(L4_mean_evsps_neurop_all(13:14,1))
L4_mean_evsps_neurop_binned_avg(3,2) = L4_mean_evsps_neurop_all(15,1)
L4_mean_evsps_neurop_binned_avg(3,3) = mean(L4_mean_evsps_neurop_all(16,1))
L4_mean_evsps_neurop_binned_avg(3,4) = mean(L4_mean_evsps_neurop_all(17:18,1))
L4_mean_evsps_neurop_binned_avg(3,5) = NaN
L4_mean_evsps_neurop_binned_avg(3,6) = L4_mean_evsps_neurop_all(12,1)

L4_mean_evsps_neurop_binned_avg(4,1) = mean(L4_mean_evsps_neurop_all(20:22,1))
L4_mean_evsps_neurop_binned_avg(4,2) = L4_mean_evsps_neurop_all(23,1)
L4_mean_evsps_neurop_binned_avg(4,3) = mean(L4_mean_evsps_neurop_all(24:25,1))
L4_mean_evsps_neurop_binned_avg(4,4) = L4_mean_evsps_neurop_all(26,1)
L4_mean_evsps_neurop_binned_avg(4,5) = mean(L4_mean_evsps_neurop_all(27:28,1))
L4_mean_evsps_neurop_binned_avg(4,6) = NaN

L4_mean_evsps_neurop_binned_avg(5,1) = L4_mean_evsps_neurop_all(30,1)
L4_mean_evsps_neurop_binned_avg(5,2) = L4_mean_evsps_neurop_all(31,1)
L4_mean_evsps_neurop_binned_avg(5,3) = L4_mean_evsps_neurop_all(32,1)
L4_mean_evsps_neurop_binned_avg(5,4) = L4_mean_evsps_neurop_all(33,1)
L4_mean_evsps_neurop_binned_avg(5,5) = mean(L4_mean_evsps_neurop_all(34:36,1))
L4_mean_evsps_neurop_binned_avg(5,6) = NaN

L4_mean_evsps_neurop_binned_avg(6,1) = L4_mean_evsps_neurop_all(37,1)
L4_mean_evsps_neurop_binned_avg(6,2) = L4_mean_evsps_neurop_all(38,1)
L4_mean_evsps_neurop_binned_avg(6,3) = L4_mean_evsps_neurop_all(39,1)
L4_mean_evsps_neurop_binned_avg(6,4) = L4_mean_evsps_neurop_all(40,1)
L4_mean_evsps_neurop_binned_avg(6,5) = mean(L4_mean_evsps_neurop_all(41:42,1))
L4_mean_evsps_neurop_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_evsps_neurop_binned_avg(:,6)
% data2 = L4_mean_evsps_neurop_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_evsps_neurop_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_evsps_neurop_binned_avg(:,1)
data2 = L4_mean_evsps_neurop_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_evsps_neurop_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_evsps_neurop_binned_avg(:,1)
data2 = L4_mean_evsps_neurop_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_evsps_neurop_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_evsps_neurop_binned_avg(:,1)
data2 = L4_mean_evsps_neurop_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_evsps_neurop_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_evsps_neurop_binned_avg(:,1)
data2 = L4_mean_evsps_neurop_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_evsps_neurop_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_evsps_neurop_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 15


L4_mean_length_neurop_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_length_neurop_binned_avg(1,1) = L4_mean_length_neurop_all(1,1)
L4_mean_length_neurop_binned_avg(1,2) = L4_mean_length_neurop_all(2,1)
L4_mean_length_neurop_binned_avg(1,3) = NaN
L4_mean_length_neurop_binned_avg(1,4) = L4_mean_length_neurop_all(3,1)
L4_mean_length_neurop_binned_avg(1,5) = mean(L4_mean_length_neurop_all(4:6,1))
L4_mean_length_neurop_binned_avg(1,6) = NaN

L4_mean_length_neurop_binned_avg(2,1) = NaN
L4_mean_length_neurop_binned_avg(2,2) = L4_mean_length_neurop_all(7,1)
L4_mean_length_neurop_binned_avg(2,3) = mean(L4_mean_length_neurop_all(8:9,1))
L4_mean_length_neurop_binned_avg(2,4) = L4_mean_length_neurop_all(10,1)
L4_mean_length_neurop_binned_avg(2,5) = L4_mean_length_neurop_all(11,1)
L4_mean_length_neurop_binned_avg(2,6) = NaN

L4_mean_length_neurop_binned_avg(3,1) = mean(L4_mean_length_neurop_all(13:14,1))
L4_mean_length_neurop_binned_avg(3,2) = L4_mean_length_neurop_all(15,1)
L4_mean_length_neurop_binned_avg(3,3) = mean(L4_mean_length_neurop_all(16,1))
L4_mean_length_neurop_binned_avg(3,4) = mean(L4_mean_length_neurop_all(17:18,1))
L4_mean_length_neurop_binned_avg(3,5) = NaN
L4_mean_length_neurop_binned_avg(3,6) = L4_mean_length_neurop_all(12,1)

L4_mean_length_neurop_binned_avg(4,1) = mean(L4_mean_length_neurop_all(20:22,1))
L4_mean_length_neurop_binned_avg(4,2) = L4_mean_length_neurop_all(23,1)
L4_mean_length_neurop_binned_avg(4,3) = mean(L4_mean_length_neurop_all(24:25,1))
L4_mean_length_neurop_binned_avg(4,4) = L4_mean_length_neurop_all(26,1)
L4_mean_length_neurop_binned_avg(4,5) = mean(L4_mean_length_neurop_all(27:28,1))
L4_mean_length_neurop_binned_avg(4,6) = NaN

L4_mean_length_neurop_binned_avg(5,1) = L4_mean_length_neurop_all(30,1)
L4_mean_length_neurop_binned_avg(5,2) = L4_mean_length_neurop_all(31,1)
L4_mean_length_neurop_binned_avg(5,3) = L4_mean_length_neurop_all(32,1)
L4_mean_length_neurop_binned_avg(5,4) = L4_mean_length_neurop_all(33,1)
L4_mean_length_neurop_binned_avg(5,5) = mean(L4_mean_length_neurop_all(34:36,1))
L4_mean_length_neurop_binned_avg(5,6) = NaN

L4_mean_length_neurop_binned_avg(6,1) = L4_mean_length_neurop_all(37,1)
L4_mean_length_neurop_binned_avg(6,2) = L4_mean_length_neurop_all(38,1)
L4_mean_length_neurop_binned_avg(6,3) = L4_mean_length_neurop_all(39,1)
L4_mean_length_neurop_binned_avg(6,4) = L4_mean_length_neurop_all(40,1)
L4_mean_length_neurop_binned_avg(6,5) = mean(L4_mean_length_neurop_all(41:42,1))
L4_mean_length_neurop_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_length_neurop_binned_avg(:,6)
% data2 = L4_mean_length_neurop_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_length_neurop_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_length_neurop_binned_avg(:,1)
data2 = L4_mean_length_neurop_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_length_neurop_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_length_neurop_binned_avg(:,1)
data2 = L4_mean_length_neurop_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_length_neurop_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_length_neurop_binned_avg(:,1)
data2 = L4_mean_length_neurop_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_length_neurop_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_length_neurop_binned_avg(:,1)
data2 = L4_mean_length_neurop_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_length_neurop_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 16


L4_mean_amplitude_neurop_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_amplitude_neurop_binned_avg(1,1) = L4_mean_amplitude_neurop_all(1,1)
L4_mean_amplitude_neurop_binned_avg(1,2) = L4_mean_amplitude_neurop_all(2,1)
L4_mean_amplitude_neurop_binned_avg(1,3) = NaN
L4_mean_amplitude_neurop_binned_avg(1,4) = L4_mean_amplitude_neurop_all(3,1)
L4_mean_amplitude_neurop_binned_avg(1,5) = mean(L4_mean_amplitude_neurop_all(4:6,1))
L4_mean_amplitude_neurop_binned_avg(1,6) = NaN

L4_mean_amplitude_neurop_binned_avg(2,1) = NaN
L4_mean_amplitude_neurop_binned_avg(2,2) = L4_mean_amplitude_neurop_all(7,1)
L4_mean_amplitude_neurop_binned_avg(2,3) = mean(L4_mean_amplitude_neurop_all(8:9,1))
L4_mean_amplitude_neurop_binned_avg(2,4) = L4_mean_amplitude_neurop_all(10,1)
L4_mean_amplitude_neurop_binned_avg(2,5) = L4_mean_amplitude_neurop_all(11,1)
L4_mean_amplitude_neurop_binned_avg(2,6) = NaN

L4_mean_amplitude_neurop_binned_avg(3,1) = mean(L4_mean_amplitude_neurop_all(13:14,1))
L4_mean_amplitude_neurop_binned_avg(3,2) = L4_mean_amplitude_neurop_all(15,1)
L4_mean_amplitude_neurop_binned_avg(3,3) = mean(L4_mean_amplitude_neurop_all(16,1))
L4_mean_amplitude_neurop_binned_avg(3,4) = mean(L4_mean_amplitude_neurop_all(17:18,1))
L4_mean_amplitude_neurop_binned_avg(3,5) = NaN
L4_mean_amplitude_neurop_binned_avg(3,6) = L4_mean_amplitude_neurop_all(12,1)

L4_mean_amplitude_neurop_binned_avg(4,1) = mean(L4_mean_amplitude_neurop_all(20:22,1))
L4_mean_amplitude_neurop_binned_avg(4,2) = L4_mean_amplitude_neurop_all(23,1)
L4_mean_amplitude_neurop_binned_avg(4,3) = mean(L4_mean_amplitude_neurop_all(24:25,1))
L4_mean_amplitude_neurop_binned_avg(4,4) = L4_mean_amplitude_neurop_all(26,1)
L4_mean_amplitude_neurop_binned_avg(4,5) = mean(L4_mean_amplitude_neurop_all(27:28,1))
L4_mean_amplitude_neurop_binned_avg(4,6) = NaN

L4_mean_amplitude_neurop_binned_avg(5,1) = L4_mean_amplitude_neurop_all(30,1)
L4_mean_amplitude_neurop_binned_avg(5,2) = L4_mean_amplitude_neurop_all(31,1)
L4_mean_amplitude_neurop_binned_avg(5,3) = L4_mean_amplitude_neurop_all(32,1)
L4_mean_amplitude_neurop_binned_avg(5,4) = L4_mean_amplitude_neurop_all(33,1)
L4_mean_amplitude_neurop_binned_avg(5,5) = mean(L4_mean_amplitude_neurop_all(34:36,1))
L4_mean_amplitude_neurop_binned_avg(5,6) = NaN

L4_mean_amplitude_neurop_binned_avg(6,1) = L4_mean_amplitude_neurop_all(37,1)
L4_mean_amplitude_neurop_binned_avg(6,2) = L4_mean_amplitude_neurop_all(38,1)
L4_mean_amplitude_neurop_binned_avg(6,3) = L4_mean_amplitude_neurop_all(39,1)
L4_mean_amplitude_neurop_binned_avg(6,4) = L4_mean_amplitude_neurop_all(40,1)
L4_mean_amplitude_neurop_binned_avg(6,5) = mean(L4_mean_amplitude_neurop_all(41:42,1))
L4_mean_amplitude_neurop_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_amplitude_neurop_binned_avg(:,6)
% data2 = L4_mean_amplitude_neurop_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_amplitude_neurop_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_amplitude_neurop_binned_avg(:,1)
data2 = L4_mean_amplitude_neurop_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_amplitude_neurop_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_amplitude_neurop_binned_avg(:,1)
data2 = L4_mean_amplitude_neurop_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_amplitude_neurop_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_amplitude_neurop_binned_avg(:,1)
data2 = L4_mean_amplitude_neurop_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_amplitude_neurop_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_amplitude_neurop_binned_avg(:,1)
data2 = L4_mean_amplitude_neurop_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_amplitude_neurop_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_amplitude_neurop_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')







param = 7


L4_mean_mean_event_area_cell_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_mean_event_area_cell_binned_avg(1,1) = L4_mean_mean_event_area_cell_all(1,1)
L4_mean_mean_event_area_cell_binned_avg(1,2) = L4_mean_mean_event_area_cell_all(2,1)
L4_mean_mean_event_area_cell_binned_avg(1,3) = NaN
L4_mean_mean_event_area_cell_binned_avg(1,4) = L4_mean_mean_event_area_cell_all(3,1)
L4_mean_mean_event_area_cell_binned_avg(1,5) = mean(L4_mean_mean_event_area_cell_all(4:6,1))
L4_mean_mean_event_area_cell_binned_avg(1,6) = NaN

L4_mean_mean_event_area_cell_binned_avg(2,1) = NaN
L4_mean_mean_event_area_cell_binned_avg(2,2) = L4_mean_mean_event_area_cell_all(7,1)
L4_mean_mean_event_area_cell_binned_avg(2,3) = mean(L4_mean_mean_event_area_cell_all(8:9,1))
L4_mean_mean_event_area_cell_binned_avg(2,4) = L4_mean_mean_event_area_cell_all(10,1)
L4_mean_mean_event_area_cell_binned_avg(2,5) = L4_mean_mean_event_area_cell_all(11,1)
L4_mean_mean_event_area_cell_binned_avg(2,6) = NaN

L4_mean_mean_event_area_cell_binned_avg(3,1) = mean(L4_mean_mean_event_area_cell_all(13:14,1))
L4_mean_mean_event_area_cell_binned_avg(3,2) = L4_mean_mean_event_area_cell_all(15,1)
L4_mean_mean_event_area_cell_binned_avg(3,3) = mean(L4_mean_mean_event_area_cell_all(16,1))
L4_mean_mean_event_area_cell_binned_avg(3,4) = mean(L4_mean_mean_event_area_cell_all(17:18,1))
L4_mean_mean_event_area_cell_binned_avg(3,5) = NaN
L4_mean_mean_event_area_cell_binned_avg(3,6) = L4_mean_mean_event_area_cell_all(12,1)

L4_mean_mean_event_area_cell_binned_avg(4,1) = mean(L4_mean_mean_event_area_cell_all(20:22,1))
L4_mean_mean_event_area_cell_binned_avg(4,2) = L4_mean_mean_event_area_cell_all(23,1)
L4_mean_mean_event_area_cell_binned_avg(4,3) = mean(L4_mean_mean_event_area_cell_all(24:25,1))
L4_mean_mean_event_area_cell_binned_avg(4,4) = L4_mean_mean_event_area_cell_all(26,1)
L4_mean_mean_event_area_cell_binned_avg(4,5) = mean(L4_mean_mean_event_area_cell_all(27:28,1))
L4_mean_mean_event_area_cell_binned_avg(4,6) = NaN

L4_mean_mean_event_area_cell_binned_avg(5,1) = L4_mean_mean_event_area_cell_all(30,1)
L4_mean_mean_event_area_cell_binned_avg(5,2) = L4_mean_mean_event_area_cell_all(31,1)
L4_mean_mean_event_area_cell_binned_avg(5,3) = L4_mean_mean_event_area_cell_all(32,1)
L4_mean_mean_event_area_cell_binned_avg(5,4) = L4_mean_mean_event_area_cell_all(33,1)
L4_mean_mean_event_area_cell_binned_avg(5,5) = mean(L4_mean_mean_event_area_cell_all(34:36,1))
L4_mean_mean_event_area_cell_binned_avg(5,6) = NaN

L4_mean_mean_event_area_cell_binned_avg(6,1) = L4_mean_mean_event_area_cell_all(37,1)
L4_mean_mean_event_area_cell_binned_avg(6,2) = L4_mean_mean_event_area_cell_all(38,1)
L4_mean_mean_event_area_cell_binned_avg(6,3) = L4_mean_mean_event_area_cell_all(39,1)
L4_mean_mean_event_area_cell_binned_avg(6,4) = L4_mean_mean_event_area_cell_all(40,1)
L4_mean_mean_event_area_cell_binned_avg(6,5) = mean(L4_mean_mean_event_area_cell_all(41:42,1))
L4_mean_mean_event_area_cell_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_mean_event_area_cell_binned_avg(:,6)
% data2 = L4_mean_mean_event_area_cell_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_mean_event_area_cell_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_mean_event_area_cell_binned_avg(:,1)
data2 = L4_mean_mean_event_area_cell_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_mean_event_area_cell_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_mean_event_area_cell_binned_avg(:,1)
data2 = L4_mean_mean_event_area_cell_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_mean_event_area_cell_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_mean_event_area_cell_binned_avg(:,1)
data2 = L4_mean_mean_event_area_cell_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_mean_event_area_cell_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_mean_event_area_cell_binned_avg(:,1)
data2 = L4_mean_mean_event_area_cell_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_mean_event_area_cell_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 17


L4_mean_mean_event_area_neurop_all = highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L4_mean_mean_event_area_neurop_binned_avg(1,1) = L4_mean_mean_event_area_neurop_all(1,1)
L4_mean_mean_event_area_neurop_binned_avg(1,2) = L4_mean_mean_event_area_neurop_all(2,1)
L4_mean_mean_event_area_neurop_binned_avg(1,3) = NaN
L4_mean_mean_event_area_neurop_binned_avg(1,4) = L4_mean_mean_event_area_neurop_all(3,1)
L4_mean_mean_event_area_neurop_binned_avg(1,5) = mean(L4_mean_mean_event_area_neurop_all(4:6,1))
L4_mean_mean_event_area_neurop_binned_avg(1,6) = NaN

L4_mean_mean_event_area_neurop_binned_avg(2,1) = NaN
L4_mean_mean_event_area_neurop_binned_avg(2,2) = L4_mean_mean_event_area_neurop_all(7,1)
L4_mean_mean_event_area_neurop_binned_avg(2,3) = mean(L4_mean_mean_event_area_neurop_all(8:9,1))
L4_mean_mean_event_area_neurop_binned_avg(2,4) = L4_mean_mean_event_area_neurop_all(10,1)
L4_mean_mean_event_area_neurop_binned_avg(2,5) = L4_mean_mean_event_area_neurop_all(11,1)
L4_mean_mean_event_area_neurop_binned_avg(2,6) = NaN

L4_mean_mean_event_area_neurop_binned_avg(3,1) = mean(L4_mean_mean_event_area_neurop_all(13:14,1))
L4_mean_mean_event_area_neurop_binned_avg(3,2) = L4_mean_mean_event_area_neurop_all(15,1)
L4_mean_mean_event_area_neurop_binned_avg(3,3) = mean(L4_mean_mean_event_area_neurop_all(16,1))
L4_mean_mean_event_area_neurop_binned_avg(3,4) = mean(L4_mean_mean_event_area_neurop_all(17:18,1))
L4_mean_mean_event_area_neurop_binned_avg(3,5) = NaN
L4_mean_mean_event_area_neurop_binned_avg(3,6) = L4_mean_mean_event_area_neurop_all(12,1)

L4_mean_mean_event_area_neurop_binned_avg(4,1) = mean(L4_mean_mean_event_area_neurop_all(20:22,1))
L4_mean_mean_event_area_neurop_binned_avg(4,2) = L4_mean_mean_event_area_neurop_all(23,1)
L4_mean_mean_event_area_neurop_binned_avg(4,3) = mean(L4_mean_mean_event_area_neurop_all(24:25,1))
L4_mean_mean_event_area_neurop_binned_avg(4,4) = L4_mean_mean_event_area_neurop_all(26,1)
L4_mean_mean_event_area_neurop_binned_avg(4,5) = mean(L4_mean_mean_event_area_neurop_all(27:28,1))
L4_mean_mean_event_area_neurop_binned_avg(4,6) = NaN

L4_mean_mean_event_area_neurop_binned_avg(5,1) = L4_mean_mean_event_area_neurop_all(30,1)
L4_mean_mean_event_area_neurop_binned_avg(5,2) = L4_mean_mean_event_area_neurop_all(31,1)
L4_mean_mean_event_area_neurop_binned_avg(5,3) = L4_mean_mean_event_area_neurop_all(32,1)
L4_mean_mean_event_area_neurop_binned_avg(5,4) = L4_mean_mean_event_area_neurop_all(33,1)
L4_mean_mean_event_area_neurop_binned_avg(5,5) = mean(L4_mean_mean_event_area_neurop_all(34:36,1))
L4_mean_mean_event_area_neurop_binned_avg(5,6) = NaN

L4_mean_mean_event_area_neurop_binned_avg(6,1) = L4_mean_mean_event_area_neurop_all(37,1)
L4_mean_mean_event_area_neurop_binned_avg(6,2) = L4_mean_mean_event_area_neurop_all(38,1)
L4_mean_mean_event_area_neurop_binned_avg(6,3) = L4_mean_mean_event_area_neurop_all(39,1)
L4_mean_mean_event_area_neurop_binned_avg(6,4) = L4_mean_mean_event_area_neurop_all(40,1)
L4_mean_mean_event_area_neurop_binned_avg(6,5) = mean(L4_mean_mean_event_area_neurop_all(41:42,1))
L4_mean_mean_event_area_neurop_binned_avg(6,6) = NaN

close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L4_mean_mean_event_area_neurop_binned_avg(:,6)
% data2 = L4_mean_mean_event_area_neurop_binned_avg(:,1)
% for k = [6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BSA_vs_BL.stats = ss;
% chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BSA_vs_BL.identifiers = identifiers
% chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BSA_vs_BL.data = data
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L4_mean_mean_event_area_neurop_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L4_mean_mean_event_area_neurop_binned_avg(:,1)
data2 = L4_mean_mean_event_area_neurop_binned_avg(:,2)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin1.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L4_mean_mean_event_area_neurop_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L4_mean_mean_event_area_neurop_binned_avg(:,1)
data2 = L4_mean_mean_event_area_neurop_binned_avg(:,3)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin2.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L4_mean_mean_event_area_neurop_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L4_mean_mean_event_area_neurop_binned_avg(:,1)
data2 = L4_mean_mean_event_area_neurop_binned_avg(:,4)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin3.data =data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L4_mean_mean_event_area_neurop_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L4_mean_mean_event_area_neurop_binned_avg(:,1)
data2 = L4_mean_mean_event_area_neurop_binned_avg(:,5)
for k = [6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L4_mean_mean_event_area_neurop_binned_avg.BL_vs_bin4.data = data
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L4_mean_mean_event_area_neurop_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')






%Same for L2/3

%mean_synchr
param = 2

L23_mean_synchr_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_synchr_binned_avg(1,1) = L23_mean_synchr_all(2,1)
L23_mean_synchr_binned_avg(1,2) = L23_mean_synchr_all(3,1)
L23_mean_synchr_binned_avg(1,3) = NaN
L23_mean_synchr_binned_avg(1,4) = mean(L23_mean_synchr_all(4:5,1))
L23_mean_synchr_binned_avg(1,5) = mean(L23_mean_synchr_all(6:7,1))
L23_mean_synchr_binned_avg(1,6) = NaN

L23_mean_synchr_binned_avg(2,1) = mean(L23_mean_synchr_all(9:11,1))
L23_mean_synchr_binned_avg(2,2) = L23_mean_synchr_all(12,1)
L23_mean_synchr_binned_avg(2,3) = NaN
L23_mean_synchr_binned_avg(2,4) = L23_mean_synchr_all(13,1)
L23_mean_synchr_binned_avg(2,5) = L23_mean_synchr_all(14,1)
L23_mean_synchr_binned_avg(2,6) = NaN

L23_mean_synchr_binned_avg(3,1) = L23_mean_synchr_all(15,1)
L23_mean_synchr_binned_avg(3,2) = L23_mean_synchr_all(16,1)
L23_mean_synchr_binned_avg(3,3) = NaN%
L23_mean_synchr_binned_avg(3,4) = L23_mean_synchr_all(17,1)%
L23_mean_synchr_binned_avg(3,5) = L23_mean_synchr_all(18,1)
L23_mean_synchr_binned_avg(3,6) = NaN

L23_mean_synchr_binned_avg(4,1) = NaN
L23_mean_synchr_binned_avg(4,2) = L23_mean_synchr_all(20,1)
L23_mean_synchr_binned_avg(4,3) = mean(L23_mean_synchr_all(21:22,1))
L23_mean_synchr_binned_avg(4,4) = mean(L23_mean_synchr_all(23:24,1))
L23_mean_synchr_binned_avg(4,5) = L23_mean_synchr_all(25,1)
L23_mean_synchr_binned_avg(4,6) = NaN

L23_mean_synchr_binned_avg(5,1) = mean(L23_mean_synchr_all(27:29,1))
L23_mean_synchr_binned_avg(5,2) = L23_mean_synchr_all(30,1)
L23_mean_synchr_binned_avg(5,3) = mean(L23_mean_synchr_all(31:32,1))
L23_mean_synchr_binned_avg(5,4) = L23_mean_synchr_all(33,1)
L23_mean_synchr_binned_avg(5,5) = mean(L23_mean_synchr_all(34:35,1))
L23_mean_synchr_binned_avg(5,6) = NaN

L23_mean_synchr_binned_avg(6,1) = L23_mean_synchr_all(37,1)
L23_mean_synchr_binned_avg(6,2) = L23_mean_synchr_all(38,1)
L23_mean_synchr_binned_avg(6,3) = NaN
L23_mean_synchr_binned_avg(6,4) = mean(L23_mean_synchr_all(39:40,1))
L23_mean_synchr_binned_avg(6,5) = mean(L23_mean_synchr_all(41:42,1))
L23_mean_synchr_binned_avg(6,6) = NaN

L23_mean_synchr_binned_avg(7,1) = mean(L23_mean_synchr_all(44:46,1))
L23_mean_synchr_binned_avg(7,2) = L23_mean_synchr_all(47,1)
L23_mean_synchr_binned_avg(7,3) = mean(L23_mean_synchr_all(48:49,1))
L23_mean_synchr_binned_avg(7,4) = L23_mean_synchr_all(50,1)
L23_mean_synchr_binned_avg(7,5) = mean(L23_mean_synchr_all(51:54,1))
L23_mean_synchr_binned_avg(7,6) = NaN

L23_mean_synchr_binned_avg(8,1) = L23_mean_synchr_all(56,1)
L23_mean_synchr_binned_avg(8,2) = L23_mean_synchr_all(57,1)
L23_mean_synchr_binned_avg(8,3) = L23_mean_synchr_all(58,1)
L23_mean_synchr_binned_avg(8,4) = mean(L23_mean_synchr_all(59:60,1))
L23_mean_synchr_binned_avg(8,5) = mean(L23_mean_synchr_all(61:62,1))
L23_mean_synchr_binned_avg(8,6) = NaN

L23_mean_synchr_binned_avg(9,1) = L23_mean_synchr_all(63,1)
L23_mean_synchr_binned_avg(9,2) = NaN
L23_mean_synchr_binned_avg(9,3) = L23_mean_synchr_all(64,1)
L23_mean_synchr_binned_avg(9,4) = L23_mean_synchr_all(65,1)
L23_mean_synchr_binned_avg(9,5) = mean(L23_mean_synchr_all(66:68,1))
L23_mean_synchr_binned_avg(9,6) = NaN

L23_mean_synchr_binned_avg(10,1) = L23_mean_synchr_all(69,1)
L23_mean_synchr_binned_avg(10,2) = L23_mean_synchr_all(70,1)
L23_mean_synchr_binned_avg(10,3) = mean(L23_mean_synchr_all(71:72,1))
L23_mean_synchr_binned_avg(10,4) = mean(L23_mean_synchr_all(73:74,1))
L23_mean_synchr_binned_avg(10,5) = mean(L23_mean_synchr_all(75:77,1))
L23_mean_synchr_binned_avg(10,6) = NaN


close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_synchr_binned_avg(:,6)
% data2 = L23_mean_synchr_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_synchr_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_synchr_binned_avg(:,1)
data2 = L23_mean_synchr_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_synchr_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_synchr_binned_avg(:,1)
data2 = L23_mean_synchr_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_synchr_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_synchr_binned_avg(:,1)
data2 = L23_mean_synchr_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_synchr_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_synchr_binned_avg(:,1)
data2 = L23_mean_synchr_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_synchr_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_synchr_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




%mean_DF_cells
param = 3



L23_mean_DF_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_DF_cells_binned_avg(1,1) = L23_mean_DF_cells_all(2,1)
L23_mean_DF_cells_binned_avg(1,2) = L23_mean_DF_cells_all(3,1)
L23_mean_DF_cells_binned_avg(1,3) = NaN
L23_mean_DF_cells_binned_avg(1,4) = mean(L23_mean_DF_cells_all(4:5,1))
L23_mean_DF_cells_binned_avg(1,5) = mean(L23_mean_DF_cells_all(6:7,1))
L23_mean_DF_cells_binned_avg(1,6) = NaN

L23_mean_DF_cells_binned_avg(2,1) = mean(L23_mean_DF_cells_all(9:11,1))
L23_mean_DF_cells_binned_avg(2,2) = L23_mean_DF_cells_all(12,1)
L23_mean_DF_cells_binned_avg(2,3) = NaN
L23_mean_DF_cells_binned_avg(2,4) = L23_mean_DF_cells_all(13,1)
L23_mean_DF_cells_binned_avg(2,5) = L23_mean_DF_cells_all(14,1)
L23_mean_DF_cells_binned_avg(2,6) = NaN

L23_mean_DF_cells_binned_avg(3,1) = L23_mean_DF_cells_all(15,1)
L23_mean_DF_cells_binned_avg(3,2) = L23_mean_DF_cells_all(16,1)
L23_mean_DF_cells_binned_avg(3,3) = NaN%
L23_mean_DF_cells_binned_avg(3,4) = L23_mean_DF_cells_all(17,1)%
L23_mean_DF_cells_binned_avg(3,5) = L23_mean_DF_cells_all(18,1)
L23_mean_DF_cells_binned_avg(3,6) = NaN

L23_mean_DF_cells_binned_avg(4,1) = NaN
L23_mean_DF_cells_binned_avg(4,2) = L23_mean_DF_cells_all(20,1)
L23_mean_DF_cells_binned_avg(4,3) = mean(L23_mean_DF_cells_all(21:22,1))
L23_mean_DF_cells_binned_avg(4,4) = mean(L23_mean_DF_cells_all(23:24,1))
L23_mean_DF_cells_binned_avg(4,5) = L23_mean_DF_cells_all(25,1)
L23_mean_DF_cells_binned_avg(4,6) = NaN

L23_mean_DF_cells_binned_avg(5,1) = mean(L23_mean_DF_cells_all(27:29,1))
L23_mean_DF_cells_binned_avg(5,2) = L23_mean_DF_cells_all(30,1)
L23_mean_DF_cells_binned_avg(5,3) = mean(L23_mean_DF_cells_all(31:32,1))
L23_mean_DF_cells_binned_avg(5,4) = L23_mean_DF_cells_all(33,1)
L23_mean_DF_cells_binned_avg(5,5) = mean(L23_mean_DF_cells_all(34:35,1))
L23_mean_DF_cells_binned_avg(5,6) = NaN

L23_mean_DF_cells_binned_avg(6,1) = L23_mean_DF_cells_all(37,1)
L23_mean_DF_cells_binned_avg(6,2) = L23_mean_DF_cells_all(38,1)
L23_mean_DF_cells_binned_avg(6,3) = NaN
L23_mean_DF_cells_binned_avg(6,4) = mean(L23_mean_DF_cells_all(39:40,1))
L23_mean_DF_cells_binned_avg(6,5) = mean(L23_mean_DF_cells_all(41:42,1))
L23_mean_DF_cells_binned_avg(6,6) = NaN

L23_mean_DF_cells_binned_avg(7,1) = mean(L23_mean_DF_cells_all(44:46,1))
L23_mean_DF_cells_binned_avg(7,2) = L23_mean_DF_cells_all(47,1)
L23_mean_DF_cells_binned_avg(7,3) = mean(L23_mean_DF_cells_all(48:49,1))
L23_mean_DF_cells_binned_avg(7,4) = L23_mean_DF_cells_all(50,1)
L23_mean_DF_cells_binned_avg(7,5) = mean(L23_mean_DF_cells_all(51:54,1))
L23_mean_DF_cells_binned_avg(7,6) = NaN

L23_mean_DF_cells_binned_avg(8,1) = L23_mean_DF_cells_all(56,1)
L23_mean_DF_cells_binned_avg(8,2) = L23_mean_DF_cells_all(57,1)
L23_mean_DF_cells_binned_avg(8,3) = L23_mean_DF_cells_all(58,1)
L23_mean_DF_cells_binned_avg(8,4) = mean(L23_mean_DF_cells_all(59:60,1))
L23_mean_DF_cells_binned_avg(8,5) = mean(L23_mean_DF_cells_all(61:62,1))
L23_mean_DF_cells_binned_avg(8,6) = NaN

L23_mean_DF_cells_binned_avg(9,1) = L23_mean_DF_cells_all(63,1)
L23_mean_DF_cells_binned_avg(9,2) = NaN
L23_mean_DF_cells_binned_avg(9,3) = L23_mean_DF_cells_all(64,1)
L23_mean_DF_cells_binned_avg(9,4) = L23_mean_DF_cells_all(65,1)
L23_mean_DF_cells_binned_avg(9,5) = mean(L23_mean_DF_cells_all(66:68,1))
L23_mean_DF_cells_binned_avg(9,6) = NaN

L23_mean_DF_cells_binned_avg(10,1) = L23_mean_DF_cells_all(69,1)
L23_mean_DF_cells_binned_avg(10,2) = L23_mean_DF_cells_all(70,1)
L23_mean_DF_cells_binned_avg(10,3) = mean(L23_mean_DF_cells_all(71:72,1))
L23_mean_DF_cells_binned_avg(10,4) = mean(L23_mean_DF_cells_all(73:74,1))
L23_mean_DF_cells_binned_avg(10,5) = mean(L23_mean_DF_cells_all(75:77,1))
L23_mean_DF_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_DF_cells_binned_avg(:,6)
% data2 = L23_mean_DF_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_DF_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_DF_cells_binned_avg(:,1)
data2 = L23_mean_DF_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_DF_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_DF_cells_binned_avg(:,1)
data2 = L23_mean_DF_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_DF_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_DF_cells_binned_avg(:,1)
data2 = L23_mean_DF_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_DF_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_DF_cells_binned_avg(:,1)
data2 = L23_mean_DF_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_DF_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 4
%mean_evsps_cells


L23_mean_evsps_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_evsps_cells_binned_avg(1,1) = L23_mean_evsps_cells_all(2,1)
L23_mean_evsps_cells_binned_avg(1,2) = L23_mean_evsps_cells_all(3,1)
L23_mean_evsps_cells_binned_avg(1,3) = NaN
L23_mean_evsps_cells_binned_avg(1,4) = mean(L23_mean_evsps_cells_all(4:5,1))
L23_mean_evsps_cells_binned_avg(1,5) = mean(L23_mean_evsps_cells_all(6:7,1))
L23_mean_evsps_cells_binned_avg(1,6) = NaN

L23_mean_evsps_cells_binned_avg(2,1) = mean(L23_mean_evsps_cells_all(9:11,1))
L23_mean_evsps_cells_binned_avg(2,2) = L23_mean_evsps_cells_all(12,1)
L23_mean_evsps_cells_binned_avg(2,3) = NaN
L23_mean_evsps_cells_binned_avg(2,4) = L23_mean_evsps_cells_all(13,1)
L23_mean_evsps_cells_binned_avg(2,5) = L23_mean_evsps_cells_all(14,1)
L23_mean_evsps_cells_binned_avg(2,6) = NaN

L23_mean_evsps_cells_binned_avg(3,1) = L23_mean_evsps_cells_all(15,1)
L23_mean_evsps_cells_binned_avg(3,2) = L23_mean_evsps_cells_all(16,1)
L23_mean_evsps_cells_binned_avg(3,3) = NaN%
L23_mean_evsps_cells_binned_avg(3,4) = L23_mean_evsps_cells_all(17,1)%
L23_mean_evsps_cells_binned_avg(3,5) = L23_mean_evsps_cells_all(18,1)
L23_mean_evsps_cells_binned_avg(3,6) = NaN

L23_mean_evsps_cells_binned_avg(4,1) = NaN
L23_mean_evsps_cells_binned_avg(4,2) = L23_mean_evsps_cells_all(20,1)
L23_mean_evsps_cells_binned_avg(4,3) = mean(L23_mean_evsps_cells_all(21:22,1))
L23_mean_evsps_cells_binned_avg(4,4) = mean(L23_mean_evsps_cells_all(23:24,1))
L23_mean_evsps_cells_binned_avg(4,5) = L23_mean_evsps_cells_all(25,1)
L23_mean_evsps_cells_binned_avg(4,6) = NaN

L23_mean_evsps_cells_binned_avg(5,1) = mean(L23_mean_evsps_cells_all(27:29,1))
L23_mean_evsps_cells_binned_avg(5,2) = L23_mean_evsps_cells_all(30,1)
L23_mean_evsps_cells_binned_avg(5,3) = mean(L23_mean_evsps_cells_all(31:32,1))
L23_mean_evsps_cells_binned_avg(5,4) = L23_mean_evsps_cells_all(33,1)
L23_mean_evsps_cells_binned_avg(5,5) = mean(L23_mean_evsps_cells_all(34:35,1))
L23_mean_evsps_cells_binned_avg(5,6) = NaN

L23_mean_evsps_cells_binned_avg(6,1) = L23_mean_evsps_cells_all(37,1)
L23_mean_evsps_cells_binned_avg(6,2) = L23_mean_evsps_cells_all(38,1)
L23_mean_evsps_cells_binned_avg(6,3) = NaN
L23_mean_evsps_cells_binned_avg(6,4) = mean(L23_mean_evsps_cells_all(39:40,1))
L23_mean_evsps_cells_binned_avg(6,5) = mean(L23_mean_evsps_cells_all(41:42,1))
L23_mean_evsps_cells_binned_avg(6,6) = NaN

L23_mean_evsps_cells_binned_avg(7,1) = mean(L23_mean_evsps_cells_all(44:46,1))
L23_mean_evsps_cells_binned_avg(7,2) = L23_mean_evsps_cells_all(47,1)
L23_mean_evsps_cells_binned_avg(7,3) = mean(L23_mean_evsps_cells_all(48:49,1))
L23_mean_evsps_cells_binned_avg(7,4) = L23_mean_evsps_cells_all(50,1)
L23_mean_evsps_cells_binned_avg(7,5) = mean(L23_mean_evsps_cells_all(51:54,1))
L23_mean_evsps_cells_binned_avg(7,6) = NaN

L23_mean_evsps_cells_binned_avg(8,1) = L23_mean_evsps_cells_all(56,1)
L23_mean_evsps_cells_binned_avg(8,2) = L23_mean_evsps_cells_all(57,1)
L23_mean_evsps_cells_binned_avg(8,3) = L23_mean_evsps_cells_all(58,1)
L23_mean_evsps_cells_binned_avg(8,4) = mean(L23_mean_evsps_cells_all(59:60,1))
L23_mean_evsps_cells_binned_avg(8,5) = mean(L23_mean_evsps_cells_all(61:62,1))
L23_mean_evsps_cells_binned_avg(8,6) = NaN

L23_mean_evsps_cells_binned_avg(9,1) = L23_mean_evsps_cells_all(63,1)
L23_mean_evsps_cells_binned_avg(9,2) = NaN
L23_mean_evsps_cells_binned_avg(9,3) = L23_mean_evsps_cells_all(64,1)
L23_mean_evsps_cells_binned_avg(9,4) = L23_mean_evsps_cells_all(65,1)
L23_mean_evsps_cells_binned_avg(9,5) = mean(L23_mean_evsps_cells_all(66:68,1))
L23_mean_evsps_cells_binned_avg(9,6) = NaN

L23_mean_evsps_cells_binned_avg(10,1) = L23_mean_evsps_cells_all(69,1)
L23_mean_evsps_cells_binned_avg(10,2) = L23_mean_evsps_cells_all(70,1)
L23_mean_evsps_cells_binned_avg(10,3) = mean(L23_mean_evsps_cells_all(71:72,1))
L23_mean_evsps_cells_binned_avg(10,4) = mean(L23_mean_evsps_cells_all(73:74,1))
L23_mean_evsps_cells_binned_avg(10,5) = mean(L23_mean_evsps_cells_all(75:77,1))
L23_mean_evsps_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_evsps_cells_binned_avg(:,6)
% data2 = L23_mean_evsps_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_evsps_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_evsps_cells_binned_avg(:,1)
data2 = L23_mean_evsps_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_evsps_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_evsps_cells_binned_avg(:,1)
data2 = L23_mean_evsps_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_evsps_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_evsps_cells_binned_avg(:,1)
data2 = L23_mean_evsps_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_evsps_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_evsps_cells_binned_avg(:,1)
data2 = L23_mean_evsps_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_evsps_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')






%mean_length_cells
param = 5


L23_mean_length_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_length_cells_binned_avg(1,1) = L23_mean_length_cells_all(2,1)
L23_mean_length_cells_binned_avg(1,2) = L23_mean_length_cells_all(3,1)
L23_mean_length_cells_binned_avg(1,3) = NaN
L23_mean_length_cells_binned_avg(1,4) = mean(L23_mean_length_cells_all(4:5,1))
L23_mean_length_cells_binned_avg(1,5) = mean(L23_mean_length_cells_all(6:7,1))
L23_mean_length_cells_binned_avg(1,6) = NaN

L23_mean_length_cells_binned_avg(2,1) = mean(L23_mean_length_cells_all(9:11,1))
L23_mean_length_cells_binned_avg(2,2) = L23_mean_length_cells_all(12,1)
L23_mean_length_cells_binned_avg(2,3) = NaN
L23_mean_length_cells_binned_avg(2,4) = L23_mean_length_cells_all(13,1)
L23_mean_length_cells_binned_avg(2,5) = L23_mean_length_cells_all(14,1)
L23_mean_length_cells_binned_avg(2,6) = NaN

L23_mean_length_cells_binned_avg(3,1) = L23_mean_length_cells_all(15,1)
L23_mean_length_cells_binned_avg(3,2) = L23_mean_length_cells_all(16,1)
L23_mean_length_cells_binned_avg(3,3) = NaN%
L23_mean_length_cells_binned_avg(3,4) = L23_mean_length_cells_all(17,1)%
L23_mean_length_cells_binned_avg(3,5) = L23_mean_length_cells_all(18,1)
L23_mean_length_cells_binned_avg(3,6) = NaN

L23_mean_length_cells_binned_avg(4,1) = NaN
L23_mean_length_cells_binned_avg(4,2) = L23_mean_length_cells_all(20,1)
L23_mean_length_cells_binned_avg(4,3) = mean(L23_mean_length_cells_all(21:22,1))
L23_mean_length_cells_binned_avg(4,4) = mean(L23_mean_length_cells_all(23:24,1))
L23_mean_length_cells_binned_avg(4,5) = L23_mean_length_cells_all(25,1)
L23_mean_length_cells_binned_avg(4,6) = NaN

L23_mean_length_cells_binned_avg(5,1) = mean(L23_mean_length_cells_all(27:29,1))
L23_mean_length_cells_binned_avg(5,2) = L23_mean_length_cells_all(30,1)
L23_mean_length_cells_binned_avg(5,3) = mean(L23_mean_length_cells_all(31:32,1))
L23_mean_length_cells_binned_avg(5,4) = L23_mean_length_cells_all(33,1)
L23_mean_length_cells_binned_avg(5,5) = mean(L23_mean_length_cells_all(34:35,1))
L23_mean_length_cells_binned_avg(5,6) = NaN

L23_mean_length_cells_binned_avg(6,1) = L23_mean_length_cells_all(37,1)
L23_mean_length_cells_binned_avg(6,2) = L23_mean_length_cells_all(38,1)
L23_mean_length_cells_binned_avg(6,3) = NaN
L23_mean_length_cells_binned_avg(6,4) = mean(L23_mean_length_cells_all(39:40,1))
L23_mean_length_cells_binned_avg(6,5) = mean(L23_mean_length_cells_all(41:42,1))
L23_mean_length_cells_binned_avg(6,6) = NaN

L23_mean_length_cells_binned_avg(7,1) = mean(L23_mean_length_cells_all(44:46,1))
L23_mean_length_cells_binned_avg(7,2) = L23_mean_length_cells_all(47,1)
L23_mean_length_cells_binned_avg(7,3) = mean(L23_mean_length_cells_all(48:49,1))
L23_mean_length_cells_binned_avg(7,4) = L23_mean_length_cells_all(50,1)
L23_mean_length_cells_binned_avg(7,5) = mean(L23_mean_length_cells_all(51:54,1))
L23_mean_length_cells_binned_avg(7,6) = NaN

L23_mean_length_cells_binned_avg(8,1) = L23_mean_length_cells_all(56,1)
L23_mean_length_cells_binned_avg(8,2) = L23_mean_length_cells_all(57,1)
L23_mean_length_cells_binned_avg(8,3) = L23_mean_length_cells_all(58,1)
L23_mean_length_cells_binned_avg(8,4) = mean(L23_mean_length_cells_all(59:60,1))
L23_mean_length_cells_binned_avg(8,5) = mean(L23_mean_length_cells_all(61:62,1))
L23_mean_length_cells_binned_avg(8,6) = NaN

L23_mean_length_cells_binned_avg(9,1) = L23_mean_length_cells_all(63,1)
L23_mean_length_cells_binned_avg(9,2) = NaN
L23_mean_length_cells_binned_avg(9,3) = L23_mean_length_cells_all(64,1)
L23_mean_length_cells_binned_avg(9,4) = L23_mean_length_cells_all(65,1)
L23_mean_length_cells_binned_avg(9,5) = mean(L23_mean_length_cells_all(66:68,1))
L23_mean_length_cells_binned_avg(9,6) = NaN

L23_mean_length_cells_binned_avg(10,1) = L23_mean_length_cells_all(69,1)
L23_mean_length_cells_binned_avg(10,2) = L23_mean_length_cells_all(70,1)
L23_mean_length_cells_binned_avg(10,3) = mean(L23_mean_length_cells_all(71:72,1))
L23_mean_length_cells_binned_avg(10,4) = mean(L23_mean_length_cells_all(73:74,1))
L23_mean_length_cells_binned_avg(10,5) = mean(L23_mean_length_cells_all(75:77,1))
L23_mean_length_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_length_cells_binned_avg(:,6)
% data2 = L23_mean_length_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_length_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_length_cells_binned_avg(:,1)
data2 = L23_mean_length_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_length_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_length_cells_binned_avg(:,1)
data2 = L23_mean_length_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_length_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_length_cells_binned_avg(:,1)
data2 = L23_mean_length_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_length_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_length_cells_binned_avg(:,1)
data2 = L23_mean_length_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_length_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')



%mean_event_amplitude_cells
param = 6


L23_mean_amplitude_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_amplitude_cells_binned_avg(1,1) = L23_mean_amplitude_cells_all(2,1)
L23_mean_amplitude_cells_binned_avg(1,2) = L23_mean_amplitude_cells_all(3,1)
L23_mean_amplitude_cells_binned_avg(1,3) = NaN
L23_mean_amplitude_cells_binned_avg(1,4) = mean(L23_mean_amplitude_cells_all(4:5,1))
L23_mean_amplitude_cells_binned_avg(1,5) = mean(L23_mean_amplitude_cells_all(6:7,1))
L23_mean_amplitude_cells_binned_avg(1,6) = NaN

L23_mean_amplitude_cells_binned_avg(2,1) = mean(L23_mean_amplitude_cells_all(9:11,1))
L23_mean_amplitude_cells_binned_avg(2,2) = L23_mean_amplitude_cells_all(12,1)
L23_mean_amplitude_cells_binned_avg(2,3) = NaN
L23_mean_amplitude_cells_binned_avg(2,4) = L23_mean_amplitude_cells_all(13,1)
L23_mean_amplitude_cells_binned_avg(2,5) = L23_mean_amplitude_cells_all(14,1)
L23_mean_amplitude_cells_binned_avg(2,6) = NaN

L23_mean_amplitude_cells_binned_avg(3,1) = L23_mean_amplitude_cells_all(15,1)
L23_mean_amplitude_cells_binned_avg(3,2) = L23_mean_amplitude_cells_all(16,1)
L23_mean_amplitude_cells_binned_avg(3,3) = NaN%
L23_mean_amplitude_cells_binned_avg(3,4) = L23_mean_amplitude_cells_all(17,1)%
L23_mean_amplitude_cells_binned_avg(3,5) = L23_mean_amplitude_cells_all(18,1)
L23_mean_amplitude_cells_binned_avg(3,6) = NaN

L23_mean_amplitude_cells_binned_avg(4,1) = NaN
L23_mean_amplitude_cells_binned_avg(4,2) = L23_mean_amplitude_cells_all(20,1)
L23_mean_amplitude_cells_binned_avg(4,3) = mean(L23_mean_amplitude_cells_all(21:22,1))
L23_mean_amplitude_cells_binned_avg(4,4) = mean(L23_mean_amplitude_cells_all(23:24,1))
L23_mean_amplitude_cells_binned_avg(4,5) = L23_mean_amplitude_cells_all(25,1)
L23_mean_amplitude_cells_binned_avg(4,6) = NaN

L23_mean_amplitude_cells_binned_avg(5,1) = mean(L23_mean_amplitude_cells_all(27:29,1))
L23_mean_amplitude_cells_binned_avg(5,2) = L23_mean_amplitude_cells_all(30,1)
L23_mean_amplitude_cells_binned_avg(5,3) = mean(L23_mean_amplitude_cells_all(31:32,1))
L23_mean_amplitude_cells_binned_avg(5,4) = L23_mean_amplitude_cells_all(33,1)
L23_mean_amplitude_cells_binned_avg(5,5) = mean(L23_mean_amplitude_cells_all(34:35,1))
L23_mean_amplitude_cells_binned_avg(5,6) = NaN

L23_mean_amplitude_cells_binned_avg(6,1) = L23_mean_amplitude_cells_all(37,1)
L23_mean_amplitude_cells_binned_avg(6,2) = L23_mean_amplitude_cells_all(38,1)
L23_mean_amplitude_cells_binned_avg(6,3) = NaN
L23_mean_amplitude_cells_binned_avg(6,4) = mean(L23_mean_amplitude_cells_all(39:40,1))
L23_mean_amplitude_cells_binned_avg(6,5) = mean(L23_mean_amplitude_cells_all(41:42,1))
L23_mean_amplitude_cells_binned_avg(6,6) = NaN

L23_mean_amplitude_cells_binned_avg(7,1) = mean(L23_mean_amplitude_cells_all(44:46,1))
L23_mean_amplitude_cells_binned_avg(7,2) = L23_mean_amplitude_cells_all(47,1)
L23_mean_amplitude_cells_binned_avg(7,3) = mean(L23_mean_amplitude_cells_all(48:49,1))
L23_mean_amplitude_cells_binned_avg(7,4) = L23_mean_amplitude_cells_all(50,1)
L23_mean_amplitude_cells_binned_avg(7,5) = mean(L23_mean_amplitude_cells_all(51:54,1))
L23_mean_amplitude_cells_binned_avg(7,6) = NaN

L23_mean_amplitude_cells_binned_avg(8,1) = L23_mean_amplitude_cells_all(56,1)
L23_mean_amplitude_cells_binned_avg(8,2) = L23_mean_amplitude_cells_all(57,1)
L23_mean_amplitude_cells_binned_avg(8,3) = L23_mean_amplitude_cells_all(58,1)
L23_mean_amplitude_cells_binned_avg(8,4) = mean(L23_mean_amplitude_cells_all(59:60,1))
L23_mean_amplitude_cells_binned_avg(8,5) = mean(L23_mean_amplitude_cells_all(61:62,1))
L23_mean_amplitude_cells_binned_avg(8,6) = NaN

L23_mean_amplitude_cells_binned_avg(9,1) = L23_mean_amplitude_cells_all(63,1)
L23_mean_amplitude_cells_binned_avg(9,2) = NaN
L23_mean_amplitude_cells_binned_avg(9,3) = L23_mean_amplitude_cells_all(64,1)
L23_mean_amplitude_cells_binned_avg(9,4) = L23_mean_amplitude_cells_all(65,1)
L23_mean_amplitude_cells_binned_avg(9,5) = mean(L23_mean_amplitude_cells_all(66:68,1))
L23_mean_amplitude_cells_binned_avg(9,6) = NaN

L23_mean_amplitude_cells_binned_avg(10,1) = L23_mean_amplitude_cells_all(69,1)
L23_mean_amplitude_cells_binned_avg(10,2) = L23_mean_amplitude_cells_all(70,1)
L23_mean_amplitude_cells_binned_avg(10,3) = mean(L23_mean_amplitude_cells_all(71:72,1))
L23_mean_amplitude_cells_binned_avg(10,4) = mean(L23_mean_amplitude_cells_all(73:74,1))
L23_mean_amplitude_cells_binned_avg(10,5) = mean(L23_mean_amplitude_cells_all(75:77,1))
L23_mean_amplitude_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_amplitude_cells_binned_avg(:,6)
% data2 = L23_mean_amplitude_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_amplitude_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_amplitude_cells_binned_avg(:,1)
data2 = L23_mean_amplitude_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_amplitude_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_amplitude_cells_binned_avg(:,1)
data2 = L23_mean_amplitude_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_amplitude_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_amplitude_cells_binned_avg(:,1)
data2 = L23_mean_amplitude_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_amplitude_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_amplitude_cells_binned_avg(:,1)
data2 = L23_mean_amplitude_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_amplitude_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')


%mean_nodes_p_clus_cells
param = 10


L23_mean_amplitude_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_nodes_cells_binned_avg(1,1) = L23_mean_amplitude_cells_all(2,1)
L23_mean_nodes_cells_binned_avg(1,2) = L23_mean_amplitude_cells_all(3,1)
L23_mean_nodes_cells_binned_avg(1,3) = NaN
L23_mean_nodes_cells_binned_avg(1,4) = mean(L23_mean_amplitude_cells_all(4:5,1))
L23_mean_nodes_cells_binned_avg(1,5) = mean(L23_mean_amplitude_cells_all(6:7,1))
L23_mean_nodes_cells_binned_avg(1,6) = NaN

L23_mean_nodes_cells_binned_avg(2,1) = mean(L23_mean_amplitude_cells_all(9:11,1))
L23_mean_nodes_cells_binned_avg(2,2) = L23_mean_amplitude_cells_all(12,1)
L23_mean_nodes_cells_binned_avg(2,3) = NaN
L23_mean_nodes_cells_binned_avg(2,4) = L23_mean_amplitude_cells_all(13,1)
L23_mean_nodes_cells_binned_avg(2,5) = L23_mean_amplitude_cells_all(14,1)
L23_mean_nodes_cells_binned_avg(2,6) = NaN

L23_mean_nodes_cells_binned_avg(3,1) = L23_mean_amplitude_cells_all(15,1)
L23_mean_nodes_cells_binned_avg(3,2) = L23_mean_amplitude_cells_all(16,1)
L23_mean_nodes_cells_binned_avg(3,3) = NaN%
L23_mean_nodes_cells_binned_avg(3,4) = L23_mean_amplitude_cells_all(17,1)%
L23_mean_nodes_cells_binned_avg(3,5) = L23_mean_amplitude_cells_all(18,1)
L23_mean_nodes_cells_binned_avg(3,6) = NaN

L23_mean_nodes_cells_binned_avg(4,1) = NaN
L23_mean_nodes_cells_binned_avg(4,2) = L23_mean_amplitude_cells_all(20,1)
L23_mean_nodes_cells_binned_avg(4,3) = mean(L23_mean_amplitude_cells_all(21:22,1))
L23_mean_nodes_cells_binned_avg(4,4) = mean(L23_mean_amplitude_cells_all(23:24,1))
L23_mean_nodes_cells_binned_avg(4,5) = L23_mean_amplitude_cells_all(25,1)
L23_mean_nodes_cells_binned_avg(4,6) = NaN

L23_mean_nodes_cells_binned_avg(5,1) = mean(L23_mean_amplitude_cells_all(27:29,1))
L23_mean_nodes_cells_binned_avg(5,2) = L23_mean_amplitude_cells_all(30,1)
L23_mean_nodes_cells_binned_avg(5,3) = mean(L23_mean_amplitude_cells_all(31:32,1))
L23_mean_nodes_cells_binned_avg(5,4) = L23_mean_amplitude_cells_all(33,1)
L23_mean_nodes_cells_binned_avg(5,5) = mean(L23_mean_amplitude_cells_all(34:35,1))
L23_mean_nodes_cells_binned_avg(5,6) = NaN

L23_mean_nodes_cells_binned_avg(6,1) = L23_mean_amplitude_cells_all(37,1)
L23_mean_nodes_cells_binned_avg(6,2) = L23_mean_amplitude_cells_all(38,1)
L23_mean_nodes_cells_binned_avg(6,3) = NaN
L23_mean_nodes_cells_binned_avg(6,4) = mean(L23_mean_amplitude_cells_all(39:40,1))
L23_mean_nodes_cells_binned_avg(6,5) = mean(L23_mean_amplitude_cells_all(41:42,1))
L23_mean_nodes_cells_binned_avg(6,6) = NaN

L23_mean_nodes_cells_binned_avg(7,1) = mean(L23_mean_amplitude_cells_all(44:46,1))
L23_mean_nodes_cells_binned_avg(7,2) = L23_mean_amplitude_cells_all(47,1)
L23_mean_nodes_cells_binned_avg(7,3) = mean(L23_mean_amplitude_cells_all(48:49,1))
L23_mean_nodes_cells_binned_avg(7,4) = L23_mean_amplitude_cells_all(50,1)
L23_mean_nodes_cells_binned_avg(7,5) = mean(L23_mean_amplitude_cells_all(51:54,1))
L23_mean_nodes_cells_binned_avg(7,6) = NaN

L23_mean_nodes_cells_binned_avg(8,1) = L23_mean_amplitude_cells_all(56,1)
L23_mean_nodes_cells_binned_avg(8,2) = L23_mean_amplitude_cells_all(57,1)
L23_mean_nodes_cells_binned_avg(8,3) = L23_mean_amplitude_cells_all(58,1)
L23_mean_nodes_cells_binned_avg(8,4) = mean(L23_mean_amplitude_cells_all(59:60,1))
L23_mean_nodes_cells_binned_avg(8,5) = mean(L23_mean_amplitude_cells_all(61:62,1))
L23_mean_nodes_cells_binned_avg(8,6) = NaN

L23_mean_nodes_cells_binned_avg(9,1) = L23_mean_amplitude_cells_all(63,1)
L23_mean_nodes_cells_binned_avg(9,2) = NaN
L23_mean_nodes_cells_binned_avg(9,3) = L23_mean_amplitude_cells_all(64,1)
L23_mean_nodes_cells_binned_avg(9,4) = L23_mean_amplitude_cells_all(65,1)
L23_mean_nodes_cells_binned_avg(9,5) = mean(L23_mean_amplitude_cells_all(66:68,1))
L23_mean_nodes_cells_binned_avg(9,6) = NaN

L23_mean_nodes_cells_binned_avg(10,1) = L23_mean_amplitude_cells_all(69,1)
L23_mean_nodes_cells_binned_avg(10,2) = L23_mean_amplitude_cells_all(70,1)
L23_mean_nodes_cells_binned_avg(10,3) = mean(L23_mean_amplitude_cells_all(71:72,1))
L23_mean_nodes_cells_binned_avg(10,4) = mean(L23_mean_amplitude_cells_all(73:74,1))
L23_mean_nodes_cells_binned_avg(10,5) = mean(L23_mean_amplitude_cells_all(75:77,1))
L23_mean_nodes_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_nodes_cells_binned_avg(:,6)
% data2 = L23_mean_nodes_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_nodes_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_nodes_cells_binned_avg(:,1)
data2 = L23_mean_nodes_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_nodes_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_nodes_cells_binned_avg(:,1)
data2 = L23_mean_nodes_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_nodes_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_nodes_cells_binned_avg(:,1)
data2 = L23_mean_nodes_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_nodes_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_nodes_cells_binned_avg(:,1)
data2 = L23_mean_nodes_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_nodes_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 8


L23_mean_amplitude_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_overlap_index_binned_avg(1,1) = L23_mean_amplitude_cells_all(2,1)
L23_mean_overlap_index_binned_avg(1,2) = L23_mean_amplitude_cells_all(3,1)
L23_mean_overlap_index_binned_avg(1,3) = NaN
L23_mean_overlap_index_binned_avg(1,4) = mean(L23_mean_amplitude_cells_all(4:5,1))
L23_mean_overlap_index_binned_avg(1,5) = mean(L23_mean_amplitude_cells_all(6:7,1))
L23_mean_overlap_index_binned_avg(1,6) = NaN

L23_mean_overlap_index_binned_avg(2,1) = mean(L23_mean_amplitude_cells_all(9:11,1))
L23_mean_overlap_index_binned_avg(2,2) = L23_mean_amplitude_cells_all(12,1)
L23_mean_overlap_index_binned_avg(2,3) = NaN
L23_mean_overlap_index_binned_avg(2,4) = L23_mean_amplitude_cells_all(13,1)
L23_mean_overlap_index_binned_avg(2,5) = L23_mean_amplitude_cells_all(14,1)
L23_mean_overlap_index_binned_avg(2,6) = NaN

L23_mean_overlap_index_binned_avg(3,1) = L23_mean_amplitude_cells_all(15,1)
L23_mean_overlap_index_binned_avg(3,2) = L23_mean_amplitude_cells_all(16,1)
L23_mean_overlap_index_binned_avg(3,3) = NaN%
L23_mean_overlap_index_binned_avg(3,4) = L23_mean_amplitude_cells_all(17,1)%
L23_mean_overlap_index_binned_avg(3,5) = L23_mean_amplitude_cells_all(18,1)
L23_mean_overlap_index_binned_avg(3,6) = NaN

L23_mean_overlap_index_binned_avg(4,1) = NaN
L23_mean_overlap_index_binned_avg(4,2) = L23_mean_amplitude_cells_all(20,1)
L23_mean_overlap_index_binned_avg(4,3) = mean(L23_mean_amplitude_cells_all(21:22,1))
L23_mean_overlap_index_binned_avg(4,4) = mean(L23_mean_amplitude_cells_all(23:24,1))
L23_mean_overlap_index_binned_avg(4,5) = L23_mean_amplitude_cells_all(25,1)
L23_mean_overlap_index_binned_avg(4,6) = NaN

L23_mean_overlap_index_binned_avg(5,1) = mean(L23_mean_amplitude_cells_all(27:29,1))
L23_mean_overlap_index_binned_avg(5,2) = L23_mean_amplitude_cells_all(30,1)
L23_mean_overlap_index_binned_avg(5,3) = mean(L23_mean_amplitude_cells_all(31:32,1))
L23_mean_overlap_index_binned_avg(5,4) = L23_mean_amplitude_cells_all(33,1)
L23_mean_overlap_index_binned_avg(5,5) = mean(L23_mean_amplitude_cells_all(34:35,1))
L23_mean_overlap_index_binned_avg(5,6) = NaN

L23_mean_overlap_index_binned_avg(6,1) = L23_mean_amplitude_cells_all(37,1)
L23_mean_overlap_index_binned_avg(6,2) = L23_mean_amplitude_cells_all(38,1)
L23_mean_overlap_index_binned_avg(6,3) = NaN
L23_mean_overlap_index_binned_avg(6,4) = mean(L23_mean_amplitude_cells_all(39:40,1))
L23_mean_overlap_index_binned_avg(6,5) = mean(L23_mean_amplitude_cells_all(41:42,1))
L23_mean_overlap_index_binned_avg(6,6) = NaN

L23_mean_overlap_index_binned_avg(7,1) = mean(L23_mean_amplitude_cells_all(44:46,1))
L23_mean_overlap_index_binned_avg(7,2) = L23_mean_amplitude_cells_all(47,1)
L23_mean_overlap_index_binned_avg(7,3) = mean(L23_mean_amplitude_cells_all(48:49,1))
L23_mean_overlap_index_binned_avg(7,4) = L23_mean_amplitude_cells_all(50,1)
L23_mean_overlap_index_binned_avg(7,5) = mean(L23_mean_amplitude_cells_all(51:54,1))
L23_mean_overlap_index_binned_avg(7,6) = NaN

L23_mean_overlap_index_binned_avg(8,1) = L23_mean_amplitude_cells_all(56,1)
L23_mean_overlap_index_binned_avg(8,2) = L23_mean_amplitude_cells_all(57,1)
L23_mean_overlap_index_binned_avg(8,3) = L23_mean_amplitude_cells_all(58,1)
L23_mean_overlap_index_binned_avg(8,4) = mean(L23_mean_amplitude_cells_all(59:60,1))
L23_mean_overlap_index_binned_avg(8,5) = mean(L23_mean_amplitude_cells_all(61:62,1))
L23_mean_overlap_index_binned_avg(8,6) = NaN

L23_mean_overlap_index_binned_avg(9,1) = L23_mean_amplitude_cells_all(63,1)
L23_mean_overlap_index_binned_avg(9,2) = NaN
L23_mean_overlap_index_binned_avg(9,3) = L23_mean_amplitude_cells_all(64,1)
L23_mean_overlap_index_binned_avg(9,4) = L23_mean_amplitude_cells_all(65,1)
L23_mean_overlap_index_binned_avg(9,5) = mean(L23_mean_amplitude_cells_all(66:68,1))
L23_mean_overlap_index_binned_avg(9,6) = NaN

L23_mean_overlap_index_binned_avg(10,1) = L23_mean_amplitude_cells_all(69,1)
L23_mean_overlap_index_binned_avg(10,2) = L23_mean_amplitude_cells_all(70,1)
L23_mean_overlap_index_binned_avg(10,3) = mean(L23_mean_amplitude_cells_all(71:72,1))
L23_mean_overlap_index_binned_avg(10,4) = mean(L23_mean_amplitude_cells_all(73:74,1))
L23_mean_overlap_index_binned_avg(10,5) = mean(L23_mean_amplitude_cells_all(75:77,1))
L23_mean_overlap_index_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_overlap_index_binned_avg(:,6)
% data2 = L23_mean_overlap_index_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_overlap_index_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_overlap_index_binned_avg(:,1)
data2 = L23_mean_overlap_index_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_overlap_index_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_overlap_index_binned_avg(:,1)
data2 = L23_mean_overlap_index_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_overlap_index_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_overlap_index_binned_avg(:,1)
data2 = L23_mean_overlap_index_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_overlap_index_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_overlap_index_binned_avg(:,1)
data2 = L23_mean_overlap_index_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_overlap_index_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')


% 
%mean_clusters_per_area
param = 9


L23_mean_amplitude_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_clusters_p_area_binned_avg(1,1) = L23_mean_amplitude_cells_all(2,1)
L23_mean_clusters_p_area_binned_avg(1,2) = L23_mean_amplitude_cells_all(3,1)
L23_mean_clusters_p_area_binned_avg(1,3) = NaN
L23_mean_clusters_p_area_binned_avg(1,4) = mean(L23_mean_amplitude_cells_all(4:5,1))
L23_mean_clusters_p_area_binned_avg(1,5) = mean(L23_mean_amplitude_cells_all(6:7,1))
L23_mean_clusters_p_area_binned_avg(1,6) = NaN

L23_mean_clusters_p_area_binned_avg(2,1) = mean(L23_mean_amplitude_cells_all(9:11,1))
L23_mean_clusters_p_area_binned_avg(2,2) = L23_mean_amplitude_cells_all(12,1)
L23_mean_clusters_p_area_binned_avg(2,3) = NaN
L23_mean_clusters_p_area_binned_avg(2,4) = L23_mean_amplitude_cells_all(13,1)
L23_mean_clusters_p_area_binned_avg(2,5) = L23_mean_amplitude_cells_all(14,1)
L23_mean_clusters_p_area_binned_avg(2,6) = NaN

L23_mean_clusters_p_area_binned_avg(3,1) = L23_mean_amplitude_cells_all(15,1)
L23_mean_clusters_p_area_binned_avg(3,2) = L23_mean_amplitude_cells_all(16,1)
L23_mean_clusters_p_area_binned_avg(3,3) = NaN%
L23_mean_clusters_p_area_binned_avg(3,4) = L23_mean_amplitude_cells_all(17,1)%
L23_mean_clusters_p_area_binned_avg(3,5) = L23_mean_amplitude_cells_all(18,1)
L23_mean_clusters_p_area_binned_avg(3,6) = NaN

L23_mean_clusters_p_area_binned_avg(4,1) = NaN
L23_mean_clusters_p_area_binned_avg(4,2) = L23_mean_amplitude_cells_all(20,1)
L23_mean_clusters_p_area_binned_avg(4,3) = mean(L23_mean_amplitude_cells_all(21:22,1))
L23_mean_clusters_p_area_binned_avg(4,4) = mean(L23_mean_amplitude_cells_all(23:24,1))
L23_mean_clusters_p_area_binned_avg(4,5) = L23_mean_amplitude_cells_all(25,1)
L23_mean_clusters_p_area_binned_avg(4,6) = NaN

L23_mean_clusters_p_area_binned_avg(5,1) = mean(L23_mean_amplitude_cells_all(27:29,1))
L23_mean_clusters_p_area_binned_avg(5,2) = L23_mean_amplitude_cells_all(30,1)
L23_mean_clusters_p_area_binned_avg(5,3) = mean(L23_mean_amplitude_cells_all(31:32,1))
L23_mean_clusters_p_area_binned_avg(5,4) = L23_mean_amplitude_cells_all(33,1)
L23_mean_clusters_p_area_binned_avg(5,5) = mean(L23_mean_amplitude_cells_all(34:35,1))
L23_mean_clusters_p_area_binned_avg(5,6) = NaN

L23_mean_clusters_p_area_binned_avg(6,1) = L23_mean_amplitude_cells_all(37,1)
L23_mean_clusters_p_area_binned_avg(6,2) = L23_mean_amplitude_cells_all(38,1)
L23_mean_clusters_p_area_binned_avg(6,3) = NaN
L23_mean_clusters_p_area_binned_avg(6,4) = mean(L23_mean_amplitude_cells_all(39:40,1))
L23_mean_clusters_p_area_binned_avg(6,5) = mean(L23_mean_amplitude_cells_all(41:42,1))
L23_mean_clusters_p_area_binned_avg(6,6) = NaN

L23_mean_clusters_p_area_binned_avg(7,1) = mean(L23_mean_amplitude_cells_all(44:46,1))
L23_mean_clusters_p_area_binned_avg(7,2) = L23_mean_amplitude_cells_all(47,1)
L23_mean_clusters_p_area_binned_avg(7,3) = mean(L23_mean_amplitude_cells_all(48:49,1))
L23_mean_clusters_p_area_binned_avg(7,4) = L23_mean_amplitude_cells_all(50,1)
L23_mean_clusters_p_area_binned_avg(7,5) = mean(L23_mean_amplitude_cells_all(51:54,1))
L23_mean_clusters_p_area_binned_avg(7,6) = NaN

L23_mean_clusters_p_area_binned_avg(8,1) = L23_mean_amplitude_cells_all(56,1)
L23_mean_clusters_p_area_binned_avg(8,2) = L23_mean_amplitude_cells_all(57,1)
L23_mean_clusters_p_area_binned_avg(8,3) = L23_mean_amplitude_cells_all(58,1)
L23_mean_clusters_p_area_binned_avg(8,4) = mean(L23_mean_amplitude_cells_all(59:60,1))
L23_mean_clusters_p_area_binned_avg(8,5) = mean(L23_mean_amplitude_cells_all(61:62,1))
L23_mean_clusters_p_area_binned_avg(8,6) = NaN

L23_mean_clusters_p_area_binned_avg(9,1) = L23_mean_amplitude_cells_all(63,1)
L23_mean_clusters_p_area_binned_avg(9,2) = NaN
L23_mean_clusters_p_area_binned_avg(9,3) = L23_mean_amplitude_cells_all(64,1)
L23_mean_clusters_p_area_binned_avg(9,4) = L23_mean_amplitude_cells_all(65,1)
L23_mean_clusters_p_area_binned_avg(9,5) = mean(L23_mean_amplitude_cells_all(66:68,1))
L23_mean_clusters_p_area_binned_avg(9,6) = NaN

L23_mean_clusters_p_area_binned_avg(10,1) = L23_mean_amplitude_cells_all(69,1)
L23_mean_clusters_p_area_binned_avg(10,2) = L23_mean_amplitude_cells_all(70,1)
L23_mean_clusters_p_area_binned_avg(10,3) = mean(L23_mean_amplitude_cells_all(71:72,1))
L23_mean_clusters_p_area_binned_avg(10,4) = mean(L23_mean_amplitude_cells_all(73:74,1))
L23_mean_clusters_p_area_binned_avg(10,5) = mean(L23_mean_amplitude_cells_all(75:77,1))
L23_mean_clusters_p_area_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_clusters_p_area_binned_avg(:,6)
% data2 = L23_mean_clusters_p_area_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_clusters_p_area_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_clusters_p_area_binned_avg(:,1)
data2 = L23_mean_clusters_p_area_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_clusters_p_area_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_clusters_p_area_binned_avg(:,1)
data2 = L23_mean_clusters_p_area_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_clusters_p_area_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_clusters_p_area_binned_avg(:,1)
data2 = L23_mean_clusters_p_area_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_clusters_p_area_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_clusters_p_area_binned_avg(:,1)
data2 = L23_mean_clusters_p_area_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_clusters_p_area_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 11



L23_mean_amplitude_cells_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_area_per_module_pre_binne_avg(1,1) = L23_mean_amplitude_cells_all(2,1)
L23_mean_area_per_module_pre_binne_avg(1,2) = L23_mean_amplitude_cells_all(3,1)
L23_mean_area_per_module_pre_binne_avg(1,3) = NaN
L23_mean_area_per_module_pre_binne_avg(1,4) = mean(L23_mean_amplitude_cells_all(4:5,1))
L23_mean_area_per_module_pre_binne_avg(1,5) = mean(L23_mean_amplitude_cells_all(6:7,1))
L23_mean_area_per_module_pre_binne_avg(1,6) = NaN

L23_mean_area_per_module_pre_binne_avg(2,1) = mean(L23_mean_amplitude_cells_all(9:11,1))
L23_mean_area_per_module_pre_binne_avg(2,2) = L23_mean_amplitude_cells_all(12,1)
L23_mean_area_per_module_pre_binne_avg(2,3) = NaN
L23_mean_area_per_module_pre_binne_avg(2,4) = L23_mean_amplitude_cells_all(13,1)
L23_mean_area_per_module_pre_binne_avg(2,5) = L23_mean_amplitude_cells_all(14,1)
L23_mean_area_per_module_pre_binne_avg(2,6) = NaN

L23_mean_area_per_module_pre_binne_avg(3,1) = L23_mean_amplitude_cells_all(15,1)
L23_mean_area_per_module_pre_binne_avg(3,2) = L23_mean_amplitude_cells_all(16,1)
L23_mean_area_per_module_pre_binne_avg(3,3) = NaN%
L23_mean_area_per_module_pre_binne_avg(3,4) = L23_mean_amplitude_cells_all(17,1)%
L23_mean_area_per_module_pre_binne_avg(3,5) = L23_mean_amplitude_cells_all(18,1)
L23_mean_area_per_module_pre_binne_avg(3,6) = NaN

L23_mean_area_per_module_pre_binne_avg(4,1) = NaN
L23_mean_area_per_module_pre_binne_avg(4,2) = L23_mean_amplitude_cells_all(20,1)
L23_mean_area_per_module_pre_binne_avg(4,3) = mean(L23_mean_amplitude_cells_all(21:22,1))
L23_mean_area_per_module_pre_binne_avg(4,4) = mean(L23_mean_amplitude_cells_all(23:24,1))
L23_mean_area_per_module_pre_binne_avg(4,5) = L23_mean_amplitude_cells_all(25,1)
L23_mean_area_per_module_pre_binne_avg(4,6) = NaN

L23_mean_area_per_module_pre_binne_avg(5,1) = mean(L23_mean_amplitude_cells_all(27:29,1))
L23_mean_area_per_module_pre_binne_avg(5,2) = L23_mean_amplitude_cells_all(30,1)
L23_mean_area_per_module_pre_binne_avg(5,3) = mean(L23_mean_amplitude_cells_all(31:32,1))
L23_mean_area_per_module_pre_binne_avg(5,4) = L23_mean_amplitude_cells_all(33,1)
L23_mean_area_per_module_pre_binne_avg(5,5) = mean(L23_mean_amplitude_cells_all(34:35,1))
L23_mean_area_per_module_pre_binne_avg(5,6) = NaN

L23_mean_area_per_module_pre_binne_avg(6,1) = L23_mean_amplitude_cells_all(37,1)
L23_mean_area_per_module_pre_binne_avg(6,2) = L23_mean_amplitude_cells_all(38,1)
L23_mean_area_per_module_pre_binne_avg(6,3) = NaN
L23_mean_area_per_module_pre_binne_avg(6,4) = mean(L23_mean_amplitude_cells_all(39:40,1))
L23_mean_area_per_module_pre_binne_avg(6,5) = mean(L23_mean_amplitude_cells_all(41:42,1))
L23_mean_area_per_module_pre_binne_avg(6,6) = NaN

L23_mean_area_per_module_pre_binne_avg(7,1) = mean(L23_mean_amplitude_cells_all(44:46,1))
L23_mean_area_per_module_pre_binne_avg(7,2) = L23_mean_amplitude_cells_all(47,1)
L23_mean_area_per_module_pre_binne_avg(7,3) = mean(L23_mean_amplitude_cells_all(48:49,1))
L23_mean_area_per_module_pre_binne_avg(7,4) = L23_mean_amplitude_cells_all(50,1)
L23_mean_area_per_module_pre_binne_avg(7,5) = mean(L23_mean_amplitude_cells_all(51:54,1))
L23_mean_area_per_module_pre_binne_avg(7,6) = NaN

L23_mean_area_per_module_pre_binne_avg(8,1) = L23_mean_amplitude_cells_all(56,1)
L23_mean_area_per_module_pre_binne_avg(8,2) = L23_mean_amplitude_cells_all(57,1)
L23_mean_area_per_module_pre_binne_avg(8,3) = L23_mean_amplitude_cells_all(58,1)
L23_mean_area_per_module_pre_binne_avg(8,4) = mean(L23_mean_amplitude_cells_all(59:60,1))
L23_mean_area_per_module_pre_binne_avg(8,5) = mean(L23_mean_amplitude_cells_all(61:62,1))
L23_mean_area_per_module_pre_binne_avg(8,6) = NaN

L23_mean_area_per_module_pre_binne_avg(9,1) = L23_mean_amplitude_cells_all(63,1)
L23_mean_area_per_module_pre_binne_avg(9,2) = NaN
L23_mean_area_per_module_pre_binne_avg(9,3) = L23_mean_amplitude_cells_all(64,1)
L23_mean_area_per_module_pre_binne_avg(9,4) = L23_mean_amplitude_cells_all(65,1)
L23_mean_area_per_module_pre_binne_avg(9,5) = mean(L23_mean_amplitude_cells_all(66:68,1))
L23_mean_area_per_module_pre_binne_avg(9,6) = NaN

L23_mean_area_per_module_pre_binne_avg(10,1) = L23_mean_amplitude_cells_all(69,1)
L23_mean_area_per_module_pre_binne_avg(10,2) = L23_mean_amplitude_cells_all(70,1)
L23_mean_area_per_module_pre_binne_avg(10,3) = mean(L23_mean_amplitude_cells_all(71:72,1))
L23_mean_area_per_module_pre_binne_avg(10,4) = mean(L23_mean_amplitude_cells_all(73:74,1))
L23_mean_area_per_module_pre_binne_avg(10,5) = mean(L23_mean_amplitude_cells_all(75:77,1))
L23_mean_area_per_module_pre_binne_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_area_per_module_pre_binne_avg(:,6)
% data2 = L23_mean_area_per_module_pre_binne_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_area_per_module_pre_binne_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_area_per_module_pre_binne_avg(:,1)
data2 = L23_mean_area_per_module_pre_binne_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_area_per_module_pre_binne_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_area_per_module_pre_binne_avg(:,1)
data2 = L23_mean_area_per_module_pre_binne_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_area_per_module_pre_binne_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_area_per_module_pre_binne_avg(:,1)
data2 = L23_mean_area_per_module_pre_binne_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_area_per_module_pre_binne_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_area_per_module_pre_binne_avg(:,1)
data2 = L23_mean_area_per_module_pre_binne_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_area_per_module_pre_binne_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_area_per_module_pre_binne_avg_BL_vs_bin4' '.pdf'], 'pdf')




param = 12


L23_mean_dens_per_module_pr_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_dens_per_module_pr_avg(1,1) = L23_mean_dens_per_module_pr_all(2,1)
L23_mean_dens_per_module_pr_avg(1,2) = L23_mean_dens_per_module_pr_all(3,1)
L23_mean_dens_per_module_pr_avg(1,3) = NaN
L23_mean_dens_per_module_pr_avg(1,4) = mean(L23_mean_dens_per_module_pr_all(4:5,1))
L23_mean_dens_per_module_pr_avg(1,5) = mean(L23_mean_dens_per_module_pr_all(6:7,1))
L23_mean_dens_per_module_pr_avg(1,6) = NaN

L23_mean_dens_per_module_pr_avg(2,1) = mean(L23_mean_dens_per_module_pr_all(9:11,1))
L23_mean_dens_per_module_pr_avg(2,2) = L23_mean_dens_per_module_pr_all(12,1)
L23_mean_dens_per_module_pr_avg(2,3) = NaN
L23_mean_dens_per_module_pr_avg(2,4) = L23_mean_dens_per_module_pr_all(13,1)
L23_mean_dens_per_module_pr_avg(2,5) = L23_mean_dens_per_module_pr_all(14,1)
L23_mean_dens_per_module_pr_avg(2,6) = NaN

L23_mean_dens_per_module_pr_avg(3,1) = L23_mean_dens_per_module_pr_all(15,1)
L23_mean_dens_per_module_pr_avg(3,2) = L23_mean_dens_per_module_pr_all(16,1)
L23_mean_dens_per_module_pr_avg(3,3) = NaN%
L23_mean_dens_per_module_pr_avg(3,4) = L23_mean_dens_per_module_pr_all(17,1)%
L23_mean_dens_per_module_pr_avg(3,5) = L23_mean_dens_per_module_pr_all(18,1)
L23_mean_dens_per_module_pr_avg(3,6) = NaN

L23_mean_dens_per_module_pr_avg(4,1) = NaN
L23_mean_dens_per_module_pr_avg(4,2) = L23_mean_dens_per_module_pr_all(20,1)
L23_mean_dens_per_module_pr_avg(4,3) = mean(L23_mean_dens_per_module_pr_all(21:22,1))
L23_mean_dens_per_module_pr_avg(4,4) = mean(L23_mean_dens_per_module_pr_all(23:24,1))
L23_mean_dens_per_module_pr_avg(4,5) = L23_mean_dens_per_module_pr_all(25,1)
L23_mean_dens_per_module_pr_avg(4,6) = NaN

L23_mean_dens_per_module_pr_avg(5,1) = mean(L23_mean_dens_per_module_pr_all(27:29,1))
L23_mean_dens_per_module_pr_avg(5,2) = L23_mean_dens_per_module_pr_all(30,1)
L23_mean_dens_per_module_pr_avg(5,3) = mean(L23_mean_dens_per_module_pr_all(31:32,1))
L23_mean_dens_per_module_pr_avg(5,4) = L23_mean_dens_per_module_pr_all(33,1)
L23_mean_dens_per_module_pr_avg(5,5) = mean(L23_mean_dens_per_module_pr_all(34:35,1))
L23_mean_dens_per_module_pr_avg(5,6) = NaN

L23_mean_dens_per_module_pr_avg(6,1) = L23_mean_dens_per_module_pr_all(37,1)
L23_mean_dens_per_module_pr_avg(6,2) = L23_mean_dens_per_module_pr_all(38,1)
L23_mean_dens_per_module_pr_avg(6,3) = NaN
L23_mean_dens_per_module_pr_avg(6,4) = mean(L23_mean_dens_per_module_pr_all(39:40,1))
L23_mean_dens_per_module_pr_avg(6,5) = mean(L23_mean_dens_per_module_pr_all(41:42,1))
L23_mean_dens_per_module_pr_avg(6,6) = NaN

L23_mean_dens_per_module_pr_avg(7,1) = mean(L23_mean_dens_per_module_pr_all(44:46,1))
L23_mean_dens_per_module_pr_avg(7,2) = L23_mean_dens_per_module_pr_all(47,1)
L23_mean_dens_per_module_pr_avg(7,3) = mean(L23_mean_dens_per_module_pr_all(48:49,1))
L23_mean_dens_per_module_pr_avg(7,4) = L23_mean_dens_per_module_pr_all(50,1)
L23_mean_dens_per_module_pr_avg(7,5) = mean(L23_mean_dens_per_module_pr_all(51:54,1))
L23_mean_dens_per_module_pr_avg(7,6) = NaN

L23_mean_dens_per_module_pr_avg(8,1) = L23_mean_dens_per_module_pr_all(56,1)
L23_mean_dens_per_module_pr_avg(8,2) = L23_mean_dens_per_module_pr_all(57,1)
L23_mean_dens_per_module_pr_avg(8,3) = L23_mean_dens_per_module_pr_all(58,1)
L23_mean_dens_per_module_pr_avg(8,4) = mean(L23_mean_dens_per_module_pr_all(59:60,1))
L23_mean_dens_per_module_pr_avg(8,5) = mean(L23_mean_dens_per_module_pr_all(61:62,1))
L23_mean_dens_per_module_pr_avg(8,6) = NaN

L23_mean_dens_per_module_pr_avg(9,1) = L23_mean_dens_per_module_pr_all(63,1)
L23_mean_dens_per_module_pr_avg(9,2) = NaN
L23_mean_dens_per_module_pr_avg(9,3) = L23_mean_dens_per_module_pr_all(64,1)
L23_mean_dens_per_module_pr_avg(9,4) = L23_mean_dens_per_module_pr_all(65,1)
L23_mean_dens_per_module_pr_avg(9,5) = mean(L23_mean_dens_per_module_pr_all(66:68,1))
L23_mean_dens_per_module_pr_avg(9,6) = NaN

L23_mean_dens_per_module_pr_avg(10,1) = L23_mean_dens_per_module_pr_all(69,1)
L23_mean_dens_per_module_pr_avg(10,2) = L23_mean_dens_per_module_pr_all(70,1)
L23_mean_dens_per_module_pr_avg(10,3) = mean(L23_mean_dens_per_module_pr_all(71:72,1))
L23_mean_dens_per_module_pr_avg(10,4) = mean(L23_mean_dens_per_module_pr_all(73:74,1))
L23_mean_dens_per_module_pr_avg(10,5) = mean(L23_mean_dens_per_module_pr_all(75:77,1))
L23_mean_dens_per_module_pr_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_dens_per_module_pr_avg(:,6)
% data2 = L23_mean_dens_per_module_pr_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_dens_per_module_pr_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_dens_per_module_pr_avg(:,1)
data2 = L23_mean_dens_per_module_pr_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin1.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin1.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_dens_per_module_pr_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_dens_per_module_pr_avg(:,1)
data2 = L23_mean_dens_per_module_pr_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin2.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin2.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_dens_per_module_pr_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_dens_per_module_pr_avg(:,1)
data2 = L23_mean_dens_per_module_pr_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin3.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin3.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_dens_per_module_pr_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_dens_per_module_pr_avg(:,1)
data2 = L23_mean_dens_per_module_pr_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin4.identifiers = identifiers
chronic_changes_analysis.paired.L23_mean_dens_per_module_pr_avg.BL_vs_bin4.data = data

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_dens_per_module_pr_avg_BL_vs_bin4' '.pdf'], 'pdf')





%mean_DF_neurop .... omit animal  2
param = 13


L23_mean_DF_neurop_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_DF_neurop_avg(1,1) = L23_mean_DF_neurop_all(2,1)
L23_mean_DF_neurop_avg(1,2) = L23_mean_DF_neurop_all(3,1)
L23_mean_DF_neurop_avg(1,3) = NaN
L23_mean_DF_neurop_avg(1,4) = mean(L23_mean_DF_neurop_all(4:5,1))
L23_mean_DF_neurop_avg(1,5) = mean(L23_mean_DF_neurop_all(6:7,1))
L23_mean_DF_neurop_avg(1,6) = NaN

L23_mean_DF_neurop_avg(2,1) = mean(L23_mean_DF_neurop_all(9:11,1))
L23_mean_DF_neurop_avg(2,2) = L23_mean_DF_neurop_all(12,1)
L23_mean_DF_neurop_avg(2,3) = NaN
L23_mean_DF_neurop_avg(2,4) = L23_mean_DF_neurop_all(13,1)
L23_mean_DF_neurop_avg(2,5) = L23_mean_DF_neurop_all(14,1)
L23_mean_DF_neurop_avg(2,6) = NaN

L23_mean_DF_neurop_avg(3,1) = L23_mean_DF_neurop_all(15,1)
L23_mean_DF_neurop_avg(3,2) = L23_mean_DF_neurop_all(16,1)
L23_mean_DF_neurop_avg(3,3) = NaN%
L23_mean_DF_neurop_avg(3,4) = L23_mean_DF_neurop_all(17,1)%
L23_mean_DF_neurop_avg(3,5) = L23_mean_DF_neurop_all(18,1)
L23_mean_DF_neurop_avg(3,6) = NaN

L23_mean_DF_neurop_avg(4,1) = NaN
L23_mean_DF_neurop_avg(4,2) = L23_mean_DF_neurop_all(20,1)
L23_mean_DF_neurop_avg(4,3) = mean(L23_mean_DF_neurop_all(21:22,1))
L23_mean_DF_neurop_avg(4,4) = mean(L23_mean_DF_neurop_all(23:24,1))
L23_mean_DF_neurop_avg(4,5) = L23_mean_DF_neurop_all(25,1)
L23_mean_DF_neurop_avg(4,6) = NaN

L23_mean_DF_neurop_avg(5,1) = mean(L23_mean_DF_neurop_all(27:29,1))
L23_mean_DF_neurop_avg(5,2) = L23_mean_DF_neurop_all(30,1)
L23_mean_DF_neurop_avg(5,3) = mean(L23_mean_DF_neurop_all(31:32,1))
L23_mean_DF_neurop_avg(5,4) = L23_mean_DF_neurop_all(33,1)
L23_mean_DF_neurop_avg(5,5) = mean(L23_mean_DF_neurop_all(34:35,1))
L23_mean_DF_neurop_avg(5,6) = NaN

L23_mean_DF_neurop_avg(6,1) = L23_mean_DF_neurop_all(37,1)
L23_mean_DF_neurop_avg(6,2) = L23_mean_DF_neurop_all(38,1)
L23_mean_DF_neurop_avg(6,3) = NaN
L23_mean_DF_neurop_avg(6,4) = mean(L23_mean_DF_neurop_all(39:40,1))
L23_mean_DF_neurop_avg(6,5) = mean(L23_mean_DF_neurop_all(41:42,1))
L23_mean_DF_neurop_avg(6,6) = NaN

L23_mean_DF_neurop_avg(7,1) = mean(L23_mean_DF_neurop_all(44:46,1))
L23_mean_DF_neurop_avg(7,2) = L23_mean_DF_neurop_all(47,1)
L23_mean_DF_neurop_avg(7,3) = mean(L23_mean_DF_neurop_all(48:49,1))
L23_mean_DF_neurop_avg(7,4) = L23_mean_DF_neurop_all(50,1)
L23_mean_DF_neurop_avg(7,5) = mean(L23_mean_DF_neurop_all(51:54,1))
L23_mean_DF_neurop_avg(7,6) = NaN

L23_mean_DF_neurop_avg(8,1) = L23_mean_DF_neurop_all(56,1)
L23_mean_DF_neurop_avg(8,2) = L23_mean_DF_neurop_all(57,1)
L23_mean_DF_neurop_avg(8,3) = L23_mean_DF_neurop_all(58,1)
L23_mean_DF_neurop_avg(8,4) = mean(L23_mean_DF_neurop_all(59:60,1))
L23_mean_DF_neurop_avg(8,5) = mean(L23_mean_DF_neurop_all(61:62,1))
L23_mean_DF_neurop_avg(8,6) = NaN

L23_mean_DF_neurop_avg(9,1) = L23_mean_DF_neurop_all(63,1)
L23_mean_DF_neurop_avg(9,2) = NaN
L23_mean_DF_neurop_avg(9,3) = L23_mean_DF_neurop_all(64,1)
L23_mean_DF_neurop_avg(9,4) = L23_mean_DF_neurop_all(65,1)
L23_mean_DF_neurop_avg(9,5) = mean(L23_mean_DF_neurop_all(66:68,1))
L23_mean_DF_neurop_avg(9,6) = NaN

L23_mean_DF_neurop_avg(10,1) = L23_mean_DF_neurop_all(69,1)
L23_mean_DF_neurop_avg(10,2) = L23_mean_DF_neurop_all(70,1)
L23_mean_DF_neurop_avg(10,3) = mean(L23_mean_DF_neurop_all(71:72,1))
L23_mean_DF_neurop_avg(10,4) = mean(L23_mean_DF_neurop_all(73:74,1))
L23_mean_DF_neurop_avg(10,5) = mean(L23_mean_DF_neurop_all(75:77,1))
L23_mean_DF_neurop_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_DF_neurop_avg(:,6)
% data2 = L23_mean_DF_neurop_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_DF_neurop_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_DF_neurop_avg(:,1)
data2 = L23_mean_DF_neurop_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin1.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_DF_neurop_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_DF_neurop_avg(:,1)
data2 = L23_mean_DF_neurop_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin2.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_DF_neurop_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_DF_neurop_avg(:,1)
data2 = L23_mean_DF_neurop_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin3.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_DF_neurop_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_DF_neurop_avg(:,1)
data2 = L23_mean_DF_neurop_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin4.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_DF_neurop_avg_BL_vs_bin4' '.pdf'], 'pdf')





%mean_evsps_neurop
param = 14


L23_mean_evsps_neurop_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_evsps_neurop_avg(1,1) = L23_mean_evsps_neurop_all(2,1)
L23_mean_evsps_neurop_avg(1,2) = L23_mean_evsps_neurop_all(3,1)
L23_mean_evsps_neurop_avg(1,3) = NaN
L23_mean_evsps_neurop_avg(1,4) = mean(L23_mean_evsps_neurop_all(4:5,1))
L23_mean_evsps_neurop_avg(1,5) = mean(L23_mean_evsps_neurop_all(6:7,1))
L23_mean_evsps_neurop_avg(1,6) = NaN

L23_mean_evsps_neurop_avg(2,1) = mean(L23_mean_evsps_neurop_all(9:11,1))
L23_mean_evsps_neurop_avg(2,2) = L23_mean_evsps_neurop_all(12,1)
L23_mean_evsps_neurop_avg(2,3) = NaN
L23_mean_evsps_neurop_avg(2,4) = L23_mean_evsps_neurop_all(13,1)
L23_mean_evsps_neurop_avg(2,5) = L23_mean_evsps_neurop_all(14,1)
L23_mean_evsps_neurop_avg(2,6) = NaN

L23_mean_evsps_neurop_avg(3,1) = L23_mean_evsps_neurop_all(15,1)
L23_mean_evsps_neurop_avg(3,2) = L23_mean_evsps_neurop_all(16,1)
L23_mean_evsps_neurop_avg(3,3) = NaN%
L23_mean_evsps_neurop_avg(3,4) = L23_mean_evsps_neurop_all(17,1)%
L23_mean_evsps_neurop_avg(3,5) = L23_mean_evsps_neurop_all(18,1)
L23_mean_evsps_neurop_avg(3,6) = NaN

L23_mean_evsps_neurop_avg(4,1) = NaN
L23_mean_evsps_neurop_avg(4,2) = L23_mean_evsps_neurop_all(20,1)
L23_mean_evsps_neurop_avg(4,3) = mean(L23_mean_evsps_neurop_all(21:22,1))
L23_mean_evsps_neurop_avg(4,4) = mean(L23_mean_evsps_neurop_all(23:24,1))
L23_mean_evsps_neurop_avg(4,5) = L23_mean_evsps_neurop_all(25,1)
L23_mean_evsps_neurop_avg(4,6) = NaN

L23_mean_evsps_neurop_avg(5,1) = mean(L23_mean_evsps_neurop_all(27:29,1))
L23_mean_evsps_neurop_avg(5,2) = L23_mean_evsps_neurop_all(30,1)
L23_mean_evsps_neurop_avg(5,3) = mean(L23_mean_evsps_neurop_all(31:32,1))
L23_mean_evsps_neurop_avg(5,4) = L23_mean_evsps_neurop_all(33,1)
L23_mean_evsps_neurop_avg(5,5) = mean(L23_mean_evsps_neurop_all(34:35,1))
L23_mean_evsps_neurop_avg(5,6) = NaN

L23_mean_evsps_neurop_avg(6,1) = L23_mean_evsps_neurop_all(37,1)
L23_mean_evsps_neurop_avg(6,2) = L23_mean_evsps_neurop_all(38,1)
L23_mean_evsps_neurop_avg(6,3) = NaN
L23_mean_evsps_neurop_avg(6,4) = mean(L23_mean_evsps_neurop_all(39:40,1))
L23_mean_evsps_neurop_avg(6,5) = mean(L23_mean_evsps_neurop_all(41:42,1))
L23_mean_evsps_neurop_avg(6,6) = NaN

L23_mean_evsps_neurop_avg(7,1) = mean(L23_mean_evsps_neurop_all(44:46,1))
L23_mean_evsps_neurop_avg(7,2) = L23_mean_evsps_neurop_all(47,1)
L23_mean_evsps_neurop_avg(7,3) = mean(L23_mean_evsps_neurop_all(48:49,1))
L23_mean_evsps_neurop_avg(7,4) = L23_mean_evsps_neurop_all(50,1)
L23_mean_evsps_neurop_avg(7,5) = mean(L23_mean_evsps_neurop_all(51:54,1))
L23_mean_evsps_neurop_avg(7,6) = NaN

L23_mean_evsps_neurop_avg(8,1) = L23_mean_evsps_neurop_all(56,1)
L23_mean_evsps_neurop_avg(8,2) = L23_mean_evsps_neurop_all(57,1)
L23_mean_evsps_neurop_avg(8,3) = L23_mean_evsps_neurop_all(58,1)
L23_mean_evsps_neurop_avg(8,4) = mean(L23_mean_evsps_neurop_all(59:60,1))
L23_mean_evsps_neurop_avg(8,5) = mean(L23_mean_evsps_neurop_all(61:62,1))
L23_mean_evsps_neurop_avg(8,6) = NaN

L23_mean_evsps_neurop_avg(9,1) = L23_mean_evsps_neurop_all(63,1)
L23_mean_evsps_neurop_avg(9,2) = NaN
L23_mean_evsps_neurop_avg(9,3) = L23_mean_evsps_neurop_all(64,1)
L23_mean_evsps_neurop_avg(9,4) = L23_mean_evsps_neurop_all(65,1)
L23_mean_evsps_neurop_avg(9,5) = mean(L23_mean_evsps_neurop_all(66:68,1))
L23_mean_evsps_neurop_avg(9,6) = NaN

L23_mean_evsps_neurop_avg(10,1) = L23_mean_evsps_neurop_all(69,1)
L23_mean_evsps_neurop_avg(10,2) = L23_mean_evsps_neurop_all(70,1)
L23_mean_evsps_neurop_avg(10,3) = mean(L23_mean_evsps_neurop_all(71:72,1))
L23_mean_evsps_neurop_avg(10,4) = mean(L23_mean_evsps_neurop_all(73:74,1))
L23_mean_evsps_neurop_avg(10,5) = mean(L23_mean_evsps_neurop_all(75:77,1))
L23_mean_evsps_neurop_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_evsps_neurop_avg(:,6)
% data2 = L23_mean_evsps_neurop_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_evsps_neurop_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_evsps_neurop_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_evsps_neurop_avg(:,1)
data2 = L23_mean_evsps_neurop_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_neurop_avg.BL_vs_bin1.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_evsps_neurop_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_evsps_neurop_avg(:,1)
data2 = L23_mean_evsps_neurop_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_neurop_avg.BL_vs_bin2.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_evsps_neurop_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_evsps_neurop_avg(:,1)
data2 = L23_mean_evsps_neurop_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_neurop_avg.BL_vs_bin3.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_evsps_neurop_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_evsps_neurop_avg(:,1)
data2 = L23_mean_evsps_neurop_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_evsps_neurop_avg.BL_vs_bin4.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_evsps_neurop_avg_BL_vs_bin4' '.pdf'], 'pdf')





%mean_length_neurop
param = 15


L23_mean_length_neurop_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_length_neurop_avg(1,1) = L23_mean_length_neurop_all(2,1)
L23_mean_length_neurop_avg(1,2) = L23_mean_length_neurop_all(3,1)
L23_mean_length_neurop_avg(1,3) = NaN
L23_mean_length_neurop_avg(1,4) = mean(L23_mean_length_neurop_all(4:5,1))
L23_mean_length_neurop_avg(1,5) = mean(L23_mean_length_neurop_all(6:7,1))
L23_mean_length_neurop_avg(1,6) = NaN

L23_mean_length_neurop_avg(2,1) = mean(L23_mean_length_neurop_all(9:11,1))
L23_mean_length_neurop_avg(2,2) = L23_mean_length_neurop_all(12,1)
L23_mean_length_neurop_avg(2,3) = NaN
L23_mean_length_neurop_avg(2,4) = L23_mean_length_neurop_all(13,1)
L23_mean_length_neurop_avg(2,5) = L23_mean_length_neurop_all(14,1)
L23_mean_length_neurop_avg(2,6) = NaN

L23_mean_length_neurop_avg(3,1) = L23_mean_length_neurop_all(15,1)
L23_mean_length_neurop_avg(3,2) = L23_mean_length_neurop_all(16,1)
L23_mean_length_neurop_avg(3,3) = NaN%
L23_mean_length_neurop_avg(3,4) = L23_mean_length_neurop_all(17,1)%
L23_mean_length_neurop_avg(3,5) = L23_mean_length_neurop_all(18,1)
L23_mean_length_neurop_avg(3,6) = NaN

L23_mean_length_neurop_avg(4,1) = NaN
L23_mean_length_neurop_avg(4,2) = L23_mean_length_neurop_all(20,1)
L23_mean_length_neurop_avg(4,3) = mean(L23_mean_length_neurop_all(21:22,1))
L23_mean_length_neurop_avg(4,4) = mean(L23_mean_length_neurop_all(23:24,1))
L23_mean_length_neurop_avg(4,5) = L23_mean_length_neurop_all(25,1)
L23_mean_length_neurop_avg(4,6) = NaN

L23_mean_length_neurop_avg(5,1) = mean(L23_mean_length_neurop_all(27:29,1))
L23_mean_length_neurop_avg(5,2) = L23_mean_length_neurop_all(30,1)
L23_mean_length_neurop_avg(5,3) = mean(L23_mean_length_neurop_all(31:32,1))
L23_mean_length_neurop_avg(5,4) = L23_mean_length_neurop_all(33,1)
L23_mean_length_neurop_avg(5,5) = mean(L23_mean_length_neurop_all(34:35,1))
L23_mean_length_neurop_avg(5,6) = NaN

L23_mean_length_neurop_avg(6,1) = L23_mean_length_neurop_all(37,1)
L23_mean_length_neurop_avg(6,2) = L23_mean_length_neurop_all(38,1)
L23_mean_length_neurop_avg(6,3) = NaN
L23_mean_length_neurop_avg(6,4) = mean(L23_mean_length_neurop_all(39:40,1))
L23_mean_length_neurop_avg(6,5) = mean(L23_mean_length_neurop_all(41:42,1))
L23_mean_length_neurop_avg(6,6) = NaN

L23_mean_length_neurop_avg(7,1) = mean(L23_mean_length_neurop_all(44:46,1))
L23_mean_length_neurop_avg(7,2) = L23_mean_length_neurop_all(47,1)
L23_mean_length_neurop_avg(7,3) = mean(L23_mean_length_neurop_all(48:49,1))
L23_mean_length_neurop_avg(7,4) = L23_mean_length_neurop_all(50,1)
L23_mean_length_neurop_avg(7,5) = mean(L23_mean_length_neurop_all(51:54,1))
L23_mean_length_neurop_avg(7,6) = NaN

L23_mean_length_neurop_avg(8,1) = L23_mean_length_neurop_all(56,1)
L23_mean_length_neurop_avg(8,2) = L23_mean_length_neurop_all(57,1)
L23_mean_length_neurop_avg(8,3) = L23_mean_length_neurop_all(58,1)
L23_mean_length_neurop_avg(8,4) = mean(L23_mean_length_neurop_all(59:60,1))
L23_mean_length_neurop_avg(8,5) = mean(L23_mean_length_neurop_all(61:62,1))
L23_mean_length_neurop_avg(8,6) = NaN

L23_mean_length_neurop_avg(9,1) = L23_mean_length_neurop_all(63,1)
L23_mean_length_neurop_avg(9,2) = NaN
L23_mean_length_neurop_avg(9,3) = L23_mean_length_neurop_all(64,1)
L23_mean_length_neurop_avg(9,4) = L23_mean_length_neurop_all(65,1)
L23_mean_length_neurop_avg(9,5) = mean(L23_mean_length_neurop_all(66:68,1))
L23_mean_length_neurop_avg(9,6) = NaN

L23_mean_length_neurop_avg(10,1) = L23_mean_length_neurop_all(69,1)
L23_mean_length_neurop_avg(10,2) = L23_mean_length_neurop_all(70,1)
L23_mean_length_neurop_avg(10,3) = mean(L23_mean_length_neurop_all(71:72,1))
L23_mean_length_neurop_avg(10,4) = mean(L23_mean_length_neurop_all(73:74,1))
L23_mean_length_neurop_avg(10,5) = mean(L23_mean_length_neurop_all(75:77,1))
L23_mean_length_neurop_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_length_neurop_avg(:,6)
% data2 = L23_mean_length_neurop_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_length_neurop_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_length_neurop_avg(:,1)
data2 = L23_mean_length_neurop_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin1.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_length_neurop_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_length_neurop_avg(:,1)
data2 = L23_mean_length_neurop_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin2.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_length_neurop_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_length_neurop_avg(:,1)
data2 = L23_mean_length_neurop_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin3.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_length_neurop_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_length_neurop_avg(:,1)
data2 = L23_mean_length_neurop_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin4.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_length_neurop_avg_BL_vs_bin4' '.pdf'], 'pdf')





%mean_amplitude_neurop
param = 16


L23_mean_amplitude_neurop_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_amplitude_neurop_avg(1,1) = L23_mean_amplitude_neurop_all(2,1)
L23_mean_amplitude_neurop_avg(1,2) = L23_mean_amplitude_neurop_all(3,1)
L23_mean_amplitude_neurop_avg(1,3) = NaN
L23_mean_amplitude_neurop_avg(1,4) = mean(L23_mean_amplitude_neurop_all(4:5,1))
L23_mean_amplitude_neurop_avg(1,5) = mean(L23_mean_amplitude_neurop_all(6:7,1))
L23_mean_amplitude_neurop_avg(1,6) = NaN

L23_mean_amplitude_neurop_avg(2,1) = mean(L23_mean_amplitude_neurop_all(9:11,1))
L23_mean_amplitude_neurop_avg(2,2) = L23_mean_amplitude_neurop_all(12,1)
L23_mean_amplitude_neurop_avg(2,3) = NaN
L23_mean_amplitude_neurop_avg(2,4) = L23_mean_amplitude_neurop_all(13,1)
L23_mean_amplitude_neurop_avg(2,5) = L23_mean_amplitude_neurop_all(14,1)
L23_mean_amplitude_neurop_avg(2,6) = NaN

L23_mean_amplitude_neurop_avg(3,1) = L23_mean_amplitude_neurop_all(15,1)
L23_mean_amplitude_neurop_avg(3,2) = L23_mean_amplitude_neurop_all(16,1)
L23_mean_amplitude_neurop_avg(3,3) = NaN%
L23_mean_amplitude_neurop_avg(3,4) = L23_mean_amplitude_neurop_all(17,1)%
L23_mean_amplitude_neurop_avg(3,5) = L23_mean_amplitude_neurop_all(18,1)
L23_mean_amplitude_neurop_avg(3,6) = NaN

L23_mean_amplitude_neurop_avg(4,1) = NaN
L23_mean_amplitude_neurop_avg(4,2) = L23_mean_amplitude_neurop_all(20,1)
L23_mean_amplitude_neurop_avg(4,3) = mean(L23_mean_amplitude_neurop_all(21:22,1))
L23_mean_amplitude_neurop_avg(4,4) = mean(L23_mean_amplitude_neurop_all(23:24,1))
L23_mean_amplitude_neurop_avg(4,5) = L23_mean_amplitude_neurop_all(25,1)
L23_mean_amplitude_neurop_avg(4,6) = NaN

L23_mean_amplitude_neurop_avg(5,1) = mean(L23_mean_amplitude_neurop_all(27:29,1))
L23_mean_amplitude_neurop_avg(5,2) = L23_mean_amplitude_neurop_all(30,1)
L23_mean_amplitude_neurop_avg(5,3) = mean(L23_mean_amplitude_neurop_all(31:32,1))
L23_mean_amplitude_neurop_avg(5,4) = L23_mean_amplitude_neurop_all(33,1)
L23_mean_amplitude_neurop_avg(5,5) = mean(L23_mean_amplitude_neurop_all(34:35,1))
L23_mean_amplitude_neurop_avg(5,6) = NaN

L23_mean_amplitude_neurop_avg(6,1) = L23_mean_amplitude_neurop_all(37,1)
L23_mean_amplitude_neurop_avg(6,2) = L23_mean_amplitude_neurop_all(38,1)
L23_mean_amplitude_neurop_avg(6,3) = NaN
L23_mean_amplitude_neurop_avg(6,4) = mean(L23_mean_amplitude_neurop_all(39:40,1))
L23_mean_amplitude_neurop_avg(6,5) = mean(L23_mean_amplitude_neurop_all(41:42,1))
L23_mean_amplitude_neurop_avg(6,6) = NaN

L23_mean_amplitude_neurop_avg(7,1) = mean(L23_mean_amplitude_neurop_all(44:46,1))
L23_mean_amplitude_neurop_avg(7,2) = L23_mean_amplitude_neurop_all(47,1)
L23_mean_amplitude_neurop_avg(7,3) = mean(L23_mean_amplitude_neurop_all(48:49,1))
L23_mean_amplitude_neurop_avg(7,4) = L23_mean_amplitude_neurop_all(50,1)
L23_mean_amplitude_neurop_avg(7,5) = mean(L23_mean_amplitude_neurop_all(51:54,1))
L23_mean_amplitude_neurop_avg(7,6) = NaN

L23_mean_amplitude_neurop_avg(8,1) = L23_mean_amplitude_neurop_all(56,1)
L23_mean_amplitude_neurop_avg(8,2) = L23_mean_amplitude_neurop_all(57,1)
L23_mean_amplitude_neurop_avg(8,3) = L23_mean_amplitude_neurop_all(58,1)
L23_mean_amplitude_neurop_avg(8,4) = mean(L23_mean_amplitude_neurop_all(59:60,1))
L23_mean_amplitude_neurop_avg(8,5) = mean(L23_mean_amplitude_neurop_all(61:62,1))
L23_mean_amplitude_neurop_avg(8,6) = NaN

L23_mean_amplitude_neurop_avg(9,1) = L23_mean_amplitude_neurop_all(63,1)
L23_mean_amplitude_neurop_avg(9,2) = NaN
L23_mean_amplitude_neurop_avg(9,3) = L23_mean_amplitude_neurop_all(64,1)
L23_mean_amplitude_neurop_avg(9,4) = L23_mean_amplitude_neurop_all(65,1)
L23_mean_amplitude_neurop_avg(9,5) = mean(L23_mean_amplitude_neurop_all(66:68,1))
L23_mean_amplitude_neurop_avg(9,6) = NaN

L23_mean_amplitude_neurop_avg(10,1) = L23_mean_amplitude_neurop_all(69,1)
L23_mean_amplitude_neurop_avg(10,2) = L23_mean_amplitude_neurop_all(70,1)
L23_mean_amplitude_neurop_avg(10,3) = mean(L23_mean_amplitude_neurop_all(71:72,1))
L23_mean_amplitude_neurop_avg(10,4) = mean(L23_mean_amplitude_neurop_all(73:74,1))
L23_mean_amplitude_neurop_avg(10,5) = mean(L23_mean_amplitude_neurop_all(75:77,1))
L23_mean_amplitude_neurop_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_amplitude_neurop_avg(:,6)
% data2 = L23_mean_amplitude_neurop_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_amplitude_neurop_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_amplitude_neurop_avg(:,1)
data2 = L23_mean_amplitude_neurop_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin1.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_amplitude_neurop_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_amplitude_neurop_avg(:,1)
data2 = L23_mean_amplitude_neurop_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin2.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_amplitude_neurop_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_amplitude_neurop_avg(:,1)
data2 = L23_mean_amplitude_neurop_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin3.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_amplitude_neurop_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_amplitude_neurop_avg(:,1)
data2 = L23_mean_amplitude_neurop_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin4.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_amplitude_neurop_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 17


L23_mean_event_area_neurop_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_event_area_neurop_avg(1,1) = L23_mean_event_area_neurop_all(2,1)
L23_mean_event_area_neurop_avg(1,2) = L23_mean_event_area_neurop_all(3,1)
L23_mean_event_area_neurop_avg(1,3) = NaN
L23_mean_event_area_neurop_avg(1,4) = mean(L23_mean_event_area_neurop_all(4:5,1))
L23_mean_event_area_neurop_avg(1,5) = mean(L23_mean_event_area_neurop_all(6:7,1))
L23_mean_event_area_neurop_avg(1,6) = NaN

L23_mean_event_area_neurop_avg(2,1) = mean(L23_mean_event_area_neurop_all(9:11,1))
L23_mean_event_area_neurop_avg(2,2) = L23_mean_event_area_neurop_all(12,1)
L23_mean_event_area_neurop_avg(2,3) = NaN
L23_mean_event_area_neurop_avg(2,4) = L23_mean_event_area_neurop_all(13,1)
L23_mean_event_area_neurop_avg(2,5) = L23_mean_event_area_neurop_all(14,1)
L23_mean_event_area_neurop_avg(2,6) = NaN

L23_mean_event_area_neurop_avg(3,1) = L23_mean_event_area_neurop_all(15,1)
L23_mean_event_area_neurop_avg(3,2) = L23_mean_event_area_neurop_all(16,1)
L23_mean_event_area_neurop_avg(3,3) = NaN%
L23_mean_event_area_neurop_avg(3,4) = L23_mean_event_area_neurop_all(17,1)%
L23_mean_event_area_neurop_avg(3,5) = L23_mean_event_area_neurop_all(18,1)
L23_mean_event_area_neurop_avg(3,6) = NaN

L23_mean_event_area_neurop_avg(4,1) = NaN
L23_mean_event_area_neurop_avg(4,2) = L23_mean_event_area_neurop_all(20,1)
L23_mean_event_area_neurop_avg(4,3) = mean(L23_mean_event_area_neurop_all(21:22,1))
L23_mean_event_area_neurop_avg(4,4) = mean(L23_mean_event_area_neurop_all(23:24,1))
L23_mean_event_area_neurop_avg(4,5) = L23_mean_event_area_neurop_all(25,1)
L23_mean_event_area_neurop_avg(4,6) = NaN

L23_mean_event_area_neurop_avg(5,1) = mean(L23_mean_event_area_neurop_all(27:29,1))
L23_mean_event_area_neurop_avg(5,2) = L23_mean_event_area_neurop_all(30,1)
L23_mean_event_area_neurop_avg(5,3) = mean(L23_mean_event_area_neurop_all(31:32,1))
L23_mean_event_area_neurop_avg(5,4) = L23_mean_event_area_neurop_all(33,1)
L23_mean_event_area_neurop_avg(5,5) = mean(L23_mean_event_area_neurop_all(34:35,1))
L23_mean_event_area_neurop_avg(5,6) = NaN

L23_mean_event_area_neurop_avg(6,1) = L23_mean_event_area_neurop_all(37,1)
L23_mean_event_area_neurop_avg(6,2) = L23_mean_event_area_neurop_all(38,1)
L23_mean_event_area_neurop_avg(6,3) = NaN
L23_mean_event_area_neurop_avg(6,4) = mean(L23_mean_event_area_neurop_all(39:40,1))
L23_mean_event_area_neurop_avg(6,5) = mean(L23_mean_event_area_neurop_all(41:42,1))
L23_mean_event_area_neurop_avg(6,6) = NaN

L23_mean_event_area_neurop_avg(7,1) = mean(L23_mean_event_area_neurop_all(44:46,1))
L23_mean_event_area_neurop_avg(7,2) = L23_mean_event_area_neurop_all(47,1)
L23_mean_event_area_neurop_avg(7,3) = mean(L23_mean_event_area_neurop_all(48:49,1))
L23_mean_event_area_neurop_avg(7,4) = L23_mean_event_area_neurop_all(50,1)
L23_mean_event_area_neurop_avg(7,5) = mean(L23_mean_event_area_neurop_all(51:54,1))
L23_mean_event_area_neurop_avg(7,6) = NaN

L23_mean_event_area_neurop_avg(8,1) = L23_mean_event_area_neurop_all(56,1)
L23_mean_event_area_neurop_avg(8,2) = L23_mean_event_area_neurop_all(57,1)
L23_mean_event_area_neurop_avg(8,3) = L23_mean_event_area_neurop_all(58,1)
L23_mean_event_area_neurop_avg(8,4) = mean(L23_mean_event_area_neurop_all(59:60,1))
L23_mean_event_area_neurop_avg(8,5) = mean(L23_mean_event_area_neurop_all(61:62,1))
L23_mean_event_area_neurop_avg(8,6) = NaN

L23_mean_event_area_neurop_avg(9,1) = L23_mean_event_area_neurop_all(63,1)
L23_mean_event_area_neurop_avg(9,2) = NaN
L23_mean_event_area_neurop_avg(9,3) = L23_mean_event_area_neurop_all(64,1)
L23_mean_event_area_neurop_avg(9,4) = L23_mean_event_area_neurop_all(65,1)
L23_mean_event_area_neurop_avg(9,5) = mean(L23_mean_event_area_neurop_all(66:68,1))
L23_mean_event_area_neurop_avg(9,6) = NaN

L23_mean_event_area_neurop_avg(10,1) = L23_mean_event_area_neurop_all(69,1)
L23_mean_event_area_neurop_avg(10,2) = L23_mean_event_area_neurop_all(70,1)
L23_mean_event_area_neurop_avg(10,3) = mean(L23_mean_event_area_neurop_all(71:72,1))
L23_mean_event_area_neurop_avg(10,4) = mean(L23_mean_event_area_neurop_all(73:74,1))
L23_mean_event_area_neurop_avg(10,5) = mean(L23_mean_event_area_neurop_all(75:77,1))
L23_mean_event_area_neurop_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_event_area_neurop_avg(:,6)
% data2 = L23_mean_event_area_neurop_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_event_area_neurop_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_event_area_neurop_avg(:,1)
data2 = L23_mean_event_area_neurop_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin1.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_event_area_neurop_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_event_area_neurop_avg(:,1)
data2 = L23_mean_event_area_neurop_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin2.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_event_area_neurop_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_event_area_neurop_avg(:,1)
data2 = L23_mean_event_area_neurop_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin3.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_event_area_neurop_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_event_area_neurop_avg(:,1)
data2 = L23_mean_event_area_neurop_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin4.stats = ss;
set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_event_area_neurop_avg_BL_vs_bin4' '.pdf'], 'pdf')





param = 7


L23_mean_event_area_cells_binned_all = highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(:,param);

L23_mean_event_area_cells_binned_avg(1,1) = L23_mean_event_area_cells_binned_all(2,1)
L23_mean_event_area_cells_binned_avg(1,2) = L23_mean_event_area_cells_binned_all(3,1)
L23_mean_event_area_cells_binned_avg(1,3) = NaN
L23_mean_event_area_cells_binned_avg(1,4) = mean(L23_mean_event_area_cells_binned_all(4:5,1))
L23_mean_event_area_cells_binned_avg(1,5) = mean(L23_mean_event_area_cells_binned_all(6:7,1))
L23_mean_event_area_cells_binned_avg(1,6) = NaN

L23_mean_event_area_cells_binned_avg(2,1) = mean(L23_mean_event_area_cells_binned_all(9:11,1))
L23_mean_event_area_cells_binned_avg(2,2) = L23_mean_event_area_cells_binned_all(12,1)
L23_mean_event_area_cells_binned_avg(2,3) = NaN
L23_mean_event_area_cells_binned_avg(2,4) = L23_mean_event_area_cells_binned_all(13,1)
L23_mean_event_area_cells_binned_avg(2,5) = L23_mean_event_area_cells_binned_all(14,1)
L23_mean_event_area_cells_binned_avg(2,6) = NaN

L23_mean_event_area_cells_binned_avg(3,1) = L23_mean_event_area_cells_binned_all(15,1)
L23_mean_event_area_cells_binned_avg(3,2) = L23_mean_event_area_cells_binned_all(16,1)
L23_mean_event_area_cells_binned_avg(3,3) = NaN%
L23_mean_event_area_cells_binned_avg(3,4) = L23_mean_event_area_cells_binned_all(17,1)%
L23_mean_event_area_cells_binned_avg(3,5) = L23_mean_event_area_cells_binned_all(18,1)
L23_mean_event_area_cells_binned_avg(3,6) = NaN

L23_mean_event_area_cells_binned_avg(4,1) = NaN
L23_mean_event_area_cells_binned_avg(4,2) = L23_mean_event_area_cells_binned_all(20,1)
L23_mean_event_area_cells_binned_avg(4,3) = mean(L23_mean_event_area_cells_binned_all(21:22,1))
L23_mean_event_area_cells_binned_avg(4,4) = mean(L23_mean_event_area_cells_binned_all(23:24,1))
L23_mean_event_area_cells_binned_avg(4,5) = L23_mean_event_area_cells_binned_all(25,1)
L23_mean_event_area_cells_binned_avg(4,6) = NaN

L23_mean_event_area_cells_binned_avg(5,1) = mean(L23_mean_event_area_cells_binned_all(27:29,1))
L23_mean_event_area_cells_binned_avg(5,2) = L23_mean_event_area_cells_binned_all(30,1)
L23_mean_event_area_cells_binned_avg(5,3) = mean(L23_mean_event_area_cells_binned_all(31:32,1))
L23_mean_event_area_cells_binned_avg(5,4) = L23_mean_event_area_cells_binned_all(33,1)
L23_mean_event_area_cells_binned_avg(5,5) = mean(L23_mean_event_area_cells_binned_all(34:35,1))
L23_mean_event_area_cells_binned_avg(5,6) = NaN

L23_mean_event_area_cells_binned_avg(6,1) = L23_mean_event_area_cells_binned_all(37,1)
L23_mean_event_area_cells_binned_avg(6,2) = L23_mean_event_area_cells_binned_all(38,1)
L23_mean_event_area_cells_binned_avg(6,3) = NaN
L23_mean_event_area_cells_binned_avg(6,4) = mean(L23_mean_event_area_cells_binned_all(39:40,1))
L23_mean_event_area_cells_binned_avg(6,5) = mean(L23_mean_event_area_cells_binned_all(41:42,1))
L23_mean_event_area_cells_binned_avg(6,6) = NaN

L23_mean_event_area_cells_binned_avg(7,1) = mean(L23_mean_event_area_cells_binned_all(44:46,1))
L23_mean_event_area_cells_binned_avg(7,2) = L23_mean_event_area_cells_binned_all(47,1)
L23_mean_event_area_cells_binned_avg(7,3) = mean(L23_mean_event_area_cells_binned_all(48:49,1))
L23_mean_event_area_cells_binned_avg(7,4) = L23_mean_event_area_cells_binned_all(50,1)
L23_mean_event_area_cells_binned_avg(7,5) = mean(L23_mean_event_area_cells_binned_all(51:54,1))
L23_mean_event_area_cells_binned_avg(7,6) = NaN

L23_mean_event_area_cells_binned_avg(8,1) = L23_mean_event_area_cells_binned_all(56,1)
L23_mean_event_area_cells_binned_avg(8,2) = L23_mean_event_area_cells_binned_all(57,1)
L23_mean_event_area_cells_binned_avg(8,3) = L23_mean_event_area_cells_binned_all(58,1)
L23_mean_event_area_cells_binned_avg(8,4) = mean(L23_mean_event_area_cells_binned_all(59:60,1))
L23_mean_event_area_cells_binned_avg(8,5) = mean(L23_mean_event_area_cells_binned_all(61:62,1))
L23_mean_event_area_cells_binned_avg(8,6) = NaN

L23_mean_event_area_cells_binned_avg(9,1) = L23_mean_event_area_cells_binned_all(63,1)
L23_mean_event_area_cells_binned_avg(9,2) = NaN
L23_mean_event_area_cells_binned_avg(9,3) = L23_mean_event_area_cells_binned_all(64,1)
L23_mean_event_area_cells_binned_avg(9,4) = L23_mean_event_area_cells_binned_all(65,1)
L23_mean_event_area_cells_binned_avg(9,5) = mean(L23_mean_event_area_cells_binned_all(66:68,1))
L23_mean_event_area_cells_binned_avg(9,6) = NaN

L23_mean_event_area_cells_binned_avg(10,1) = L23_mean_event_area_cells_binned_all(69,1)
L23_mean_event_area_cells_binned_avg(10,2) = L23_mean_event_area_cells_binned_all(70,1)
L23_mean_event_area_cells_binned_avg(10,3) = mean(L23_mean_event_area_cells_binned_all(71:72,1))
L23_mean_event_area_cells_binned_avg(10,4) = mean(L23_mean_event_area_cells_binned_all(73:74,1))
L23_mean_event_area_cells_binned_avg(10,5) = mean(L23_mean_event_area_cells_binned_all(75:77,1))
L23_mean_event_area_cells_binned_avg(10,6) = NaN


 close all
% identifiers1 = {'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA';'pre-BSA'}
% identifiers2 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
% data1 = L23_mean_event_area_cells_binned_avg(:,6)
% data2 = L23_mean_event_area_cells_binned_avg(:,1)
% for k = [10 9 8 7 6 5 4 3 2 1]
%     if isnan(data1(k,1)) || isnan(data2(k,1))
%        data1(k,:) = [];
%        data2(k,:) = [];
%        identifiers1(k,:) = [];
%        identifiers2(k,:) = [];
%     end
% end
% identifiers = cat(1,identifiers1,identifiers2)
% data = cat(1,data1,data2)
% figure(89)
% set(gcf,'color','white')
% [ss] = FscatJit2(identifiers, data,'Y');
% chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BSA_vs_BL.stats = ss;
% set(gca,'FontSize',24)
% set(gca,'FontName','Arial')
% saveas(89,['L23_mean_event_area_cells_binned_avg_BSA_vs_BL' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1';'TeNT1'}
data1 = L23_mean_event_area_cells_binned_avg(:,1)
data2 = L23_mean_event_area_cells_binned_avg(:,2)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(90)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin1.stats = ss;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin1.identifiers = identifiers;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin1.data = data;

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(90,['L23_mean_event_area_cells_binned_avg_BL_vs_bin1' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2';'TeNT2'}
data1 = L23_mean_event_area_cells_binned_avg(:,1)
data2 = L23_mean_event_area_cells_binned_avg(:,3)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(91)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin2.stats = ss;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin2.identifiers = identifiers;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin2.data = data;

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(91,['L23_mean_event_area_cells_binned_avg_BL_vs_bin2' '.pdf'], 'pdf')

close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3';'TeNT3'}
data1 = L23_mean_event_area_cells_binned_avg(:,1)
data2 = L23_mean_event_area_cells_binned_avg(:,4)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(92)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin3.stats = ss;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin3.identifiers = identifiers;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin3.data = data;

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(92,['L23_mean_event_area_cells_binned_avg_BL_vs_bin3' '.pdf'], 'pdf')


close all
identifiers1 = {'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL';'BL'}
identifiers2 = {'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4';'TeNT4'}
data1 = L23_mean_event_area_cells_binned_avg(:,1)
data2 = L23_mean_event_area_cells_binned_avg(:,5)
for k = [10 9 8 7 6 5 4 3 2 1]
    if isnan(data1(k,1)) || isnan(data2(k,1))
       data1(k,:) = [];
       data2(k,:) = [];
       identifiers1(k,:) = [];
       identifiers2(k,:) = [];
    end
end
identifiers = cat(1,identifiers1,identifiers2)
data = cat(1,data1,data2)
figure(93)
set(gcf,'color','white')
[ss] = FscatJit2(identifiers, data,'Y');
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin4.stats = ss;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin4.identifiers = identifiers;
chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin4.data = data;

set(gca,'FontSize',24)
set(gca,'FontName','Arial')
saveas(93,['L23_mean_event_area_cells_binned_avg_BL_vs_bin4' '.pdf'], 'pdf')





% make heatmaps for 

% cells layer 2/3

HM_cells_L23(1,1) = ...
    chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_DF_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(1,2) = 0
HM_cells_L23(2,1) = ...
    chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(2,2) = ...
    chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_evsps_cells_binned_avg.BL_vs_bin3.stats{1,2}
HM_cells_L23(3,1) = ...
    chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_length_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(3,2) = 0
HM_cells_L23(4,1) = ...
    chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_amplitude_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(4,2) = 0
HM_cells_L23(5,1) =   ...
    chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_event_area_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(5,2) = 0
HM_cells_L23(6,1) = ...
    chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_clusters_p_area_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(6,2) = 0
HM_cells_L23(7,1) = ...
    chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_nodes_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(7,2) = 0
HM_cells_L23(8,1) = 0
HM_cells_L23(8,2) = 0
HM_cells_L23(9,1) = 0
HM_cells_L23(9,2) = 0
HM_cells_L23(10,1) = ...
    chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_overlap_index_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L23(10,2) = 0
HM_cells_L23(11,1) = 0
HM_cells_L23(11,2) = 0

figure(789)
imagesc(HM_cells_L23);
colormap(JM_20250701), colorbar



%cells layer 4

HM_cells_L4(1,1) = ...
    chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(1,2) = ...
    chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_DF_cells_binned_avg.BL_vs_bin3.stats{1,2}
HM_cells_L4(2,1) = ...
    chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_evsps_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(2,2) = 0
HM_cells_L4(3,1) = ...
    chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_length_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(3,2) = 0
HM_cells_L4(4,1) = 0
HM_cells_L4(4,2) = ...
    chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_amplitude_cells_binned_avg.BL_vs_bin3.stats{1,2}
HM_cells_L4(5,1) = ...
    chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(5,2) = ...
    chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_mean_event_area_cell_binned_avg.BL_vs_bin3.stats{1,2}
HM_cells_L4(6,1) = ...
    chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_num_clusts_norm_by_FOV_squm_pre_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(6,2) = 0
HM_cells_L4(7,1) = ...
    chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(7,2) = ...
    chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_nodes_cells_binned_avg.BL_vs_bin3.stats{1,2}
HM_cells_L4(8,1) = ...
    chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_avg_area_per_module_pre_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(8,2) = 0
HM_cells_L4(9,1) = ...
    chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_avg_dens_per_module_pre_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(9,2) = 0
HM_cells_L4(10,1) = ...
    chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_overlap_index_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(10,2) = 0
HM_cells_L4(11,1) = ...
    chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin2.stats{1,2}
HM_cells_L4(11,2) = ...
    chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_synchr_binned_avg.BL_vs_bin3.stats{1,2}

figure(790)
imagesc(HM_cells_L4);
colormap(JM_20250701), colorbar

%neurop layer 2/3

HM_neurop_L23(1,1) = ...
    chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin2.stats{1,2}
HM_neurop_L23(1,2) = ...
    chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_DF_neurop_avg.BL_vs_bin3.stats{1,2}
HM_neurop_L23(2,1) = 0
HM_neurop_L23(2,2) = 0
HM_neurop_L23(3,1) = ...
    chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_length_neurop_avg.BL_vs_bin2.stats{1,2}
HM_neurop_L23(3,2) = 0
HM_neurop_L23(4,1) = ...
    chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_amplitude_neurop_avg.BL_vs_bin2.stats{1,2}
HM_neurop_L23(4,2) = 0
HM_neurop_L23(5,1) = ...
    chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin2.stats{1,2}
HM_neurop_L23(5,2) = ...
    chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin3.stats{2,2}/...
    chronic_changes_analysis.paired.L23_mean_event_area_neurop_avg.BL_vs_bin3.stats{1,2}

figure(791)
imagesc(HM_neurop_L23);
colormap(JM_20250701), colorbar



%neurop layer 4

HM_neurop_L4(1,1) = 0
HM_neurop_L4(1,2) = 0
HM_neurop_L4(2,1) = 0
HM_neurop_L4(2,2) = 0
HM_neurop_L4(3,1) = ...
 chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin2.stats{2,2}/...
    chronic_changes_analysis.paired.L4_mean_length_neurop_binned_avg.BL_vs_bin2.stats{1,2}
HM_neurop_L4(3,2) = 0
HM_neurop_L4(4,1) = 0
HM_neurop_L4(4,2) = 0
HM_neurop_L4(5,1) = 0
HM_neurop_L4(5,2) = 0


figure(792)
imagesc(HM_neurop_L4);
colormap(JM_20250701), colorbar









