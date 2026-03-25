


h = highdose.EEGsunified.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens

a=1
b=1
for j = 1:size(h,1)
    if h(j,1)<0
        EEG_BL(a,1:6) = h(j,18:23);
        a=a+1
    else
        EEG_post(b,1:6) = h(j,18:23);
        b=b+1
    end
end


Nothing(1:44,1) = EEG_BL(:,1)
Nothing(1:92,2) = EEG_post(:,1)
Artifacts(1:44,1) = EEG_BL(:,2)
Artifacts(1:92,2) = EEG_post(:,2)
SWDs(1:44,1) = EEG_BL(:,3)
SWDs(1:92,2) = EEG_post(:,3)
Seizures(1:44,1) = EEG_BL(:,4)
Seizures(1:92,2) = EEG_post(:,4)
Int_spikes(1:44,1) = EEG_BL(:,5)
Int_spikes(1:92,2) = EEG_post(:,5)
Others(1:44,1) = EEG_BL(:,6)
Others(1:92,2) = EEG_post(:,6)
Nothing(45:92,1) = NaN
Artifacts(45:92,1) = NaN
SWDs(45:92,1) = NaN
Seizures(45:92,1) = NaN
Int_spikes(45:92,1) = NaN
Others(45:92,1) = NaN

[p,h,stats] = ranksum(Nothing(:,1),Nothing(:,2))
EEG_20251101.Nothing.p = p
EEG_20251101.Nothing.h = h
EEG_20251101.Nothing.stats = stats

[p,h,stats] = ranksum(Artifacts(:,1),Artifacts(:,2))
EEG_20251101.Artifacts.p = p
EEG_20251101.Artifacts.h = h
EEG_20251101.Artifacts.stats = stats

[p,h,stats] = ranksum(SWDs(:,1),SWDs(:,2))
EEG_20251101.SWDs.p = p
EEG_20251101.SWDs.h = h
EEG_20251101.SWDs.stats = stats

[p,h,stats] = ranksum(Seizures(:,1),Seizures(:,2))
EEG_20251101.Seizures.p = p
EEG_20251101.Seizures.h = h
EEG_20251101.Seizures.stats = stats

[p,h,stats] = ranksum(Int_spikes(:,1),Int_spikes(:,2))
EEG_20251101.Int_spikes.p = p
EEG_20251101.Int_spikes.h = h
EEG_20251101.Int_spikes.stats = stats

[p,h,stats] = ranksum(Others(:,1),Others(:,2))
EEG_20251101.Others.p = p
EEG_20251101.Others.h = h
EEG_20251101.Others.stats = stats


EEG_20251101.Nothing.mean_BL = mean(Nothing(1:44,1))
EEG_20251101.Nothing.mean_post = mean(Nothing(:,2))
EEG_20251101.Nothing.sem_BL = std(Nothing(1:44,1))/sqrt(44)
EEG_20251101.Nothing.sem_post = std(Nothing(:,2))/sqrt(92)

EEG_20251101.Artifacts.mean_BL = mean(Artifacts(1:44,1))
EEG_20251101.Artifacts.mean_post = mean(Artifacts(:,2))
EEG_20251101.Artifacts.sem_BL = std(Artifacts(1:44,1))/sqrt(44)
EEG_20251101.Artifacts.sem_post = std(Artifacts(:,2))/sqrt(92)

EEG_20251101.SWDs.mean_BL = mean(SWDs(1:44,1))
EEG_20251101.SWDs.mean_post = mean(SWDs(:,2))
EEG_20251101.SWDs.sem_BL = std(SWDs(1:44,1))/sqrt(44)
EEG_20251101.SWDs.sem_post = std(SWDs(:,2))/sqrt(92)

EEG_20251101.seizures.mean_BL = mean(Seizures(1:44,1))
EEG_20251101.seizures.mean_post = mean(Seizures(:,2))
EEG_20251101.seizures.sem_BL = std(Seizures(1:44,1))/sqrt(44)
EEG_20251101.seizures.sem_post = std(Seizures(:,2))/sqrt(92)

EEG_20251101.Int_spikes.mean_BL = mean(Int_spikes(1:44,1))
EEG_20251101.Int_spikes.mean_post = mean(Int_spikes(:,2))
EEG_20251101.Int_spikes.sem_BL = std(Int_spikes(1:44,1))/sqrt(44)
EEG_20251101.Int_spikes.sem_post = std(Int_spikes(:,2))/sqrt(92)

EEG_20251101.Others.mean_BL = mean(Others(1:44,1))
EEG_20251101.Others.mean_post = mean(Others(:,2))
EEG_20251101.Others.sem_BL = std(Others(1:44,1))/sqrt(44)
EEG_20251101.Others.sem_post = std(Others(:,2))/sqrt(92)


save EEG_20251101.mat EEG_20251101