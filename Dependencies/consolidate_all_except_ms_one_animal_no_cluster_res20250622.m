


ms = microseiz_summary_no_run_no_whisk_no_vis

to_remove_ms_now = []

ms(to_remove_ms_now) = [];

%MAKE SURE THE ROWS IN CURR_SUMMARY AND MICROSEIZ_SUMMARY MATCH HERE!!!

a=1;
curr_num=1;
bbu=1;
clear rows_to_delete fc consolidated

redo_tot_dur_min = 1
if ~isfield(curr_summary(1),'tot_dur_min')
    redo_tot_dur_min = 1
end

for j = 1:size(curr_summary,2)
    if redo_tot_dur_min
        curr_summary(j).tot_dur_min = size(ms(j).ernoiv_no_ms,1)/6000     %curr_summary(j).tot_dur_s/60
    end
    if isempty(curr_summary(j).tot_dur_min)
        curr_summary(j).tot_dur_min = 0;
    end
    if curr_summary(j).tot_dur_min == 0
        rows_to_delete(1,bbu) = j;
        bbu=bbu+1;
    end
end

if bbu>1
    curr_summary(rows_to_delete) = [];
end

aa=1;
bb=1;
for j = 1:size(curr_summary,2)
    ef = size(curr_summary(j).no_run_no_whisk.mean_DF,1)-9
    if j==1
        fc(aa).curr_summ(1).days_of_TeT = curr_summary(j).days_of_TeT;
        fc(aa).curr_summ(1).tot_dur_min = curr_summary(j).tot_dur_min;
        fc(aa).curr_summ(1).mean_synchr = curr_summary(j).mean_synchr;
        
        % split into cells and neurop
        fc(aa).curr_summ(1).mean_mean_DF_cell = mean(curr_summary(j).no_run_no_whisk.mean_DF(1:ef,1))     %curr_summary(j).mean_mean_DF_cell;
        fc(aa).curr_summ(1).mean_events_per_sec_cell = mean(curr_summary(j).no_run_no_whisk.events_per_sec(1:ef,1))  %_cell;
        fc(aa).curr_summ(1).mean_mean_event_length_ms_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(1:ef,1))  %_cell;
        fc(aa).curr_summ(1).mean_mean_event_amplitude_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(1:ef,1))  %_cell;
        fc(aa).curr_summ(1).mean_mean_event_area_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_area(1:ef,1))    %_cell;
        
        fc(aa).curr_summ(1).mean_mean_DF_neurop = mean(curr_summary(j).no_run_no_whisk.mean_DF(ef:ef+9,1)) % _neurop;
        fc(aa).curr_summ(1).mean_events_per_sec_neurop = mean(curr_summary(j).no_run_no_whisk.events_per_sec(ef:ef+9,1)) %_neurop;
        fc(aa).curr_summ(1).mean_mean_event_length_ms_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(ef:ef+9,1)) %_neurop;
        fc(aa).curr_summ(1).mean_mean_event_amplitude_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(ef:ef+9,1)) %_neurop;
        fc(aa).curr_summ(1).mean_mean_event_area_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_area(ef:ef+9,1))   %_neurop;
        
        fc(aa).curr_summ(1).overlap_index = curr_summary(j).overlap_index_pre;
        fc(aa).curr_summ(1).num_clusts_norm_by_FOV_squm_pre = curr_summary(j).num_clusts_norm_by_FOV_squm_pre;
        fc(aa).curr_summ(1).avg_nodes_per_module_pre = curr_summary(j).avg_nodes_per_module_pre;
        fc(aa).curr_summ(1).avg_area_per_module_pre = curr_summary(j).avg_area_per_module_pre;
        fc(aa).curr_summ(1).avg_dens_per_module_pre = curr_summary(j).avg_dens_per_module_pre;
        
        if ~isempty(curr_summary(j).EEG_segs)
            fc(aa).curr_summ(1).nothing_per_min = curr_summary(j).EEG_segs.nothing_per_min;
            fc(aa).curr_summ(1).artifacts_per_min = curr_summary(j).EEG_segs.artifacts_per_min;
            fc(aa).curr_summ(1).SW_per_min = curr_summary(j).EEG_segs.SW_per_min;
            fc(aa).curr_summ(1).seizures_per_min = curr_summary(j).EEG_segs.seizures_per_min;
            fc(aa).curr_summ(1).int_spikes_per_min = curr_summary(j).EEG_segs.int_spikes_per_min;
            fc(aa).curr_summ(1).others_per_min = curr_summary(j).EEG_segs.others_per_min;
        end
        %
        fc(aa).curr_summ(1).ict_high_perc_others = curr_summary(j).ict_high_perc_others;
        fc(aa).curr_summ(1).ict_high_perc_seizures = curr_summary(j).ict_high_perc_seizures;
        fc(aa).curr_summ(1).ict_high_perc_SWs = curr_summary(j).ict_high_perc_SWs;
        fc(aa).curr_summ(1).ict_high_perc_int_spikes = curr_summary(j).ict_high_perc_int_spikes;
        
        fc(aa).curr_summ(1).ict_low_perc_others = curr_summary(j).ict_low_perc_others;
        fc(aa).curr_summ(1).ict_low_perc_seizures = curr_summary(j).ict_low_perc_seizures;
        fc(aa).curr_summ(1).ict_low_perc_SWs = curr_summary(j).ict_low_perc_SWs;
        fc(aa).curr_summ(1).ict_low_perc_int_spikes = curr_summary(j).ict_low_perc_int_spikes;
        
        fc(aa).curr_summ(1).microseiz = curr_summary(j).microseiz;
    else
        if curr_summary(j).days_of_TeT == curr_summary(j-1).days_of_TeT
            bb=bb+1;
            fc(aa).curr_summ(bb).days_of_TeT = curr_summary(j).days_of_TeT;
            fc(aa).curr_summ(bb).tot_dur_min = curr_summary(j).tot_dur_min;
            fc(aa).curr_summ(bb).mean_synchr = curr_summary(j).mean_synchr;
            
            
            %split into cells and neurop
            fc(aa).curr_summ(bb).mean_mean_DF_cell = mean(curr_summary(j).no_run_no_whisk.mean_DF(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_events_per_sec_cell = mean(curr_summary(j).no_run_no_whisk.events_per_sec(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_length_ms_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_amplitude_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_area_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_area(1:ef,1))     %_cell;
            
            fc(aa).curr_summ(bb).mean_mean_DF_neurop = mean(curr_summary(j).no_run_no_whisk.mean_DF(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_events_per_sec_neurop = mean(curr_summary(j).no_run_no_whisk.events_per_sec(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_length_ms_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_amplitude_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_area_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_area(ef:ef+9,1)) %_neurop;
            
            fc(aa).curr_summ(bb).overlap_index = curr_summary(j).overlap_index_pre;
            fc(aa).curr_summ(bb).num_clusts_norm_by_FOV_squm_pre = curr_summary(j).num_clusts_norm_by_FOV_squm_pre;
            fc(aa).curr_summ(bb).avg_nodes_per_module_pre = curr_summary(j).avg_nodes_per_module_pre;
            fc(aa).curr_summ(bb).avg_area_per_module_pre = curr_summary(j).avg_area_per_module_pre;
            fc(aa).curr_summ(bb).avg_dens_per_module_pre = curr_summary(j).avg_dens_per_module_pre;
            
            if ~isempty(curr_summary(j).EEG_segs)
                fc(aa).curr_summ(bb).nothing_per_min = curr_summary(j).EEG_segs.nothing_per_min;
                fc(aa).curr_summ(bb).artifacts_per_min = curr_summary(j).EEG_segs.artifacts_per_min;
                fc(aa).curr_summ(bb).SW_per_min = curr_summary(j).EEG_segs.SW_per_min;
                fc(aa).curr_summ(bb).seizures_per_min = curr_summary(j).EEG_segs.seizures_per_min;
                fc(aa).curr_summ(bb).int_spikes_per_min = curr_summary(j).EEG_segs.int_spikes_per_min;
                fc(aa).curr_summ(bb).others_per_min = curr_summary(j).EEG_segs.others_per_min;
            end
            
            fc(aa).curr_summ(bb).ict_high_perc_others = curr_summary(j).ict_high_perc_others;
            fc(aa).curr_summ(bb).ict_high_perc_seizures = curr_summary(j).ict_high_perc_seizures;
            fc(aa).curr_summ(bb).ict_high_perc_SWs = curr_summary(j).ict_high_perc_SWs;
            fc(aa).curr_summ(bb).ict_high_perc_int_spikes = curr_summary(j).ict_high_perc_int_spikes;
            
            fc(aa).curr_summ(bb).ict_low_perc_others = curr_summary(j).ict_low_perc_others;
            fc(aa).curr_summ(bb).ict_low_perc_seizures = curr_summary(j).ict_low_perc_seizures;
            fc(aa).curr_summ(bb).ict_low_perc_SWs = curr_summary(j).ict_low_perc_SWs;
            fc(aa).curr_summ(bb).ict_low_perc_int_spikes = curr_summary(j).ict_low_perc_int_spikes;
            
            fc(aa).curr_summ(bb).microseiz = curr_summary(j).microseiz;
        else
            bb=1;
            aa=aa+1;
            fc(aa).curr_summ(bb).days_of_TeT = curr_summary(j).days_of_TeT;
            fc(aa).curr_summ(bb).tot_dur_min = curr_summary(j).tot_dur_min;
            fc(aa).curr_summ(bb).mean_synchr = curr_summary(j).mean_synchr;
            
            %split into cells and neurop
            fc(aa).curr_summ(bb).mean_mean_DF_cell = mean(curr_summary(j).no_run_no_whisk.mean_DF(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_events_per_sec_cell = mean(curr_summary(j).no_run_no_whisk.events_per_sec(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_length_ms_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_amplitude_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(1:ef,1))     %_cell;
            fc(aa).curr_summ(bb).mean_mean_event_area_cell = mean(curr_summary(j).no_run_no_whisk.mean_event_area(1:ef,1))     %_cell;
            
            fc(aa).curr_summ(bb).mean_mean_DF_neurop = mean(curr_summary(j).no_run_no_whisk.mean_DF(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_events_per_sec_neurop = mean(curr_summary(j).no_run_no_whisk.events_per_sec(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_length_ms_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_length_ms(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_amplitude_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_amplitude(ef:ef+9,1)) %_neurop;
            fc(aa).curr_summ(bb).mean_mean_event_area_neurop = mean(curr_summary(j).no_run_no_whisk.mean_event_area(ef:ef+9,1)) %_neurop;
            
            fc(aa).curr_summ(bb).overlap_index = curr_summary(j).overlap_index_pre;
            fc(aa).curr_summ(bb).num_clusts_norm_by_FOV_squm_pre = curr_summary(j).num_clusts_norm_by_FOV_squm_pre;
            fc(aa).curr_summ(bb).avg_nodes_per_module_pre = curr_summary(j).avg_nodes_per_module_pre;
            fc(aa).curr_summ(bb).avg_area_per_module_pre = curr_summary(j).avg_area_per_module_pre;
            fc(aa).curr_summ(bb).avg_dens_per_module_pre = curr_summary(j).avg_dens_per_module_pre;
            
            if ~isempty(curr_summary(j).EEG_segs)
                fc(aa).curr_summ(bb).nothing_per_min = curr_summary(j).EEG_segs.nothing_per_min;
                fc(aa).curr_summ(bb).artifacts_per_min = curr_summary(j).EEG_segs.artifacts_per_min;
                fc(aa).curr_summ(bb).SW_per_min = curr_summary(j).EEG_segs.SW_per_min;
                fc(aa).curr_summ(bb).seizures_per_min = curr_summary(j).EEG_segs.seizures_per_min;
                fc(aa).curr_summ(bb).int_spikes_per_min = curr_summary(j).EEG_segs.int_spikes_per_min;
                fc(aa).curr_summ(bb).others_per_min = curr_summary(j).EEG_segs.others_per_min;
            end
            
            fc(aa).curr_summ(bb).ict_high_perc_others = curr_summary(j).ict_high_perc_others;
            fc(aa).curr_summ(bb).ict_high_perc_seizures = curr_summary(j).ict_high_perc_seizures;
            fc(aa).curr_summ(bb).ict_high_perc_SWs = curr_summary(j).ict_high_perc_SWs;
            fc(aa).curr_summ(bb).ict_high_perc_int_spikes = curr_summary(j).ict_high_perc_int_spikes;
            
            fc(aa).curr_summ(bb).ict_low_perc_others = curr_summary(j).ict_low_perc_others;
            fc(aa).curr_summ(bb).ict_low_perc_seizures = curr_summary(j).ict_low_perc_seizures;
            fc(aa).curr_summ(bb).ict_low_perc_SWs = curr_summary(j).ict_low_perc_SWs;
            fc(aa).curr_summ(bb).ict_low_perc_int_spikes = curr_summary(j).ict_low_perc_int_spikes;
            
            fc(aa).curr_summ(bb).microseiz = curr_summary(j).microseiz;
        end
    end
end

clear baseline_bef_d_minus_pointone baseline_right_before_tet_inj
baseline_right_before_tet_inj = [];
baseline_bef_d_minus_pointone=0
for j = 1:size(fc,2)
    totdur = 0;
    mean_synchr = 0;
    
    %split into cells and neurop
    mean_mean_DF_cell = 0;
    mean_events_per_sec_cell = 0;
    mean_mean_event_length_ms_cell = 0;
    mean_mean_event_amplitude_cell = 0;
    mean_mean_event_area_cell = 0;
    
    mean_mean_DF_neurop = 0;
    mean_events_per_sec_neurop = 0;
    mean_mean_event_length_ms_neurop = 0;
    mean_mean_event_amplitude_neurop = 0;
    mean_mean_event_area_neurop = 0;
    
    overlap_index  = 0;
    num_clusts_norm_by_FOV_squm_pre = 0;
    avg_nodes_per_module_pre = 0;
    avg_area_per_module_pre = 0;
    avg_dens_per_module_pre = 0;
        nothing_per_min = 0;
        artifacts_per_min = 0;
        SW_per_min = 0;
        seizures_per_min = 0;
        int_spikes_per_min = 0;
        others_per_min = 0;
        ict_high_perc_others = 0;
        ict_high_perc_seizures = 0;
        ict_high_perc_SWs = 0;
        ict_high_perc_int_spikes = 0;
        ict_low_perc_others = 0;
        ict_low_perc_seizures = 0;
        ict_low_perc_SWs = 0;
        ict_low_perc_int_spikes = 0;
    
    for k = 1:size(fc(j).curr_summ,2)
        totdur = totdur + fc(j).curr_summ(k).tot_dur_min;
        totdur_synchr = totdur;
        totdur_overlap = totdur;
        totdur_numclust = totdur;
        totdur_avnod = totdur;
        totdur_avare = totdur;
        totdur_avdens = totdur;
        
        if isnan(fc(j).curr_summ(k).mean_synchr)||isempty(fc(j).curr_summ(k).mean_synchr)
            totdur_synchr = totdur_synchr - fc(j).curr_summ(k).tot_dur_min
        else
            mean_synchr = mean_synchr + fc(j).curr_summ(k).mean_synchr * fc(j).curr_summ(k).tot_dur_min;
        end
        
        %split into cells and neurop
        mean_mean_DF_cell = mean_mean_DF_cell + fc(j).curr_summ(k).mean_mean_DF_cell * fc(j).curr_summ(k).tot_dur_min;
        mean_events_per_sec_cell = mean_events_per_sec_cell + fc(j).curr_summ(k).mean_events_per_sec_cell * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_length_ms_cell = mean_mean_event_length_ms_cell + fc(j).curr_summ(k).mean_mean_event_length_ms_cell * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_amplitude_cell = mean_mean_event_amplitude_cell + fc(j).curr_summ(k).mean_mean_event_amplitude_cell * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_area_cell = mean_mean_event_area_cell + fc(j).curr_summ(k).mean_mean_event_area_cell * fc(j).curr_summ(k).tot_dur_min;
        
        mean_mean_DF_neurop = mean_mean_DF_neurop + fc(j).curr_summ(k).mean_mean_DF_neurop * fc(j).curr_summ(k).tot_dur_min;
        mean_events_per_sec_neurop = mean_events_per_sec_neurop + fc(j).curr_summ(k).mean_events_per_sec_neurop * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_length_ms_neurop = mean_mean_event_length_ms_neurop + fc(j).curr_summ(k).mean_mean_event_length_ms_neurop * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_amplitude_neurop = mean_mean_event_amplitude_neurop + fc(j).curr_summ(k).mean_mean_event_amplitude_neurop * fc(j).curr_summ(k).tot_dur_min;
        mean_mean_event_area_neurop = mean_mean_event_area_neurop + fc(j).curr_summ(k).mean_mean_event_area_neurop * fc(j).curr_summ(k).tot_dur_min;
        
        if isempty(fc(j).curr_summ(k).overlap_index)
            totdur_overlap = totdur_overlap - fc(j).curr_summ(k).tot_dur_min
        else
            if isnan(fc(j).curr_summ(k).overlap_index)
                totdur_overlap = totdur_overlap - fc(j).curr_summ(k).tot_dur_min
            else
                overlap_index = overlap_index + fc(j).curr_summ(k).overlap_index * fc(j).curr_summ(k).tot_dur_min;
            end
        end
        
        if isempty(fc(j).curr_summ(k).num_clusts_norm_by_FOV_squm_pre)
            totdur_numclust = totdur_numclust - fc(j).curr_summ(k).tot_dur_min
        else
            if isnan(fc(j).curr_summ(k).num_clusts_norm_by_FOV_squm_pre)
                totdur_numclust = totdur_numclust - fc(j).curr_summ(k).tot_dur_min
            else
                num_clusts_norm_by_FOV_squm_pre = num_clusts_norm_by_FOV_squm_pre ...
                    + fc(j).curr_summ(k).num_clusts_norm_by_FOV_squm_pre * fc(j).curr_summ(k).tot_dur_min;
            end
        end
        
        if isempty(fc(j).curr_summ(k).avg_nodes_per_module_pre)
            totdur_avnod = totdur_avnod - fc(j).curr_summ(k).tot_dur_min
        else
            if isnan(fc(j).curr_summ(k).avg_nodes_per_module_pre)
                totdur_avnod = totdur_avnod - fc(j).curr_summ(k).tot_dur_min
            else
                avg_nodes_per_module_pre = avg_nodes_per_module_pre + fc(j).curr_summ(k).avg_nodes_per_module_pre * fc(j).curr_summ(k).tot_dur_min;
            end
        end
        
        if isempty(fc(j).curr_summ(k).avg_area_per_module_pre)
            totdur_avare = totdur_avare - fc(j).curr_summ(k).tot_dur_min
        else
            if isnan(fc(j).curr_summ(k).avg_area_per_module_pre)
                totdur_avare = totdur_avare - fc(j).curr_summ(k).tot_dur_min
            else
                avg_area_per_module_pre = avg_area_per_module_pre + fc(j).curr_summ(k).avg_area_per_module_pre * fc(j).curr_summ(k).tot_dur_min;
            end
        end
        
        if isempty(fc(j).curr_summ(k).avg_dens_per_module_pre)
            totdur_avdens = totdur_avdens - fc(j).curr_summ(k).tot_dur_min
        else
            if isnan(fc(j).curr_summ(k).avg_dens_per_module_pre)
                totdur_avdens = totdur_avdens - fc(j).curr_summ(k).tot_dur_min
            else
                avg_dens_per_module_pre = avg_dens_per_module_pre + fc(j).curr_summ(k).avg_dens_per_module_pre * fc(j).curr_summ(k).tot_dur_min;
            end
        end
        
        
                nothing_per_min = nothing_per_min + fc(j).curr_summ(k).nothing_per_min;
                artifacts_per_min = artifacts_per_min +     fc(j).curr_summ(k).artifacts_per_min;
                SW_per_min = SW_per_min + fc(j).curr_summ(k).SW_per_min;
                seizures_per_min = seizures_per_min +   fc(j).curr_summ(k).seizures_per_min;
                int_spikes_per_min = int_spikes_per_min +    fc(j).curr_summ(k).int_spikes_per_min;
                others_per_min = others_per_min +    fc(j).curr_summ(k).others_per_min;
        
                ict_high_perc_others = ict_high_perc_others +   fc(j).curr_summ(k).ict_high_perc_others;
                ict_high_perc_seizures = ict_high_perc_seizures +   fc(j).curr_summ(k).ict_high_perc_seizures;
                ict_high_perc_SWs = ict_high_perc_SWs +   fc(j).curr_summ(k).ict_high_perc_SWs;
                ict_high_perc_int_spikes = ict_high_perc_int_spikes +    fc(j).curr_summ(k).ict_high_perc_int_spikes;
        
                ict_low_perc_others = ict_low_perc_others +    fc(j).curr_summ(k).ict_low_perc_others;
                ict_low_perc_seizures = ict_low_perc_seizures +    fc(j).curr_summ(k).ict_low_perc_seizures;
                ict_low_perc_SWs = ict_low_perc_SWs +   fc(j).curr_summ(k).ict_low_perc_SWs;
                ict_low_perc_int_spikes = ict_low_perc_int_spikes +   fc(j).curr_summ(k).ict_low_perc_int_spikes;
    end
    
    consolidated(j).days_of_TeT = fc(j).curr_summ(1).days_of_TeT;
    consolidated(j).mean_synchr = mean_synchr/totdur_synchr;
    
    %split into cells and neurop
    consolidated(j).mean_mean_DF_cell = mean_mean_DF_cell/totdur;
    consolidated(j).mean_events_per_sec_cell = mean_events_per_sec_cell/totdur;
    consolidated(j).mean_mean_event_length_ms_cell = mean_mean_event_length_ms_cell/totdur;
    consolidated(j).mean_mean_event_amplitude_cell = mean_mean_event_amplitude_cell/totdur;
    consolidated(j).mean_mean_event_area_cell = mean_mean_event_area_cell/totdur;
    
    consolidated(j).mean_mean_DF_neurop = mean_mean_DF_neurop/totdur;
    consolidated(j).mean_events_per_sec_neurop = mean_events_per_sec_neurop/totdur;
    consolidated(j).mean_mean_event_length_ms_neurop = mean_mean_event_length_ms_neurop/totdur;
    consolidated(j).mean_mean_event_amplitude_neurop = mean_mean_event_amplitude_neurop/totdur;
    consolidated(j).mean_mean_event_area_neurop = mean_mean_event_area_neurop/totdur;
    
    
    consolidated(j).overlap_index = overlap_index/totdur_overlap;
    consolidated(j).num_clusts_norm_by_FOV_squm_pre = num_clusts_norm_by_FOV_squm_pre/totdur_numclust;
    consolidated(j).avg_nodes_per_module_pre = avg_nodes_per_module_pre/totdur_avnod;
    consolidated(j).avg_area_per_module_pre = avg_area_per_module_pre/totdur_avare;
    consolidated(j).avg_dens_per_module_pre = avg_dens_per_module_pre/totdur_avdens;
        consolidated(j).nothing_per_min = nothing_per_min/totdur;
        consolidated(j).artifacts_per_min = artifacts_per_min/totdur;
        consolidated(j).SW_per_min = SW_per_min/totdur;
        consolidated(j).seizures_per_min = seizures_per_min/totdur;
        consolidated(j).int_spikes_per_min = int_spikes_per_min/totdur;
        consolidated(j).others_per_min = others_per_min/totdur;
        consolidated(j).ict_high_perc_others = ict_high_perc_others/totdur;
        consolidated(j).ict_high_perc_seizures = ict_high_perc_seizures/totdur;
        consolidated(j).ict_high_perc_SWs = ict_high_perc_SWs/totdur;
        consolidated(j).ict_high_perc_int_spikes = ict_high_perc_int_spikes/totdur;
        consolidated(j).ict_low_perc_others = ict_low_perc_others/totdur;
        consolidated(j).ict_low_perc_seizures  = ict_low_perc_seizures/totdur;
        consolidated(j).ict_low_perc_SWs = ict_low_perc_SWs/totdur;
        consolidated(j).ict_low_perc_int_spikes = ict_low_perc_int_spikes/totdur;
    
    if consolidated(j).days_of_TeT<-0.1 && j==1
        baseline_bef_d_minus_pointone = j;
    else
        if consolidated(j).days_of_TeT<0 && consolidated(j).days_of_TeT>-0.2
            baseline_right_before_tet_inj = j;
            %baseline_bef_d_minus_pointone = 0;
        else
            if consolidated(j).days_of_TeT>0
                if baseline_bef_d_minus_pointone>0
                    consolidated(j).mean_synchr_norm_by_first_baseline = consolidated(j).mean_synchr/ consolidated(baseline_bef_d_minus_pointone).mean_synchr
                    
                    %split into cells and neurop
                    consolidated(j).mean_mean_DF_norm_by_first_baseline_cell = ...
                        consolidated(j).mean_mean_DF_cell/ consolidated(baseline_bef_d_minus_pointone).mean_mean_DF_cell
                    consolidated(j).mean_events_per_sec_norm_by_first_baseline_cell = ...
                        consolidated(j).mean_events_per_sec_cell /consolidated(baseline_bef_d_minus_pointone).mean_events_per_sec_cell
                    consolidated(j).mean_mean_event_length_ms_norm_by_first_baseline_cell = ...
                        consolidated(j).mean_mean_event_length_ms_cell /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_length_ms_cell
                    consolidated(j).mean_mean_event_amplitude_norm_by_first_baseline_cell = ...
                        consolidated(j).mean_mean_event_amplitude_cell /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_amplitude_cell
                    consolidated(j).mean_mean_event_area_norm_by_first_baseline_cell = ...
                        consolidated(j).mean_mean_event_area_cell /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_area_cell
                    
                    consolidated(j).mean_mean_DF_norm_by_first_baseline_neurop = ...
                        consolidated(j).mean_mean_DF_neurop/ consolidated(baseline_bef_d_minus_pointone).mean_mean_DF_neurop
                    consolidated(j).mean_events_per_sec_norm_by_first_baseline_neurop = ...
                        consolidated(j).mean_events_per_sec_neurop /consolidated(baseline_bef_d_minus_pointone).mean_events_per_sec_neurop
                    consolidated(j).mean_mean_event_length_ms_norm_by_first_baseline_neurop = ...
                        consolidated(j).mean_mean_event_length_ms_neurop /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_length_ms_neurop
                    consolidated(j).mean_mean_event_amplitude_norm_by_first_baseline_neurop = ...
                        consolidated(j).mean_mean_event_amplitude_neurop /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_amplitude_neurop
                    consolidated(j).mean_mean_event_area_norm_by_first_baseline_neurop = ...
                        consolidated(j).mean_mean_event_area_neurop /consolidated(baseline_bef_d_minus_pointone).mean_mean_event_area_neurop
                    
                    
                    consolidated(j).overlap_index_norm_by_first_baseline = consolidated(j).overlap_index /consolidated(baseline_bef_d_minus_pointone).overlap_index
                    consolidated(j).num_clusts_norm_by_FOV_squm_pre_norm_by_first_baseline = consolidated(j).num_clusts_norm_by_FOV_squm_pre/ consolidated(baseline_bef_d_minus_pointone).num_clusts_norm_by_FOV_squm_pre
                    consolidated(j).avg_nodes_per_module_pre_norm_by_first_baseline = consolidated(j).avg_nodes_per_module_pre/ consolidated(baseline_bef_d_minus_pointone).avg_nodes_per_module_pre
                    consolidated(j).avg_area_per_module_pre_norm_by_first_baseline = consolidated(j).avg_area_per_module_pre /consolidated(baseline_bef_d_minus_pointone).avg_area_per_module_pre
                    consolidated(j).avg_dens_per_module_pre_norm_by_first_baseline = consolidated(j).avg_dens_per_module_pre/ consolidated(baseline_bef_d_minus_pointone).avg_dens_per_module_pre
                    consolidated(j).nothing_per_min_norm_by_first_baseline = consolidated(j).nothing_per_min/ consolidated(baseline_bef_d_minus_pointone).nothing_per_min
                    consolidated(j).artifacts_per_min_norm_by_first_baseline = consolidated(j).artifacts_per_min/ consolidated(baseline_bef_d_minus_pointone).artifacts_per_min
                    consolidated(j).SW_per_min_norm_by_first_baseline = consolidated(j).SW_per_min / consolidated(baseline_bef_d_minus_pointone).SW_per_min
                    consolidated(j).seizures_per_min_norm_by_first_baseline = consolidated(j).seizures_per_min/ consolidated(baseline_bef_d_minus_pointone).seizures_per_min
                    consolidated(j).int_spikes_per_min_norm_by_first_baseline = consolidated(j).int_spikes_per_min/ consolidated(baseline_bef_d_minus_pointone).int_spikes_per_min
                    consolidated(j).others_per_min_norm_by_first_baseline = consolidated(j).others_per_min / consolidated(baseline_bef_d_minus_pointone).others_per_min
                    consolidated(j).ict_high_perc_others_norm_by_first_baseline = consolidated(j).ict_high_perc_others/ consolidated(baseline_bef_d_minus_pointone).ict_high_perc_others
                    consolidated(j).ict_high_perc_seizures_norm_by_first_baseline = consolidated(j).ict_high_perc_seizures /consolidated(baseline_bef_d_minus_pointone).ict_high_perc_seizures
                    consolidated(j).ict_high_perc_SWs_norm_by_first_baseline =  consolidated(j).ict_high_perc_SWs / consolidated(baseline_bef_d_minus_pointone).ict_high_perc_SWs
                    consolidated(j).ict_high_perc_int_spikes_norm_by_first_baseline = consolidated(j).ict_high_perc_int_spikes/ consolidated(baseline_bef_d_minus_pointone).ict_high_perc_int_spikes
                    consolidated(j).ict_low_perc_others_norm_by_first_baseline = consolidated(j).ict_low_perc_others/ consolidated(baseline_bef_d_minus_pointone).ict_low_perc_others
                    consolidated(j).ict_low_perc_seizures_norm_by_first_baseline  = consolidated(j).ict_low_perc_seizures/ consolidated(baseline_bef_d_minus_pointone).ict_low_perc_seizures
                    consolidated(j).ict_low_perc_SWs_norm_by_first_baseline =  consolidated(j).ict_low_perc_SWs / consolidated(baseline_bef_d_minus_pointone).ict_low_perc_SWs
                    consolidated(j).ict_low_perc_int_spikes_norm_by_first_baseline = consolidated(j).ict_low_perc_int_spikes/ consolidated(baseline_bef_d_minus_pointone).ict_low_perc_int_spikes
                end
                
                
                
                if ~isempty(baseline_right_before_tet_inj)
                    consolidated(j).mean_synchr_norm_by_second_baseline = consolidated(j).mean_synchr/ consolidated(baseline_right_before_tet_inj).mean_synchr
                    
                    %split into cells and neurop
                    consolidated(j).mean_mean_DF_norm_by_second_baseline_cell = ...
                        consolidated(j).mean_mean_DF_cell/ consolidated(baseline_right_before_tet_inj).mean_mean_DF_cell
                    consolidated(j).mean_events_per_sec_norm_by_second_baseline_cell = ...
                        consolidated(j).mean_events_per_sec_cell /consolidated(baseline_right_before_tet_inj).mean_events_per_sec_cell
                    consolidated(j).mean_mean_event_length_ms_norm_by_second_baseline_cell = ...
                        consolidated(j).mean_mean_event_length_ms_cell /consolidated(baseline_right_before_tet_inj).mean_mean_event_length_ms_cell
                    consolidated(j).mean_mean_event_amplitude_norm_by_second_baseline_cell = ...
                        consolidated(j).mean_mean_event_amplitude_cell /consolidated(baseline_right_before_tet_inj).mean_mean_event_amplitude_cell
                    consolidated(j).mean_mean_event_area_norm_by_second_baseline_cell = ...
                        consolidated(j).mean_mean_event_area_cell /consolidated(baseline_right_before_tet_inj).mean_mean_event_area_cell
                    consolidated(j).mean_mean_DF_norm_by_second_baseline_neurop = ...
                        consolidated(j).mean_mean_DF_neurop/ consolidated(baseline_right_before_tet_inj).mean_mean_DF_neurop
                    consolidated(j).mean_events_per_sec_norm_by_second_baseline_neurop = ...
                        consolidated(j).mean_events_per_sec_neurop /consolidated(baseline_right_before_tet_inj).mean_events_per_sec_neurop
                    consolidated(j).mean_mean_event_length_ms_norm_by_second_baseline_neurop = ...
                        consolidated(j).mean_mean_event_length_ms_neurop /consolidated(baseline_right_before_tet_inj).mean_mean_event_length_ms_neurop
                    consolidated(j).mean_mean_event_amplitude_norm_by_second_baseline_neurop = ...
                        consolidated(j).mean_mean_event_amplitude_neurop /consolidated(baseline_right_before_tet_inj).mean_mean_event_amplitude_neurop
                    consolidated(j).mean_mean_event_area_norm_by_second_baseline_neurop = ...
                        consolidated(j).mean_mean_event_area_neurop /consolidated(baseline_right_before_tet_inj).mean_mean_event_area_neurop
                    
                    
                    
                    
                    consolidated(j).overlap_index_norm_by_second_baseline = consolidated(j).overlap_index /consolidated(baseline_right_before_tet_inj).overlap_index
                    consolidated(j).num_clusts_norm_by_FOV_squm_pre_norm_by_second_baseline = consolidated(j).num_clusts_norm_by_FOV_squm_pre/ consolidated(baseline_right_before_tet_inj).num_clusts_norm_by_FOV_squm_pre
                    consolidated(j).avg_nodes_per_module_pre_norm_by_second_baseline = consolidated(j).avg_nodes_per_module_pre/ consolidated(baseline_right_before_tet_inj).avg_nodes_per_module_pre
                    consolidated(j).avg_area_per_module_pre_norm_by_second_baseline = consolidated(j).avg_area_per_module_pre /consolidated(baseline_right_before_tet_inj).avg_area_per_module_pre
                    consolidated(j).avg_dens_per_module_pre_norm_by_second_baseline = consolidated(j).avg_dens_per_module_pre/ consolidated(baseline_right_before_tet_inj).avg_dens_per_module_pre
                                        if ~isempty(curr_summary(baseline_right_before_tet_inj).EEG_segs)
                                            consolidated(j).nothing_per_min_norm_by_second_baseline = consolidated(j).nothing_per_min/ consolidated(baseline_right_before_tet_inj).nothing_per_min
                                            consolidated(j).artifacts_per_min_norm_by_second_baseline = consolidated(j).artifacts_per_min/ consolidated(baseline_right_before_tet_inj).artifacts_per_min
                                            consolidated(j).SW_per_min_norm_by_second_baseline = consolidated(j).SW_per_min / consolidated(baseline_right_before_tet_inj).SW_per_min
                                            consolidated(j).seizures_per_min_norm_by_second_baseline = consolidated(j).seizures_per_min/ consolidated(baseline_right_before_tet_inj).seizures_per_min
                                            consolidated(j).int_spikes_per_min_norm_by_second_baseline = consolidated(j).int_spikes_per_min/ consolidated(baseline_right_before_tet_inj).int_spikes_per_min
                                            consolidated(j).others_per_min_norm_by_second_baseline = consolidated(j).others_per_min / consolidated(baseline_right_before_tet_inj).others_per_min
                                        end
                                        consolidated(j).ict_high_perc_others_norm_by_second_baseline = consolidated(j).ict_high_perc_others/ consolidated(baseline_right_before_tet_inj).ict_high_perc_others
                                        consolidated(j).ict_high_perc_seizures_norm_by_second_baseline = consolidated(j).ict_high_perc_seizures /consolidated(baseline_right_before_tet_inj).ict_high_perc_seizures
                                        consolidated(j).ict_high_perc_SWs_norm_by_second_baseline =  consolidated(j).ict_high_perc_SWs / consolidated(baseline_right_before_tet_inj).ict_high_perc_SWs
                                        consolidated(j).ict_high_perc_int_spikes_norm_by_second_baseline = consolidated(j).ict_high_perc_int_spikes/ consolidated(baseline_right_before_tet_inj).ict_high_perc_int_spikes
                                        consolidated(j).ict_low_perc_others_norm_by_second_baseline = consolidated(j).ict_low_perc_others/ consolidated(baseline_right_before_tet_inj).ict_low_perc_others
                                        consolidated(j).ict_low_perc_seizures_norm_by_second_baseline  = consolidated(j).ict_low_perc_seizures/ consolidated(baseline_right_before_tet_inj).ict_low_perc_seizures;
                                        consolidated(j).ict_low_perc_SWs_norm_by_second_baseline =  consolidated(j).ict_low_perc_SWs / consolidated(baseline_right_before_tet_inj).ict_low_perc_SWs
                                        consolidated(j).ict_low_perc_int_spikes_norm_by_second_baseline = consolidated(j).ict_low_perc_int_spikes/ consolidated(baseline_right_before_tet_inj).ict_low_perc_int_spikes
                end
            end
        end
    end
end


curr_summary(1).consolidated = consolidated;

save curr_summary_consolidated20250622.mat consolidated

animal_ID = x

L23  = 1

if L23==0
animal_struct_fixweight(animal_ID).highdose.L4.consolidated = consolidated;
else
animal_struct_fixweight(animal_ID).highdose.L23.consolidated = consolidated;
end


for j = 1:size(curr_summary,2)
    msph = curr_summary(j).ms_per_hr;
    mi =size(curr_summary(j).microseiz,2); %  curr_summary(j).num_ms;
    if mi == 0
        t=0;
        %curr_summary(j).tot_dur_s = t;
        t = curr_summary(j).tot_dur_s;
    else
        t = mi*3600/msph;
        %curr_summary(j).tot_dur_s = t;
        t = curr_summary(j).tot_dur_s;
    end
    
    t = curr_summary(j).tot_dur_min*60;
    
    if isempty(curr_summary(j).tot_dur_min)
        curr_summary(j).tot_dur_min = 0;
    end
    
    if isempty(curr_summary(j).perc_time_in_microsz)
        curr_summary(j).perc_time_in_microsz = 0;
    end
    
    curr_summary(j).tot_ms_dur_s = t*curr_summary(j).perc_time_in_microsz/100;
    
    dt(1,j) = curr_summary(j).days_of_TeT;
    
    if j>1
        if dt(1,j) == dt(1,j-1)
            curr_num=curr_num+1;
            curr_summary(1).consolidated(a).days_of_TeT = curr_summary(j).days_of_TeT;
            curr_summary(1).consolidated(a).num_ms = curr_summary(1).consolidated(a).num_ms + mi;
            curr_summary(1).consolidated(a).tot_dur_s = curr_summary(1).consolidated(a).tot_dur_s + t;
            curr_summary(1).consolidated(a).tot_ms_dur_s = curr_summary(1).consolidated(a).tot_ms_dur_s + t*curr_summary(j).perc_time_in_microsz/100;
            
            if j == size(curr_summary,2)
                curr_summary(1).consolidated(a).perc_time_in_microsz = 100*curr_summary(1).consolidated(a).tot_ms_dur_s/curr_summary(1).consolidated(a).tot_dur_s;
                
                if isempty(curr_summary(1).consolidated(a).perc_time_in_microsz)
                    curr_summary(1).consolidated(a).ms_per_hr = 0;
                else
                    curr_summary(1).consolidated(a).ms_per_hr = 3600*curr_summary(1).consolidated(a).num_ms/curr_summary(1).consolidated(a).tot_dur_s;
                end
            end
            
        else
            a=a+1;
            curr_summary(1).consolidated(a).days_of_TeT = curr_summary(j).days_of_TeT;
            curr_summary(1).consolidated(a).num_ms = mi;
            curr_summary(1).consolidated(a).tot_dur_s = t;
            curr_summary(1).consolidated(a).tot_ms_dur_s = t*curr_summary(j).perc_time_in_microsz/100;
            curr_summary(1).consolidated(a-1).perc_time_in_microsz = 100*curr_summary(1).consolidated(a-1).tot_ms_dur_s/curr_summary(1).consolidated(a-1).tot_dur_s;
            
            if isempty(curr_summary(1).consolidated(a-1).perc_time_in_microsz)
                curr_summary(1).consolidated(a-1).ms_per_hr = 0;
            else
                curr_summary(1).consolidated(a-1).ms_per_hr = 3600*curr_summary(1).consolidated(a-1).num_ms/curr_summary(1).consolidated(a-1).tot_dur_s;
            end
            
            curr_num=1;
            
            if j == size(curr_summary,2)
                curr_summary(1).consolidated(a).perc_time_in_microsz = curr_summary(j).perc_time_in_microsz;
                if isempty(curr_summary(1).consolidated(a).perc_time_in_microsz)
                    curr_summary(1).consolidated(a).ms_per_hr = 0;
                else
                    curr_summary(1).consolidated(a).ms_per_hr = curr_summary(j).ms_per_hr;
                end
            end
            
        end
    else
        curr_num = 1;
        curr_summary(1).consolidated(a).days_of_TeT = curr_summary(j).days_of_TeT;
        curr_summary(1).consolidated(a).tot_dur_s = t;
        curr_summary(1).consolidated(a).tot_ms_dur_s = t*curr_summary(j).perc_time_in_microsz/100;
        curr_summary(1).consolidated(a).num_ms = mi; %curr_summary(j).num_ms;
    end
    
end



if L23==0
animal_struct_fixweight(animal_ID).highdose.L4.microseiz_summary = curr_summary;
else
animal_struct_fixweight(animal_ID).highdose.L23.microseiz_summary = curr_summary;
end

