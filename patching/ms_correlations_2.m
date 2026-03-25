
%function [msc_2] = ms_correlations_2(results,microseiz_summary)
a=1;
for iii = 1:size(recording,2)
    onep = 0
    close all
    Folder = subfolders(iii).name;
    cd(Folder_master)
    cd(Folder)
    
    vnap = results(iii).ms_corr.vnap_100Hz;
    msn = ms(iii).microseiz
    oopsi100 = recording(iii).EEG_results_nonoise.oopsi_interp_avg;
    
    fr100 = results(iii).spike_corrs.results.firing_rate_Hz_100Hz;
    if isempty(msn)
    else
        for k = 1:size(msn,2)
            st = msn(k).start;
            en = msn(k).end;
            if ~isempty(en)
            if en+500>length(fr100) || isempty(msn(k).length_s) || st-500<0 || st-150>length(fr100)
            else
                all_ms_lengths(a,1) = msn(k).length_s;
                
                msc_2.all_pre_start_Vm_neg2to1point5sec_mean(a,1) = mean(vnap(st-200:st-150,1));
                msc_2.all_post_start_Vm_pos1to1point5sec_mean(a,1) = ...
                    mean(vnap(st+100:st+150,1));
                msc_2.all_pre_end_Vm_negpoint5tozerosec_mean(a,1) =mean(vnap(en-50:en,1));
                msc_2.all_post_end_Vm_pos1point5to2sec_mean(a,1) = ...
                    mean(vnap(en+150:en+200,1));
                
                msc_2.all_pre_end_Vm_neg2to1sec_mean(a,1) =mean(vnap(en-200:en-100,1));
                msc_2.all_post_end_Vm_pos1to2sec_mean(a,1) = ...
                    mean(vnap(en+100:en+200,1));
                msc_2.all_pre_start_Vm_neg2to1sec_mean(a,1) =mean(vnap(st-200:st-100,1));
                msc_2.all_post_start_Vm_pos1to2sec_mean(a,1) = ...
                    mean(vnap(st+100:st+200,1));
                
                %same for firing rates
                msc_2.all_pre_start_fr100_neg2to1point5sec_mean(a,1) = mean(fr100(st-200:st-150,1));
                msc_2.all_post_start_fr100_pos1to1point5sec_mean(a,1) = ...
                    mean(fr100(st+100:st+150,1));
                msc_2.all_pre_end_fr100_negpoint5tozerosec_mean(a,1) =mean(fr100(en-50:en,1));
                msc_2.all_post_end_fr100_pos1point5to2sec_mean(a,1) = ...
                    mean(fr100(en+150:en+200,1));
                
                msc_2.all_pre_end_fr100_neg2to1sec_mean(a,1) =mean(fr100(en-200:en-100,1));
                msc_2.all_post_end_fr100_pos1to2sec_mean(a,1) = ...
                    mean(fr100(en+100:en+200,1));
                msc_2.all_pre_start_fr100_neg2to1sec_mean(a,1) =mean(fr100(st-200:st-100,1));
                msc_2.all_post_start_fr100_pos1to2sec_mean(a,1) = ...
                    mean(fr100(st+100:st+200,1));
                
                msc_2.all_pre_end_oopsi100_neg2to1sec_mean(a,1) =mean(oopsi100(en-200:en-100,1));
                msc_2.all_post_end_oopsi100_pos1to2sec_mean(a,1) = ...
                    mean(oopsi100(en+100:en+200,1));
                msc_2.all_pre_start_oopsi100_neg2to1sec_mean(a,1) =mean(oopsi100(st-200:st-100,1));
                msc_2.all_post_start_oopsi100_pos1to2sec_mean(a,1) = ...
                    mean(oopsi100(st+100:st+200,1));
                
                %and isolate the segments for shaded errorbar plotting
                msc_2.fr100_start_segs(a,:) = fr100(st-500:st+500,1);
                msc_2.fr100_end_segs(a,:) = fr100(en-500:en+500,1);
                msc_2.vnap_start_segs(a,:) = vnap(st-500:st+500,1);
                msc_2.vnap_end_segs(a,:) = vnap(en-500:en+500,1);
                msc_2.pop_ca_start_mean(a,:) = mean(oopsi100(st-500:st+500,:),2);
                msc_2.pop_ca_end_mean(a,:) = mean(oopsi100(en-500:en+500,:),2);
                msc_2.pop_ca_start_std(a,:) = std(oopsi100(st-500:st+500,:),0,2);
                msc_2.pop_ca_end_std(a,:) = std(oopsi100(en-500:en+500,:),0,2);
                
                a=a+1;
            end
            end
        end
    end
end






%function [msc_2] = ms_correlations_2(results,microseiz_summary)
a=1;
for iii = 1:size(recording,2)
    onep = 0
    close all
    Folder = subfolders(iii).name;
    cd(Folder_master)
    cd(Folder)
    
    vnap = results(iii).ms_corr.vnap_100Hz;
    msn = ms(iii).microseiz
    oopsi100 = recording(iii).EEG_results_nonoise.oopsi_interp_avg;
    
    fr100 = results(iii).spike_corrs.results.firing_rate_Hz_100Hz;
    if isempty(msn)
    else
        for k = 1:size(msn,2)
            if k==ms_to_use(iii,1)
                st = msn(k).start;
                en = msn(k).end;
                if en+500>length(fr100)
                else
                    all_ms_lengths(a,1) = msn(k).length_s;
                    
                    msc_2_1percell.all_pre_start_Vm_neg2to1point5sec_mean(a,1) = mean(vnap(st-200:st-150,1));
                    msc_2_1percell.all_post_start_Vm_pos1to1point5sec_mean(a,1) = ...
                        mean(vnap(st+100:st+150,1));
                    msc_2_1percell.all_pre_end_Vm_negpoint5tozerosec_mean(a,1) =mean(vnap(en-50:en,1));
                    msc_2_1percell.all_post_end_Vm_pos1point5to2sec_mean(a,1) = ...
                        mean(vnap(en+150:en+200,1));
                    
                    msc_2_1percell.all_pre_end_Vm_neg2to1sec_mean(a,1) =mean(vnap(en-200:en-100,1));
                    msc_2_1percell.all_post_end_Vm_pos1to2sec_mean(a,1) = ...
                        mean(vnap(en+100:en+200,1));
                    msc_2_1percell.all_pre_start_Vm_neg2to1sec_mean(a,1) =mean(vnap(st-200:st-100,1));
                    msc_2_1percell.all_post_start_Vm_pos1to2sec_mean(a,1) = ...
                        mean(vnap(st+100:st+200,1));
                    
                     msc_2_1percell.all_pre_end_Vm_neg3to2sec_mean(a,1) =mean(vnap(en-300:en-200,1));
                    msc_2_1percell.all_post_end_Vm_pos2to3sec_mean(a,1) = ...
                        mean(vnap(en+200:en+300,1));
                    msc_2_1percell.all_pre_start_Vm_neg3to2sec_mean(a,1) =mean(vnap(st-300:st-200,1));
                    msc_2_1percell.all_post_start_Vm_pos2to3sec_mean(a,1) = ...
                        mean(vnap(st+200:st+300,1));
                    
                    %same for firing rates
                    msc_2_1percell.all_pre_start_fr100_neg2to1point5sec_mean(a,1) = mean(fr100(st-200:st-150,1));
                    msc_2_1percell.all_post_start_fr100_pos1to1point5sec_mean(a,1) = ...
                        mean(fr100(st+100:st+150,1));
                    msc_2_1percell.all_pre_end_fr100_negpoint5tozerosec_mean(a,1) =mean(fr100(en-50:en,1));
                    msc_2_1percell.all_post_end_fr100_pos1point5to2sec_mean(a,1) = ...
                        mean(fr100(en+150:en+200,1));
                    
                    msc_2_1percell.all_pre_end_fr100_neg2to1sec_mean(a,1) =mean(fr100(en-200:en-100,1));
                    msc_2_1percell.all_post_end_fr100_pos1to2sec_mean(a,1) = ...
                        mean(fr100(en+100:en+200,1));
                    msc_2_1percell.all_pre_start_fr100_neg2to1sec_mean(a,1) =mean(fr100(st-200:st-100,1));
                    msc_2_1percell.all_post_start_fr100_pos1to2sec_mean(a,1) = ...
                        mean(fr100(st+100:st+200,1));
                    
                       msc_2_1percell.all_pre_end_fr100_neg3to2sec_mean(a,1) =mean(fr100(en-300:en-200,1));
                    msc_2_1percell.all_post_end_fr100_pos2to3sec_mean(a,1) = ...
                        mean(fr100(en+200:en+300,1));
                    msc_2_1percell.all_pre_start_fr100_neg3to2sec_mean(a,1) =mean(fr100(st-300:st-200,1));
                    msc_2_1percell.all_post_start_fr100_pos2to3sec_mean(a,1) = ...
                        mean(fr100(st+200:st+300,1));
                    
                    
                    % pop ca
                    
                    msc_2_1percell.all_pre_end_oopsi100_neg2to1sec_mean(a,1) =mean(oopsi100(en-200:en-100,1));
                    msc_2_1percell.all_post_end_oopsi100_pos1to2sec_mean(a,1) = ...
                        mean(oopsi100(en+100:en+200,1));
                    msc_2_1percell.all_pre_start_oopsi100_neg2to1sec_mean(a,1) =mean(oopsi100(st-200:st-100,1));
                    msc_2_1percell.all_post_start_oopsi100_pos1to2sec_mean(a,1) = ...
                        mean(oopsi100(st+100:st+200,1));
                    
                      msc_2_1percell.all_pre_end_oopsi100_neg3to2sec_mean(a,1) =mean(oopsi100(en-300:en-200,1));
                    msc_2_1percell.all_post_end_oopsi100_pos2to3sec_mean(a,1) = ...
                        mean(oopsi100(en+200:en+300,1));
                    msc_2_1percell.all_pre_start_oopsi100_neg3to2sec_mean(a,1) =mean(oopsi100(st-300:st-200,1));
                    msc_2_1percell.all_post_start_oopsi100_pos2to3sec_mean(a,1) = ...
                        mean(oopsi100(st+200:st+300,1));
                    
                    %and isolate the segments for shaded errorbar plotting
                    msc_2_1percell.fr100_start_segs(a,:) = fr100(st-500:st+500,1);
                    msc_2_1percell.fr100_end_segs(a,:) = fr100(en-500:en+500,1);
                    msc_2_1percell.vnap_start_segs(a,:) = vnap(st-500:st+500,1);
                    msc_2_1percell.vnap_end_segs(a,:) = vnap(en-500:en+500,1);
                    msc_2_1percell.pop_ca_start_mean(a,:) = mean(oopsi100(st-500:st+500,:),2);
                    msc_2_1percell.pop_ca_end_mean(a,:) = mean(oopsi100(en-500:en+500,:),2);
                    msc_2_1percell.pop_ca_start_std(a,:) = std(oopsi100(st-500:st+500,:),0,2);
                    msc_2_1percell.pop_ca_end_std(a,:) = std(oopsi100(en-500:en+500,:),0,2);
                    
                    a=a+1;
                end
            end
        end
    end
end













