


clear highdose lowdose

%Low-dose L23
a=1
b=1;
c=1;
d=1;
%clear caso casa casb mso msq
for j = [1,3,4,5,6,7,8,9,24,25]
    %
    fuf = size(animal_struct_fixweight(j).lowdose.L23.consolidated,2)
    
    msnbe = [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_synchr]'
    
    cc = size(msnbe,1)
  
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,1)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated(1,fuf-cc+1:fuf).days_of_TeT]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,2)= msnbe
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,3)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_DF_cell]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,13)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_DF_neurop]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,4)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_events_per_sec_cell]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,14)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_events_per_sec_neurop]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,5)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_length_ms_cell]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,15)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_length_ms_neurop]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,6)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_amplitude_cell]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,16)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_amplitude_neurop]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,7)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_area_cell]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,17)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.mean_mean_event_area_neurop]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,8)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.overlap_index]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,9)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.num_clusts_norm_by_FOV_squm_pre]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,10)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.avg_nodes_per_module_pre]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,11)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.avg_area_per_module_pre]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,12)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.avg_dens_per_module_pre]'
    
    
  
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,18)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.nothing_per_min]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,19)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.artifacts_per_min]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,20)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.SW_per_min]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,21)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.seizures_per_min]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,22)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.int_spikes_per_min]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,23)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.others_per_min]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,24)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_high_perc_others]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,25)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_high_perc_seizures]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,26)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_high_perc_SWs]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,27)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_high_perc_int_spikes]'
    
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,28)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_low_perc_others]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,29)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_low_perc_seizures]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,30)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_low_perc_SWs]'
    lowdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,31)= ...
        [animal_struct_fixweight(j).lowdose.L23.consolidated.ict_low_perc_int_spikes]'
    
    c=c+cc
    
    
    
    
    
end


%high-dose L23
a=1
b=1;
c=1;
d=1;
clear highdose %caso casa casb mso msq
for j = [11,12,14,16,17,19,20,21,22,23]
    %

    fuf = size(animal_struct_fixweight(j).highdose.L23.consolidated,2)
    
    msnbe = [animal_struct_fixweight(j).highdose.L23.consolidated.mean_synchr]'
    
    cc = size(msnbe,1)
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,1)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated(1,fuf-cc+1:fuf).days_of_TeT]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,2)= msnbe;
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,3)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_DF_cell]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,13)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_DF_neurop]'
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,4)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_events_per_sec_cell]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,14)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_events_per_sec_neurop]'
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,5)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_length_ms_cell]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,15)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_length_ms_neurop]'
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,6)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_amplitude_cell]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,16)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_amplitude_neurop]'
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,7)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_area_cell]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,17)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.mean_mean_event_area_neurop]'
    
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,8)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.overlap_index]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,9)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.num_clusts_norm_by_FOV_squm_pre]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,10)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.avg_nodes_per_module_pre]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,11)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.avg_area_per_module_pre]'
    highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,12)= ...
        [animal_struct_fixweight(j).highdose.L23.consolidated.avg_dens_per_module_pre]'

  
    
    c=c+cc
    
end





%high-dose L4
a=1
b=1;
c=1;
d=1;
%clear caso casa casb mso msq
for j = [11,16,19,20,21,23]
    %
    
    fuf = size(animal_struct_fixweight(j).highdose.L4.consolidated,2)
    
    msnbe = [animal_struct_fixweight(j).highdose.L4.consolidated.mean_synchr]'
    
    cc = size(msnbe,1)
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,1)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated(1,fuf-cc+1:fuf).days_of_TeT]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,2)= msnbe
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,3)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_DF_cell]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,13)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_DF_neurop]'
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,4)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_events_per_sec_cell]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,14)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_events_per_sec_neurop]'
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,5)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_length_ms_cell]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,15)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_length_ms_neurop]'
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,6)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_amplitude_cell]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,16)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_amplitude_neurop]'
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,7)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_area_cell]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,17)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.mean_mean_event_area_neurop]'
    
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,8)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.overlap_index]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,9)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.num_clusts_norm_by_FOV_squm_pre]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,10)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.avg_nodes_per_module_pre]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,11)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.avg_area_per_module_pre]'
    highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens(c:c+cc-1,12)= ...
        [animal_struct_fixweight(j).highdose.L4.consolidated.avg_dens_per_module_pre]'


 
    c=c+cc
 
    
end


a=1
b=1
c=1
d=1

highdose.L23.sorted_activity_params.unnormed = sortrows(highdose.L23.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens);
highdose.L4.sorted_activity_params.unnormed = sortrows(highdose.L4.unnormed.meansync_DF_evsps_lengt_ampl_area_overl_numclus_node_arem_dens);


gc1 = lowdose.L23.sorted_activity_params.unnormed
gc2 = highdose.L23.sorted_activity_params.unnormed
gc3 = highdose.L4.sorted_activity_params.unnormed


%mean_syncr
highdose.L23.binned.unnormed_mean_syncr=0
highdose.L4.binned.unnormed_mean_syncr=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_syncr(1:h1,1) = gc2(1:h1,2);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_syncr(1:h2,2) = gc2(h1+1:h1+h2,2);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_syncr(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,2);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_syncr(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,2);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_syncr(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,2);


xc = size(highdose.L23.binned.unnormed_mean_syncr,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_syncr(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_syncr(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_syncr(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_syncr(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_syncr(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_syncr(1:h1,1) = gc3(1:h1,2);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_syncr(1:h2,2) = gc3(h1+1:h1+h2,2);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_syncr(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,2);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_syncr(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,2);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_syncr(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,2);


xc = size(highdose.L4.binned.unnormed_mean_syncr,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_syncr(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_syncr(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_syncr(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_syncr(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_syncr(h5+1:xc,5) = NaN;
end


%mean_DF_cell
% lowdose.L23.binned.unnormed_mean_DF_cell=0
highdose.L23.binned.unnormed_mean_DF_cell=0
highdose.L4.binned.unnormed_mean_DF_cell=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_DF_cell(1:h1,1) = gc2(1:h1,3);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_DF_cell(1:h2,2) = gc2(h1+1:h1+h2,3);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_DF_cell(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,3);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_DF_cell(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,3);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_DF_cell(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,3);


xc = size(highdose.L23.binned.unnormed_mean_DF_cell,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_DF_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_DF_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_DF_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_DF_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_DF_cell(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_DF_cell(1:h1,1) = gc3(1:h1,3);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_DF_cell(1:h2,2) = gc3(h1+1:h1+h2,3);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_DF_cell(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,3);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_DF_cell(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,3);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_DF_cell(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,3);


xc = size(highdose.L4.binned.unnormed_mean_DF_cell,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_DF_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_DF_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_DF_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_DF_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_DF_cell(h5+1:xc,5) = NaN;
end

highdose.L23.binned.unnormed_mean_DF_neurop=0
highdose.L4.binned.unnormed_mean_DF_neurop=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_DF_neurop(1:h1,1) = gc2(1:h1,13);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_DF_neurop(1:h2,2) = gc2(h1+1:h1+h2,13);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_DF_neurop(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,13);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_DF_neurop(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,13);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_DF_neurop(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,13);


xc = size(highdose.L23.binned.unnormed_mean_DF_neurop,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_DF_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_DF_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_DF_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_DF_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_DF_neurop(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_DF_neurop(1:h1,1) = gc3(1:h1,13);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_DF_neurop(1:h2,2) = gc3(h1+1:h1+h2,13);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_DF_neurop(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,13);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_DF_neurop(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,13);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_DF_neurop(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,13);


xc = size(highdose.L4.binned.unnormed_mean_DF_neurop,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_DF_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_DF_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_DF_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_DF_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_DF_neurop(h5+1:xc,5) = NaN;
end

highdose.L23.binned.unnormed_mean_evsps_cell=0
highdose.L4.binned.unnormed_mean_evsps_cell=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_evsps_cell(1:h1,1) = gc2(1:h1,4);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_evsps_cell(1:h2,2) = gc2(h1+1:h1+h2,4);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_evsps_cell(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,4);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_evsps_cell(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,4);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_evsps_cell(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,4);


xc = size(highdose.L23.binned.unnormed_mean_evsps_cell,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_evsps_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_evsps_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_evsps_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_evsps_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_evsps_cell(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_evsps_cell(1:h1,1) = gc3(1:h1,4);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_evsps_cell(1:h2,2) = gc3(h1+1:h1+h2,4);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_evsps_cell(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,4);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_evsps_cell(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,4);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_evsps_cell(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,4);


xc = size(highdose.L4.binned.unnormed_mean_evsps_cell,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_evsps_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_evsps_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_evsps_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_evsps_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_evsps_cell(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_evsps_neurop=0
highdose.L4.binned.unnormed_mean_evsps_neurop=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_evsps_neurop(1:h1,1) = gc2(1:h1,14);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_evsps_neurop(1:h2,2) = gc2(h1+1:h1+h2,14);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_evsps_neurop(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,14);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_evsps_neurop(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,14);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_evsps_neurop(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,14);


xc = size(highdose.L23.binned.unnormed_mean_evsps_neurop,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_evsps_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_evsps_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_evsps_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_evsps_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_evsps_neurop(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_evsps_neurop(1:h1,1) = gc3(1:h1,14);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_evsps_neurop(1:h2,2) = gc3(h1+1:h1+h2,14);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_evsps_neurop(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,14);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_evsps_neurop(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,14);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_evsps_neurop(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,14);


xc = size(highdose.L4.binned.unnormed_mean_evsps_neurop,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_evsps_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_evsps_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_evsps_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_evsps_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_evsps_neurop(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_lengt_cell=0
highdose.L4.binned.unnormed_mean_lengt_cell=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_lengt_cell(1:h1,1) = gc2(1:h1,5);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_lengt_cell(1:h2,2) = gc2(h1+1:h1+h2,5);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_lengt_cell(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,5);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_lengt_cell(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,5);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_lengt_cell(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,5);


xc = size(highdose.L23.binned.unnormed_mean_lengt_cell,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_lengt_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_lengt_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_lengt_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_lengt_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_lengt_cell(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_lengt_cell(1:h1,1) = gc3(1:h1,5);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_lengt_cell(1:h2,2) = gc3(h1+1:h1+h2,5);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_lengt_cell(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,5);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_lengt_cell(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,5);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_lengt_cell(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,5);


xc = size(highdose.L4.binned.unnormed_mean_lengt_cell,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_lengt_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_lengt_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_lengt_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_lengt_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_lengt_cell(h5+1:xc,5) = NaN;
end
% 
highdose.L23.binned.unnormed_mean_lengt_neurop=0
highdose.L4.binned.unnormed_mean_lengt_neurop=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_lengt_neurop(1:h1,1) = gc2(1:h1,15);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_lengt_neurop(1:h2,2) = gc2(h1+1:h1+h2,15);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_lengt_neurop(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,15);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_lengt_neurop(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,15);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_lengt_neurop(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,15);


xc = size(highdose.L23.binned.unnormed_mean_lengt_neurop,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_lengt_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_lengt_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_lengt_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_lengt_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_lengt_neurop(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_lengt_neurop(1:h1,1) = gc3(1:h1,15);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_lengt_neurop(1:h2,2) = gc3(h1+1:h1+h2,15);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_lengt_neurop(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,15);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_lengt_neurop(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,15);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_lengt_neurop(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,15);


xc = size(highdose.L4.binned.unnormed_mean_lengt_neurop,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_lengt_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_lengt_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_lengt_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_lengt_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_lengt_neurop(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_ampl_cell=0
highdose.L4.binned.unnormed_mean_ampl_cell=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_ampl_cell(1:h1,1) = gc2(1:h1,6);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_ampl_cell(1:h2,2) = gc2(h1+1:h1+h2,6);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_ampl_cell(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,6);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_ampl_cell(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,6);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_ampl_cell(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,6);


xc = size(highdose.L23.binned.unnormed_mean_ampl_cell,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_ampl_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_ampl_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_ampl_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_ampl_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_ampl_cell(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_ampl_cell(1:h1,1) = gc3(1:h1,6);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_ampl_cell(1:h2,2) = gc3(h1+1:h1+h2,6);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_ampl_cell(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,6);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_ampl_cell(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,6);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_ampl_cell(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,6);


xc = size(highdose.L4.binned.unnormed_mean_ampl_cell,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_ampl_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_ampl_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_ampl_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_ampl_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_ampl_cell(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_ampl_neurop=0
highdose.L4.binned.unnormed_mean_ampl_neurop=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_ampl_neurop(1:h1,1) = gc2(1:h1,16);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_ampl_neurop(1:h2,2) = gc2(h1+1:h1+h2,16);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_ampl_neurop(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,16);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_ampl_neurop(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,16);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_ampl_neurop(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,16);


xc = size(highdose.L23.binned.unnormed_mean_ampl_neurop,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_ampl_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_ampl_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_ampl_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_ampl_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_ampl_neurop(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_ampl_neurop(1:h1,1) = gc3(1:h1,16);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_ampl_neurop(1:h2,2) = gc3(h1+1:h1+h2,16);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_ampl_neurop(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,16);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_ampl_neurop(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,16);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_ampl_neurop(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,16);


xc = size(highdose.L4.binned.unnormed_mean_ampl_neurop,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_ampl_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_ampl_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_ampl_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_ampl_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_ampl_neurop(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_area_cell=0
highdose.L4.binned.unnormed_mean_area_cell=0
% 
hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_area_cell(1:h1,1) = gc2(1:h1,7);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_area_cell(1:h2,2) = gc2(h1+1:h1+h2,7);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_area_cell(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,7);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_area_cell(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,7);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_area_cell(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,7);


xc = size(highdose.L23.binned.unnormed_mean_area_cell,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_area_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_area_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_area_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_area_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_area_cell(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_area_cell(1:h1,1) = gc3(1:h1,7);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_area_cell(1:h2,2) = gc3(h1+1:h1+h2,7);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_area_cell(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,7);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_area_cell(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,7);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_area_cell(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,7);


xc = size(highdose.L4.binned.unnormed_mean_area_cell,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_area_cell(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_area_cell(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_area_cell(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_area_cell(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_area_cell(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_area_neurop=0
highdose.L4.binned.unnormed_mean_area_neurop=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_area_neurop(1:h1,1) = gc2(1:h1,17);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_area_neurop(1:h2,2) = gc2(h1+1:h1+h2,17);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_area_neurop(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,17);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_area_neurop(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,17);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_area_neurop(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,17);

xc = size(highdose.L23.binned.unnormed_mean_area_neurop,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_area_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_area_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_area_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_area_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_area_neurop(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_area_neurop(1:h1,1) = gc3(1:h1,17);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_area_neurop(1:h2,2) = gc3(h1+1:h1+h2,17);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_area_neurop(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,17);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_area_neurop(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,17);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_area_neurop(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,17);


xc = size(highdose.L4.binned.unnormed_mean_area_neurop,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_area_neurop(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_area_neurop(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_area_neurop(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_area_neurop(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_area_neurop(h5+1:xc,5) = NaN;
end
% 


highdose.L23.binned.unnormed_mean_overlap=0
highdose.L4.binned.unnormed_mean_overlap=0
% 


hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_overlap(1:h1,1) = gc2(1:h1,8);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_overlap(1:h2,2) = gc2(h1+1:h1+h2,8);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_overlap(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,8);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_overlap(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,8);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_overlap(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,8);


xc = size(highdose.L23.binned.unnormed_mean_overlap,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_overlap(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_overlap(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_overlap(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_overlap(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_overlap(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_overlap(1:h1,1) = gc3(1:h1,8);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_overlap(1:h2,2) = gc3(h1+1:h1+h2,8);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_overlap(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,8);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_overlap(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,8);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_overlap(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,8);


xc = size(highdose.L4.binned.unnormed_mean_overlap,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_overlap(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_overlap(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_overlap(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_overlap(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_overlap(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_numclus=0
highdose.L4.binned.unnormed_mean_numclus=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_numclus(1:h1,1) = gc2(1:h1,9);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_numclus(1:h2,2) = gc2(h1+1:h1+h2,9);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_numclus(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,9);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_numclus(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,9);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_numclus(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,9);


xc = size(highdose.L23.binned.unnormed_mean_numclus,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_numclus(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_numclus(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_numclus(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_numclus(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_numclus(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_numclus(1:h1,1) = gc3(1:h1,9);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_numclus(1:h2,2) = gc3(h1+1:h1+h2,9);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_numclus(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,9);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_numclus(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,9);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_numclus(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,9);


xc = size(highdose.L4.binned.unnormed_mean_numclus,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_numclus(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_numclus(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_numclus(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_numclus(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_numclus(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_node=0
highdose.L4.binned.unnormed_mean_node=0
% 

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_node(1:h1,1) = gc2(1:h1,10);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_node(1:h2,2) = gc2(h1+1:h1+h2,10);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_node(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,10);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_node(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,10);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_node(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,10);


xc = size(highdose.L23.binned.unnormed_mean_node,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_node(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_node(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_node(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_node(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_node(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_node(1:h1,1) = gc3(1:h1,10);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_node(1:h2,2) = gc3(h1+1:h1+h2,10);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_node(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,10);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_node(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,10);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_node(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,10);


xc = size(highdose.L4.binned.unnormed_mean_node,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_node(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_node(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_node(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_node(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_node(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_arem=0
highdose.L4.binned.unnormed_mean_arem=0
% 
hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_arem(1:h1,1) = gc2(1:h1,11);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_arem(1:h2,2) = gc2(h1+1:h1+h2,11);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_arem(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,11);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_arem(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,11);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_arem(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,11);


xc = size(highdose.L23.binned.unnormed_mean_arem,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_arem(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_arem(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_arem(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_arem(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_arem(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_arem(1:h1,1) = gc3(1:h1,11);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_arem(1:h2,2) = gc3(h1+1:h1+h2,11);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_arem(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,11);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_arem(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,11);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_arem(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,11);


xc = size(highdose.L4.binned.unnormed_mean_arem,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_arem(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_arem(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_arem(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_arem(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_arem(h5+1:xc,5) = NaN;
end
% 

highdose.L23.binned.unnormed_mean_dens=0
highdose.L4.binned.unnormed_mean_dens=0

hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_mean_dens(1:h1,1) = gc2(1:h1,12);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_mean_dens(1:h2,2) = gc2(h1+1:h1+h2,12);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_mean_dens(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,12);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_mean_dens(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,12);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_mean_dens(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,12);


xc = size(highdose.L23.binned.unnormed_mean_dens,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_mean_dens(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_mean_dens(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_mean_dens(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_mean_dens(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_mean_dens(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_mean_dens(1:h1,1) = gc3(1:h1,12);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_mean_dens(1:h2,2) = gc3(h1+1:h1+h2,12);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_mean_dens(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,12);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_mean_dens(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,12);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_mean_dens(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,12);


xc = size(highdose.L4.binned.unnormed_mean_dens,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_mean_dens(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_mean_dens(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_mean_dens(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_mean_dens(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_mean_dens(h5+1:xc,5) = NaN;
end
% 


%ict_high_perc_others
lowdose.L23.binned.unnormed_ict_high_perc_others=0
highdose.L23.binned.unnormed_ict_high_perc_others=0
highdose.L4.binned.unnormed_ict_high_perc_others=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_high_perc_others(1:h1,1) = gc1(1:h1,24);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_high_perc_others(1:h2,2) = gc1(h1+1:h1+h2,24);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_high_perc_others(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,24);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_high_perc_others(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,24);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_high_perc_others(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,24);


xc = size(lowdose.L23.binned.unnormed_ict_high_perc_others,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_others(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_high_perc_others(1:h1,1) = gc2(1:h1,24);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_high_perc_others(1:h2,2) = gc2(h1+1:h1+h2,24);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_high_perc_others(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,24);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_high_perc_others(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,24);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_high_perc_others(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,24);


xc = size(highdose.L23.binned.unnormed_ict_high_perc_others,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_others(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_high_perc_others(1:h1,1) = gc3(1:h1,24);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_high_perc_others(1:h2,2) = gc3(h1+1:h1+h2,24);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_high_perc_others(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,24);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_high_perc_others(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,24);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_high_perc_others(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,24);


xc = size(highdose.L4.binned.unnormed_ict_high_perc_others,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_others(h5+1:xc,5) = NaN;
end

% 

%ict_high_perc_seizures
lowdose.L23.binned.unnormed_ict_high_perc_seizures=0
highdose.L23.binned.unnormed_ict_high_perc_seizures=0
highdose.L4.binned.unnormed_ict_high_perc_seizures=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_high_perc_seizures(1:h1,1) = gc1(1:h1,25);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_high_perc_seizures(1:h2,2) = gc1(h1+1:h1+h2,25);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_high_perc_seizures(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,25);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_high_perc_seizures(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,25);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_high_perc_seizures(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,25);


xc = size(lowdose.L23.binned.unnormed_ict_high_perc_seizures,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_seizures(h5+1:xc,5) = NaN;
end


hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_high_perc_seizures(1:h1,1) = gc2(1:h1,25);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_high_perc_seizures(1:h2,2) = gc2(h1+1:h1+h2,25);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_high_perc_seizures(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,25);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_high_perc_seizures(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,25);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_high_perc_seizures(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,25);


xc = size(highdose.L23.binned.unnormed_ict_high_perc_seizures,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_seizures(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_high_perc_seizures(1:h1,1) = gc3(1:h1,25);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_high_perc_seizures(1:h2,2) = gc3(h1+1:h1+h2,25);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<25)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_high_perc_seizures(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,25);
hj4 =(gc3(:,1)>25).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_high_perc_seizures(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,25);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_high_perc_seizures(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,25);


xc = size(highdose.L4.binned.unnormed_ict_high_perc_seizures,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_seizures(h5+1:xc,5) = NaN;
end


%ict_high_perc_SWs
lowdose.L23.binned.unnormed_ict_high_perc_SWs=0
highdose.L23.binned.unnormed_ict_high_perc_SWs=0
highdose.L4.binned.unnormed_ict_high_perc_SWs=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_high_perc_SWs(1:h1,1) = gc1(1:h1,26);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_high_perc_SWs(1:h2,2) = gc1(h1+1:h1+h2,26);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_high_perc_SWs(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,26);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_high_perc_SWs(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,26);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_high_perc_SWs(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,26);


xc = size(lowdose.L23.binned.unnormed_ict_high_perc_SWs,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_SWs(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_high_perc_SWs(1:h1,1) = gc2(1:h1,26);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_high_perc_SWs(1:h2,2) = gc2(h1+1:h1+h2,26);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_high_perc_SWs(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,26);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_high_perc_SWs(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,26);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_high_perc_SWs(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,26);


xc = size(highdose.L23.binned.unnormed_ict_high_perc_SWs,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_SWs(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_high_perc_SWs(1:h1,1) = gc3(1:h1,26);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_high_perc_SWs(1:h2,2) = gc3(h1+1:h1+h2,26);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_high_perc_SWs(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,26);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_high_perc_SWs(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,26);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_high_perc_SWs(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,26);


xc = size(highdose.L4.binned.unnormed_ict_high_perc_SWs,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_SWs(h5+1:xc,5) = NaN;
end


%ict_high_perc_int_spikes
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes=0
highdose.L23.binned.unnormed_ict_high_perc_int_spikes=0
highdose.L4.binned.unnormed_ict_high_perc_int_spikes=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h1,1) = gc1(1:h1,27);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h2,2) = gc1(h1+1:h1+h2,27);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,27);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,27);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,27);


xc = size(lowdose.L23.binned.unnormed_ict_high_perc_int_spikes,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_high_perc_int_spikes(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h1,1) = gc2(1:h1,27);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h2,2) = gc2(h1+1:h1+h2,27);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,27);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,27);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,27);


xc = size(highdose.L23.binned.unnormed_ict_high_perc_int_spikes,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_high_perc_int_spikes(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(1:h1,1) = gc3(1:h1,27);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(1:h2,2) = gc3(h1+1:h1+h2,27);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,27);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,27);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,27);


xc = size(highdose.L4.binned.unnormed_ict_high_perc_int_spikes,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_high_perc_int_spikes(h5+1:xc,5) = NaN;
end

%ict_low_perc_others
lowdose.L23.binned.unnormed_ict_low_perc_others=0
highdose.L23.binned.unnormed_ict_low_perc_others=0
highdose.L4.binned.unnormed_ict_low_perc_others=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_low_perc_others(1:h1,1) = gc1(1:h1,28);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_low_perc_others(1:h2,2) = gc1(h1+1:h1+h2,28);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_low_perc_others(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,28);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_low_perc_others(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,28);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_low_perc_others(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,28);


xc = size(lowdose.L23.binned.unnormed_ict_low_perc_others,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_others(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_low_perc_others(1:h1,1) = gc2(1:h1,28);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_low_perc_others(1:h2,2) = gc2(h1+1:h1+h2,28);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_low_perc_others(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,28);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_low_perc_others(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,28);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_low_perc_others(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,28);


xc = size(highdose.L23.binned.unnormed_ict_low_perc_others,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_others(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_low_perc_others(1:h1,1) = gc3(1:h1,28);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_low_perc_others(1:h2,2) = gc3(h1+1:h1+h2,28);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_low_perc_others(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,28);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_low_perc_others(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,28);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_low_perc_others(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,28);


xc = size(highdose.L4.binned.unnormed_ict_low_perc_others,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_others(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_others(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_others(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_others(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_others(h5+1:xc,5) = NaN;
end


%ict_low_perc_seizures
lowdose.L23.binned.unnormed_ict_low_perc_seizures=0
highdose.L23.binned.unnormed_ict_low_perc_seizures=0
highdose.L4.binned.unnormed_ict_low_perc_seizures=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_low_perc_seizures(1:h1,1) = gc1(1:h1,29);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_low_perc_seizures(1:h2,2) = gc1(h1+1:h1+h2,29);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_low_perc_seizures(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,29);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_low_perc_seizures(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,29);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_low_perc_seizures(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,29);


xc = size(lowdose.L23.binned.unnormed_ict_low_perc_seizures,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_seizures(h5+1:xc,5) = NaN;
end


hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_low_perc_seizures(1:h1,1) = gc2(1:h1,29);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_low_perc_seizures(1:h2,2) = gc2(h1+1:h1+h2,29);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_low_perc_seizures(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,29);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_low_perc_seizures(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,29);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_low_perc_seizures(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,29);


xc = size(highdose.L23.binned.unnormed_ict_low_perc_seizures,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_seizures(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_low_perc_seizures(1:h1,1) = gc3(1:h1,29);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_low_perc_seizures(1:h2,2) = gc3(h1+1:h1+h2,29);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<25)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_low_perc_seizures(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,29);
hj4 =(gc3(:,1)>25).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_low_perc_seizures(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,29);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_low_perc_seizures(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,29);


xc = size(highdose.L4.binned.unnormed_ict_low_perc_seizures,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_seizures(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_seizures(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_seizures(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_seizures(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_seizures(h5+1:xc,5) = NaN;
end


%ict_low_perc_SWs
lowdose.L23.binned.unnormed_ict_low_perc_SWs=0
highdose.L23.binned.unnormed_ict_low_perc_SWs=0
highdose.L4.binned.unnormed_ict_low_perc_SWs=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_low_perc_SWs(1:h1,1) = gc1(1:h1,30);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_low_perc_SWs(1:h2,2) = gc1(h1+1:h1+h2,30);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_low_perc_SWs(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,30);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_low_perc_SWs(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,30);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_low_perc_SWs(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,30);


xc = size(lowdose.L23.binned.unnormed_ict_low_perc_SWs,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_SWs(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_low_perc_SWs(1:h1,1) = gc2(1:h1,30);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_low_perc_SWs(1:h2,2) = gc2(h1+1:h1+h2,30);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_low_perc_SWs(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,30);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_low_perc_SWs(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,30);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_low_perc_SWs(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,30);


xc = size(highdose.L23.binned.unnormed_ict_low_perc_SWs,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_SWs(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_low_perc_SWs(1:h1,1) = gc3(1:h1,30);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_low_perc_SWs(1:h2,2) = gc3(h1+1:h1+h2,30);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_low_perc_SWs(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,30);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_low_perc_SWs(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,30);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_low_perc_SWs(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,30);


xc = size(highdose.L4.binned.unnormed_ict_low_perc_SWs,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_SWs(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_SWs(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_SWs(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_SWs(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_SWs(h5+1:xc,5) = NaN;
end



%ict_low_perc_int_spikes
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes=0
highdose.L23.binned.unnormed_ict_low_perc_int_spikes=0
highdose.L4.binned.unnormed_ict_low_perc_int_spikes=0

hj1 = gc1(:,1)<0
h1 = sum(hj1);
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h1,1) = gc1(1:h1,31);
hj2 = gc1(:,1)==0.1
h2 = sum(hj2)
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h2,2) = gc1(h1+1:h1+h2,31);
hj3 = (gc1(:,1)>0.1).*(gc1(:,1)<21)
h3 = sum(hj3)
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h3,3) = gc1(h1+h2+1:h1+h2+h3,31);
hj4 =(gc1(:,1)>20).*(gc1(:,1)<45)
h4 = sum(hj4)
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h4,4) = gc1(h1+h2+h3+1:h1+h2+h3+h4,31);
hj5 = gc1(:,1)>45
h5 = sum(hj5)
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h5,5) = gc1(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,31);


xc = size(lowdose.L23.binned.unnormed_ict_low_perc_int_spikes,1);
if (h1+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
lowdose.L23.binned.unnormed_ict_low_perc_int_spikes(h5+1:xc,5) = NaN;
end



hj1 = gc2(:,1)<0
h1 = sum(hj1);
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h1,1) = gc2(1:h1,31);
hj2 = gc2(:,1)==0.1
h2 = sum(hj2)
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h2,2) = gc2(h1+1:h1+h2,31);
hj3 = (gc2(:,1)>0.1).*(gc2(:,1)<21)
h3 = sum(hj3)
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h3,3) = gc2(h1+h2+1:h1+h2+h3,31);
hj4 =(gc2(:,1)>20).*(gc2(:,1)<45)
h4 = sum(hj4)
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h4,4) = gc2(h1+h2+h3+1:h1+h2+h3+h4,31);
hj5 = gc2(:,1)>45
h5 = sum(hj5)
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(1:h5,5) = gc2(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,31);


xc = size(highdose.L23.binned.unnormed_ict_low_perc_int_spikes,1);
if (h1+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L23.binned.unnormed_ict_low_perc_int_spikes(h5+1:xc,5) = NaN;
end


hj1 = gc3(:,1)<0
h1 = sum(hj1);
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(1:h1,1) = gc3(1:h1,31);
hj2 = gc3(:,1)==0.1
h2 = sum(hj2)
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(1:h2,2) = gc3(h1+1:h1+h2,31);
hj3 = (gc3(:,1)>0.1).*(gc3(:,1)<21)
h3 = sum(hj3)
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(1:h3,3) = gc3(h1+h2+1:h1+h2+h3,31);
hj4 =(gc3(:,1)>20).*(gc3(:,1)<45)
h4 = sum(hj4)
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(1:h4,4) = gc3(h1+h2+h3+1:h1+h2+h3+h4,31);
hj5 = gc3(:,1)>45
h5 = sum(hj5)
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(1:h5,5) = gc3(h1+h2+h3+h4+1:h1+h2+h3+h4+h5,31);


xc = size(highdose.L4.binned.unnormed_ict_low_perc_int_spikes,1);
if (h1+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(h1+1:xc,1) = NaN;
end
if (h2+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(h2+1:xc,2) = NaN;
end
if (h3+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(h3+1:xc,3) = NaN;
end
if (h4+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(h4+1:xc,4) = NaN;
end
if (h5+1)<xc
highdose.L4.binned.unnormed_ict_low_perc_int_spikes(h5+1:xc,5) = NaN;
end


save highdose_20250621.mat highdose -v7.3


