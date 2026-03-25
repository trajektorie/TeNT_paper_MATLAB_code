

if onep
    for iii = 1:size(recording,2)
        
        if All_EEGs(iii).too_short
        else
            if isempty(All_EEGs(iii).EEG_2_extrap_1000)==0
                
                wave_2 = 0;
                wave_3=0;
                switch (reref_con_ips)
                    case 0
                        wave = All_EEGs(iii).aegminaeg2';   %EEG_extrap_1000';
                    case 1
                        wave = All_EEGs(iii).EEG_2_extrap_1000';
                    case 2
                        wave = All_EEGs(iii).EEG_extrap_1000';
                    case 3
                        wave = All_EEGs(iii).EEG_extrap_1000';
                        wave_2 = All_EEGs(iii).EEG_2_extrap_1000';
                    case 4
                        wave = All_EEGs(iii).EEG_extrap_1000';
                        wave_2 = All_EEGs(iii).EEG_2_extrap_1000';
                        wave_3 = All_EEGs(iii).aegminaeg2';
                end
                
                
                mw = mean(wave);
                sw = std(wave,0);
                
                x=0;
                while sw<1.1
                    wave = wave*10;
                    sw = std(wave,0);
                    x=x+1;
                end
                
                All_EEGs(iii).mw = mean(wave);
                All_EEGs(iii).sw = std(wave,0);
                All_EEGs(iii).eeg_factor = 10^x;
                %All_EEGs(i).EEG_extrap_1000 = wave;
                
                close all
                fss = 1000; %initial.sampl_fr; %in Hz
                time = 1/fss:1/fss:length(wave)/fss;
                steptime = 0.02; %in sec
                windowtime = 0.5; %in sec
                spectra_sf_Hz = 1/steptime
                spec_fac = 100/spectra_sf_Hz;
                ampthr = 1.3; %in SD
                freqthr = 1.5; %in SD
                initial_LP_filter_cutoff_Hz = 1;
                initial_HP_filter_cutoff_Hz = 200;
                freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                min_seiz_length = 1;%0.3;  %in sec
                min_seiz_Hz = 0.5; % was 5 (06/25/18)
                min_num_seiz = 0;
                min_seiz_ISI = 0; %in sec
                %
                %fs=fss
                
                [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                    initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                
                All_EEGs(iii).seize_LF = seize_LF;
                All_EEGs(iii).EEG_analysis_LF = EEG_analysis_LF;
                All_EEGs(iii).FFT_frqs = EEG_analysis_LF.FFT_frqs;
                fouriersp = All_EEGs(iii).EEG_analysis_LF.magvalue_1sided_rel;
                
                %fouriersp = fouriersp(1:size(fouriersp,1)/2,:);
                %sp_hz = 1/steptime;
                inn.msperline = steptime*1000;
                freq = 100
                fouriersp = fouriersp';
                skip_inpaint_nans = 1;
                [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                if skip_inpaint_nans
                else
                    fouriersp_interp(fouriersp_interp==0)=NaN;
                    fouriersp_interp = inpaint_nans(fouriersp_interp);
                end
                All_EEGs(iii).fouriersp_interp = fouriersp_interp;
                
                clear fouriersp_interp
                
                %fouriersp = flipud(fouriersp);
                %imagesc(fouriersp_interp')
                
                close all
                fss = 1000; %initial.sampl_fr; %in Hz
                time = 1/fss:1/fss:length(wave)/fss;
                steptime = 0.02; %in sec
                
                windowtime = 0.5; %in sec
                ampthr = 1.6; %in SD
                freqthr = 1.5; %in SD
                initial_LP_filter_cutoff_Hz = 20;
                initial_HP_filter_cutoff_Hz = 500;
                freqband_lower_lim = 40;  %in Hz
                freqband_upper_lim = 400;  %in Hz
                min_seiz_length = 0;  %in sec
                min_seiz_Hz = 3;
                min_num_seiz = 1;
                min_seiz_ISI = 0; %in sec
                %
                [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                    initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                
                All_EEGs(iii).seize_HF = seize_HF;
                All_EEGs(iii).EEG_analysis_HF = EEG_analysis_HF;
                
                clear pot_seizs
                abb=1;
                for k = 1:size(seize_LF,2)
                    currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                    fc=length(currr);
                    pot_seizs(1,abb:abb+fc-1) = currr;
                    abb=abb+fc;
                end
                
                All_EEGs(iii).pot_seizs = pot_seizs;
                
                clear all_HF_stuff to_remove
                abb=1;
                all_HF_stuff=0
                for k = 1:size(seize_HF,2)
                    if isfield(seize_HF(k),'enind')
                        currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                        fc=length(currr);
                        all_HF_stuff(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                end
                
                to_remove = setdiff(all_HF_stuff,pot_seizs);
                
                wave_bak = wave;
                if to_remove==0
                else
                    wave(round(to_remove),:) = [];
                end
                
                All_EEGs(iii).removed_samples = to_remove;
                
                [spectra,freqs,speccomp,contrib,specstd] = ...
                    spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                
                close all
                
                All_EEGs(iii).spectra = spectra;
                All_EEGs(iii).freqs = freqs;
                All_EEGs(iii).speccomp = speccomp;
                All_EEGs(iii).contrib = contrib;
                All_EEGs(iii).specstd = specstd;
                %All_EEGs(i).HF_band_c = HF_band_c;
                
                figure(iii)
                scatter(All_EEGs(iii).freqs,All_EEGs(iii).spectra)
                
                if wave_2 == 0
                else
                    wave=wave_2;
                    mw = mean(wave);
                    sw = std(wave,0);
                    
                    x=0;
                    while sw<1.1
                        wave = wave*10;
                        sw = std(wave,0);
                        x=x+1;
                    end
                    
                    All_EEGs(iii).mw_2 = mean(wave);
                    All_EEGs(iii).sw_2 = std(wave,0);
                    All_EEGs(iii).eeg_factor_2 = 10^x;
                    %All_EEGs(i).EEG_extrap_1000 = wave;
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.3; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 1;
                    initial_HP_filter_cutoff_Hz = 200;
                    freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                    freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                    min_seiz_length = 1;%0.3;  %in sec
                    min_seiz_Hz = 0.5; % was 5 (06/25/18)
                    min_num_seiz = 0;
                    min_seiz_ISI = 0; %in sec
                    %
                    
                    %
                    [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_LF_2 = seize_LF;
                    All_EEGs(iii).EEG_analysis_LF_2 = EEG_analysis_LF;
                    
                    
                    fouriersp = All_EEGs(iii).EEG_analysis_LF_2.magvalue_1sided_rel;
                    
                    %fouriersp = fouriersp(1:size(fouriersp,1)/2,:);
                    %sp_hz = 1/steptime;
                    inn.msperline = steptime*1000;
                    freq = 100
                    fouriersp = fouriersp';
                    skip_inpaint_nans = 1;
                    [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                    if skip_inpaint_nans
                    else
                        fouriersp_interp(fouriersp_interp==0)=NaN;
                        fouriersp_interp = inpaint_nans(fouriersp_interp);
                    end
                    All_EEGs(iii).fouriersp_interp_2 = fouriersp_interp;
                    
                    clear fouriersp_interp
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.6; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 20;
                    initial_HP_filter_cutoff_Hz = 500;
                    freqband_lower_lim = 40;  %in Hz
                    freqband_upper_lim = 400;  %in Hz
                    min_seiz_length = 0;  %in sec
                    min_seiz_Hz = 3;
                    min_num_seiz = 1;
                    min_seiz_ISI = 0; %in sec
                    %
                    [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_HF_2 = seize_HF;
                    All_EEGs(iii).EEG_analysis_HF_2 = EEG_analysis_HF;
                    
                    % %
                    
                    
                    clear pot_seizs
                    abb=1;
                    for k = 1:size(seize_LF,2)
                        currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                        fc=length(currr);
                        pot_seizs(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                    
                    
                    All_EEGs(iii).pot_seizs_2 = pot_seizs;
                    
                    clear all_HF_stuff to_remove
                    abb=1;
                    all_HF_stuff=0
                    for k = 1:size(seize_HF,2)
                        if isfield(seize_HF(k),'enind')
                            currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                            fc=length(currr);
                            all_HF_stuff(1,abb:abb+fc-1) = currr;
                            abb=abb+fc;
                        end
                    end
                    
                    to_remove = setdiff(all_HF_stuff,pot_seizs);
                    
                    wave_bak = wave;
                    if to_remove==0
                    else
                        wave(round(to_remove),:) = [];
                    end
                    
                    All_EEGs(iii).removed_samples_2 = to_remove;
                    
                    [spectra,freqs,speccomp,contrib,specstd] = ...
                        spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                    
                    close all
                    
                    All_EEGs(iii).spectra_2 = spectra;
                    All_EEGs(iii).freqs_2 = freqs;
                    All_EEGs(iii).speccomp_2 = speccomp;
                    All_EEGs(iii).contrib_2 = contrib;
                    All_EEGs(iii).specstd_2 = specstd;
                    
                end
                
                if wave_3 == 0
                else
                    wave=wave_3;
                    mw = mean(wave);
                    sw = std(wave,0);
                    
                    x=0;
                    while sw<1.1
                        wave = wave*10;
                        sw = std(wave,0);
                        x=x+1;
                    end
                    
                    All_EEGs(iii).mw_3 = mean(wave);
                    All_EEGs(iii).sw_3 = std(wave,0);
                    All_EEGs(iii).eeg_factor_3 = 10^x;
                    %All_EEGs(i).EEG_extrap_1000 = wave;
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.3; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 1;
                    initial_HP_filter_cutoff_Hz = 200;
                    freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                    freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                    min_seiz_length = 1;%0.3;  %in sec
                    min_seiz_Hz = 0.5; % was 5 (06/25/18)
                    min_num_seiz = 0;
                    min_seiz_ISI = 0; %in sec
                    %
                    [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_LF_3 = seize_LF;
                    All_EEGs(iii).EEG_analysis_LF_3 = EEG_analysis_LF;
                    
                    
                    fouriersp = All_EEGs(iii).EEG_analysis_LF_3.magvalue_1sided_rel;
                    
                    %fouriersp = fouriersp(1:size(fouriersp,1)/2,:);
                    %sp_hz = 1/steptime;
                    inn.msperline = steptime*1000;
                    freq = 100
                    fouriersp = fouriersp';
                    skip_inpaint_nans = 1;
                    [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                    if skip_inpaint_nans
                    else
                        fouriersp_interp(fouriersp_interp==0)=NaN;
                        fouriersp_interp = inpaint_nans(fouriersp_interp);
                    end
                    All_EEGs(iii).fouriersp_interp_3 = fouriersp_interp;
                    
                    clear fouriersp_interp
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.6; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 20;
                    initial_HP_filter_cutoff_Hz = 500;
                    freqband_lower_lim = 40;  %in Hz
                    freqband_upper_lim = 400;  %in Hz
                    min_seiz_length = 0;  %in sec
                    min_seiz_Hz = 3;
                    min_num_seiz = 1;
                    min_seiz_ISI = 0; %in sec
                    %
                    [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_HF_3 = seize_HF;
                    All_EEGs(iii).EEG_analysis_HF_3 = EEG_analysis_HF;
                    
                    clear pot_seizs
                    abb=1;
                    for k = 1:size(seize_LF,2)
                        currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                        fc=length(currr);
                        pot_seizs(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                    
                    All_EEGs(iii).pot_seizs_3 = pot_seizs;
                    
                    clear all_HF_stuff to_remove
                    abb=1;
                    all_HF_stuff=0
                    for k = 1:size(seize_HF,2)
                        if isfield(seize_HF(k),'enind')
                            currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                            fc=length(currr);
                            all_HF_stuff(1,abb:abb+fc-1) = currr;
                            abb=abb+fc;
                        end
                    end
                    
                    to_remove = setdiff(all_HF_stuff,pot_seizs);
                    
                    wave_bak = wave;
                    if to_remove==0
                    else
                        wave(round(to_remove),:) = [];
                    end
                    
                    All_EEGs(iii).removed_samples_3 = to_remove;
                    
                    [spectra,freqs,speccomp,contrib,specstd] = ...
                        spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                    
                    close all
                    
                    All_EEGs(iii).spectra_3 = spectra;
                    All_EEGs(iii).freqs_3 = freqs;
                    All_EEGs(iii).speccomp_3 = speccomp;
                    All_EEGs(iii).contrib_3 = contrib;
                    All_EEGs(iii).specstd_3 = specstd;
                    
                end
            end
        end
    end
else
    for iii = 1:size(recording,2)
        if All_EEGs(iii).too_short
        else
            if isempty(All_EEGs(iii).EEG_2_extrap_1000)==0
                Folder = subfolders(iii).name;
                cd(Folder_master)
                cd(Folder)
                
                wave_2 = 0;
                wave_3=0;
                switch (reref_con_ips)
                    case 0
                        wave = All_EEGs(iii).aegminaeg2';   %EEG_extrap_1000';
                    case 1
                        wave = All_EEGs(iii).EEG_2_extrap_1000';
                    case 2
                        wave = All_EEGs(iii).EEG_extrap_1000';
                    case 3
                        wave = All_EEGs(iii).EEG_extrap_1000';
                        wave_2 = All_EEGs(iii).EEG_2_extrap_1000';
                    case 4
                        wave = All_EEGs(iii).EEG_extrap_1000';
                        wave_2 = All_EEGs(iii).EEG_2_extrap_1000';
                        wave_3 = All_EEGs(iii).aegminaeg2';
                end
                
                mw = mean(wave);
                sw = std(wave,0);
                
                x=0;
                while sw<1.1
                    wave = wave*10;
                    sw = std(wave,0);
                    x=x+1;
                end
                
                All_EEGs(iii).mw = mean(wave);
                All_EEGs(iii).sw = std(wave,0);
                All_EEGs(iii).eeg_factor = 10^x;
                
                
                close all
                fss = 1000; %initial.sampl_fr; %in Hz
                time = 1/fss:1/fss:length(wave)/fss;
                steptime = 0.02; %in sec
                windowtime = 0.5; %in sec
                spectra_sf_Hz = 1/steptime
                spec_fac = 100/spectra_sf_Hz;
                ampthr = 1.3; %in SD
                freqthr = 1.5; %in SD
                initial_LP_filter_cutoff_Hz = 1;
                initial_HP_filter_cutoff_Hz = 200;
                freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                min_seiz_length = 1;%0.3;  %in sec
                min_seiz_Hz = 0.5; % was 5 (06/25/18)
                min_num_seiz = 0;
                min_seiz_ISI = 0; %in sec
                %
                
                [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                    initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                
                All_EEGs(iii).seize_LF = seize_LF;
                All_EEGs(iii).EEG_analysis_LF = EEG_analysis_LF;
                All_EEGs(iii).FFT_frqs = EEG_analysis_LF.FFT_frqs;
                fouriersp = All_EEGs(iii).EEG_analysis_LF.magvalue_1sided_rel;
                
                
                inn.msperline = steptime*1000;
                freq = 100
                fouriersp = fouriersp';
                skip_inpaint_nans = 1;
                [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                if skip_inpaint_nans
                else
                    fouriersp_interp(fouriersp_interp==0)=NaN;
                    fouriersp_interp = inpaint_nans(fouriersp_interp);
                end
                All_EEGs(iii).fouriersp_interp = fouriersp_interp;
                
                clear fouriersp_interp
                
                close all
                fss = 1000; %initial.sampl_fr; %in Hz
                time = 1/fss:1/fss:length(wave)/fss;
                steptime = 0.02; %in sec
                
                windowtime = 0.5; %in sec
                ampthr = 1.6; %in SD
                freqthr = 1.5; %in SD
                initial_LP_filter_cutoff_Hz = 20;
                initial_HP_filter_cutoff_Hz = 500;
                freqband_lower_lim = 40;  %in Hz
                freqband_upper_lim = 400;  %in Hz
                min_seiz_length = 0;  %in sec
                min_seiz_Hz = 3;
                min_num_seiz = 1;
                min_seiz_ISI = 0; %in sec
                %
                [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                    initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                
                All_EEGs(iii).seize_HF = seize_HF;
                All_EEGs(iii).EEG_analysis_HF = EEG_analysis_HF;
                
                
                clear pot_seizs
                abb=1;
                for k = 1:size(seize_LF,2)
                    currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                    fc=length(currr);
                    pot_seizs(1,abb:abb+fc-1) = currr;
                    abb=abb+fc;
                end
                
                
                All_EEGs(iii).pot_seizs = pot_seizs;
                
                clear all_HF_stuff to_remove
                abb=1;
                all_HF_stuff=0
                for k = 1:size(seize_HF,2)
                    if isfield(seize_HF(k),'enind')
                        currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                        fc=length(currr);
                        all_HF_stuff(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                end
                
                to_remove = setdiff(all_HF_stuff,pot_seizs);
                
                wave_bak = wave;
                if to_remove==0
                else
                    wave(round(to_remove),:) = [];
                end
                
                All_EEGs(iii).removed_samples = to_remove;
                
                [spectra,freqs,speccomp,contrib,specstd] = ...
                    spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                
                close all
                
                All_EEGs(iii).spectra = spectra;
                All_EEGs(iii).freqs = freqs;
                All_EEGs(iii).speccomp = speccomp;
                All_EEGs(iii).contrib = contrib;
                All_EEGs(iii).specstd = specstd;
                
                figure(iii)
                scatter(All_EEGs(iii).freqs,All_EEGs(iii).spectra)
                
                if wave_2 == 0
                else
                    wave=wave_2;
                    mw = mean(wave);
                    sw = std(wave,0);
                    
                    x=0;
                    while sw<1.1
                        wave = wave*10;
                        sw = std(wave,0);
                        x=x+1;
                    end
                    
                    All_EEGs(iii).mw_2 = mean(wave);
                    All_EEGs(iii).sw_2 = std(wave,0);
                    All_EEGs(iii).eeg_factor_2 = 10^x;
                    
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.3; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 1;
                    initial_HP_filter_cutoff_Hz = 200;
                    freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                    freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                    min_seiz_length = 1;%0.3;  %in sec
                    min_seiz_Hz = 0.5; % was 5 (06/25/18)
                    min_num_seiz = 0;
                    min_seiz_ISI = 0; %in sec
                    
                    [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_LF_2 = seize_LF;
                    All_EEGs(iii).EEG_analysis_LF_2 = EEG_analysis_LF;
                    
                    
                    fouriersp = All_EEGs(iii).EEG_analysis_LF_2.magvalue_1sided_rel;
                    
                    
                    inn.msperline = steptime*1000;
                    freq = 100
                    fouriersp = fouriersp';
                    skip_inpaint_nans = 1;
                    [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                    if skip_inpaint_nans
                    else
                        fouriersp_interp(fouriersp_interp==0)=NaN;
                        fouriersp_interp = inpaint_nans(fouriersp_interp);
                    end
                    All_EEGs(iii).fouriersp_interp_2 = fouriersp_interp;
                    
                    clear fouriersp_interp
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.6; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 20;
                    initial_HP_filter_cutoff_Hz = 500;
                    freqband_lower_lim = 40;  %in Hz
                    freqband_upper_lim = 400;  %in Hz
                    min_seiz_length = 0;  %in sec
                    min_seiz_Hz = 3;
                    min_num_seiz = 1;
                    min_seiz_ISI = 0; %in sec
                    %
                    [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_HF_2 = seize_HF;
                    All_EEGs(iii).EEG_analysis_HF_2 = EEG_analysis_HF;
                    
                    
                    clear pot_seizs
                    abb=1;
                    for k = 1:size(seize_LF,2)
                        currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                        fc=length(currr);
                        pot_seizs(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                    
                    
                    All_EEGs(iii).pot_seizs_2 = pot_seizs;
                    
                    clear all_HF_stuff to_remove
                    abb=1;
                    all_HF_stuff=0
                    for k = 1:size(seize_HF,2)
                        if isfield(seize_HF(k),'enind')
                            currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                            fc=length(currr);
                            all_HF_stuff(1,abb:abb+fc-1) = currr;
                            abb=abb+fc;
                        end
                    end
                    
                    to_remove = setdiff(all_HF_stuff,pot_seizs);
                    
                    wave_bak = wave;
                    if to_remove==0
                    else
                        wave(round(to_remove),:) = [];
                    end
                    
                    All_EEGs(iii).removed_samples_2 = to_remove;
                    
                    [spectra,freqs,speccomp,contrib,specstd] = ...
                        spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                    
                    close all
                    
                    All_EEGs(iii).spectra_2 = spectra;
                    All_EEGs(iii).freqs_2 = freqs;
                    All_EEGs(iii).speccomp_2 = speccomp;
                    All_EEGs(iii).contrib_2 = contrib;
                    All_EEGs(iii).specstd_2 = specstd;
                    
                end
                
                
                if wave_3 == 0
                else
                    wave=wave_3;
                    mw = mean(wave);
                    sw = std(wave,0);
                    
                    x=0;
                    while sw<1.1
                        wave = wave*10;
                        sw = std(wave,0);
                        x=x+1;
                    end
                    
                    All_EEGs(iii).mw_3 = mean(wave);
                    All_EEGs(iii).sw_3 = std(wave,0);
                    All_EEGs(iii).eeg_factor_3 = 10^x;
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.3; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 1;
                    initial_HP_filter_cutoff_Hz = 200;
                    freqband_lower_lim = 0.5;  %in Hz, was 7 (06/26/18)
                    freqband_upper_lim = 30;  %in Hz, was 12 (06/26/18)
                    min_seiz_length = 1;%0.3;  %in sec
                    min_seiz_Hz = 0.5; % was 5 (06/25/18)
                    min_num_seiz = 0;
                    min_seiz_ISI = 0; %in sec
                    %
                    
                    [seize_LF,EEG_analysis_LF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_LF_3 = seize_LF;
                    All_EEGs(iii).EEG_analysis_LF_3 = EEG_analysis_LF;
                    
                    
                    fouriersp = All_EEGs(iii).EEG_analysis_LF_3.magvalue_1sided_rel;
                    
                    inn.msperline = steptime*1000;
                    freq = 100
                    fouriersp = fouriersp';
                    skip_inpaint_nans = 1;
                    [fouriersp_interp,rew] = cat_and_deltaf_interp(fouriersp,0,inn,freq,skip_inpaint_nans);
                    if skip_inpaint_nans
                    else
                        fouriersp_interp(fouriersp_interp==0)=NaN;
                        fouriersp_interp = inpaint_nans(fouriersp_interp);
                    end
                    All_EEGs(iii).fouriersp_interp_3 = fouriersp_interp;
                    
                    clear fouriersp_interp
                    
                    close all
                    fss = 1000; %initial.sampl_fr; %in Hz
                    time = 1/fss:1/fss:length(wave)/fss;
                    steptime = 0.02; %in sec
                    windowtime = 0.5; %in sec
                    ampthr = 1.6; %in SD
                    freqthr = 1.5; %in SD
                    initial_LP_filter_cutoff_Hz = 20;
                    initial_HP_filter_cutoff_Hz = 500;
                    freqband_lower_lim = 40;  %in Hz
                    freqband_upper_lim = 400;  %in Hz
                    min_seiz_length = 0;  %in sec
                    min_seiz_Hz = 3;
                    min_num_seiz = 1;
                    min_seiz_ISI = 0; %in sec
                    %
                    [seize_HF,EEG_analysis_HF] = autoseizureread_Atul(Folder,wave, time, windowtime, steptime, fss,ampthr,initial_LP_filter_cutoff_Hz,...
                        initial_HP_filter_cutoff_Hz,min_seiz_length,min_seiz_Hz,min_num_seiz,freqband_lower_lim,freqband_upper_lim,min_seiz_ISI,freqthr);
                    
                    All_EEGs(iii).seize_HF_3 = seize_HF;
                    All_EEGs(iii).EEG_analysis_HF_3 = EEG_analysis_HF;
                end
                
                clear pot_seizs
                abb=1;
                for k = 1:size(seize_LF,2)
                    currr = seize_LF(k).stind*fss:1:seize_LF(k).enind*fss;
                    fc=length(currr);
                    pot_seizs(1,abb:abb+fc-1) = currr;
                    abb=abb+fc;
                end
                
                
                All_EEGs(iii).pot_seizs_3 = pot_seizs;
                
                clear all_HF_stuff to_remove
                abb=1;
                all_HF_stuff=0
                for k = 1:size(seize_HF,2)
                    if isfield(seize_HF(k),'enind')
                        currr = seize_HF(k).stind*fss:1:seize_HF(k).enind*fss;
                        fc=length(currr);
                        all_HF_stuff(1,abb:abb+fc-1) = currr;
                        abb=abb+fc;
                    end
                end
                
                to_remove = setdiff(all_HF_stuff,pot_seizs);
                
                wave_bak = wave;
                if to_remove==0
                else
                    wave(round(to_remove),:) = [];
                end
                
                All_EEGs(iii).removed_samples_3 = to_remove;
                
                [spectra,freqs,speccomp,contrib,specstd] = ...
                    spectopo(wave', 0, fss, 'freq',freq, 'chanlocs', 1,'limits', [0 60 NaN NaN -10 10], 'freqfac',8,'plot','off');
                
                close all
                
                All_EEGs(iii).spectra_3 = spectra;
                All_EEGs(iii).freqs_3 = freqs;
                All_EEGs(iii).speccomp_3 = speccomp;
                All_EEGs(iii).contrib_3 = contrib;
                All_EEGs(iii).specstd_3 = specstd;
               
            end
        end
    end
end



for iii = 1:size(recording,2)
    if All_EEGs(iii).too_short
    else
        rec = iii
        if recording(1).initial.datedr(1,iii)==0 
            morlet_extrap_1 = 0;
            morlet_extrap_2 = 0;
        else
            eeg1 = All_EEGs(rec).EEG_extrap_1000';
            eeg2 = All_EEGs(rec).EEG_2_extrap_1000';
            low_freq = 0;
            high_freq = 500;
            fs = 1000;

            morlet_wavelet_1 = make_morlet_wavelet_one_channel(low_freq,high_freq,fs,eeg1);
            morlet_wavelet_1 = morlet_wavelet_1';
            freq = 100;
            morlet_extrap_1  = zeros(round(length(morlet_wavelet_1)/(fs/freq)),size(morlet_wavelet_1,2));
            for j = 1:size(morlet_extrap_1,2)
                morlet_extrapping = j
                for i = 1: size(morlet_extrap_1,1)
                    morlet_extrap_1(i,j) = morlet_wavelet_1(round((i-1)*fs/freq)+1,j);

                end
            end
            clear morlet_wavelet_1
            All_EEGs(iii).morlet_extrap_1 = morlet_extrap_1;

            morlet_wavelet_2 = make_morlet_wavelet_one_channel(low_freq,high_freq,fs,eeg2);

            morlet_wavelet_2 = morlet_wavelet_2';

            morlet_extrap_2  = zeros(round(length(morlet_wavelet_2)/(fs/freq)),size(morlet_wavelet_2,2));

            for j = 1:size(morlet_extrap_2,2)
                morlet_extrapping = j
                for i = 1: size(morlet_extrap_2,1)

                    morlet_extrap_2(i,j) = morlet_wavelet_2(round((i-1)*fs/freq)+1,j);
                end
            end
            clear morlet_wavelet_2
            All_EEGs(iii).morlet_extrap_2 = morlet_extrap_2;

        end

    end
end


for iii = 1:size(recording,2)
    Folder = subfolders(iii).name;
    cd(Folder_master)
    cd(Folder)
    %which channel is better?
    
    eeg1 = All_EEGs(iii).EEG_extrap_1000;
    
    eeg2 = All_EEGs(iii).EEG_2_extrap_1000;
    
    figure(789)
    subplot(2,1,1)
    plot(eeg1(1,1:20000))
    subplot(2,1,2)
    plot(eeg2(1,1:20000))
    
    options.WindowStyle = 'normal';
    prompt = {'EEG1 or EEG2 better?'};
    dlg_title = 'better EEG?';
    num_lines = 1;
    def = {'1'};
    answer = inputdlg(prompt,dlg_title,num_lines,def,options);
    rd = str2mat(answer);
    lambda = str2num(rd);
    
    if lambda==1
        mor = All_EEGs(iii).morlet_extrap_1;
    else
        mor = All_EEGs(iii).morlet_extrap_2;
    end
    
    mor_LF_avg = mean(mor(:,[6:9 13:16]),2);
    
    mmla = mean(mor_LF_avg)
    mdmla = median(mor_LF_avg)
    smla = std(mor_LF_avg)
    
    thrz = mmla + smla*2.1
    
    figure(463)
    plot(mor_LF_avg(1:14000,1))
    
    
    options.WindowStyle = 'normal';
    prompt = {'threshold?'};
    dlg_title = '?seizure threshold';
    num_lines = 1;
    def = {'0.01'};
    answer = inputdlg(prompt,dlg_title,num_lines,def,options);
    rd = str2mat(answer);
    lambda = str2num(rd);
    thr = lambda
    %threshold mor_LF_avg
    
    All_EEGs_stats(iii).thr_discrep = thr-thrz;
     All_EEGs_stats(iii).thrz = thrz
     All_EEGs_stats(iii).mor_LF_avg = mor_LF_avg;
     
    thr=thrz;
    mor_LF_avg_thr = mor_LF_avg - thr;
    mor_LF_avg_thr(mor_LF_avg_thr<0) = 0;
    szs_binary = zeros(size(mor_LF_avg_thr));
    szs_binary = mor_LF_avg_thr;
    szs_binary(szs_binary>0) = 1;
    
    [s_inds szs] = find(szs_binary>0);
    
    
    All_EEGs(iii).mor_LF_avg = mor_LF_avg;
    All_EEGs(iii).mor_LF_avg_thr = mor_LF_avg_thr;
    All_EEGs(iii).szs_binary = szs_binary;
    All_EEGs(iii).s_inds = s_inds;
    tot_dur_sec = size(mor_LF_avg_thr,1)/100;
    All_EEGs(iii).tot_dur_in_szs_s = sum(szs_binary)/100;
    
    
     All_EEGs_stats(iii).mor_LF_avg = mor_LF_avg;
    All_EEGs_stats(iii).mor_LF_avg_thr = mor_LF_avg_thr;
    All_EEGs_stats(iii).szs_binary = szs_binary;
    All_EEGs_stats(iii).s_inds = s_inds;
    tot_dur_sec = size(mor_LF_avg_thr,1)/100;
    All_EEGs_stats(iii).tot_dur_in_szs_s = sum(szs_binary)/100;
    
    a = 1;
    b = 1;
    half_sec=3
    All_EEGs(iii).seiz=[]
    if All_EEGs(iii).tot_dur_in_szs_s>0 % && sum(microseiz_summary(i).ca_stats_deconv.microszs_binary(1:10)==0)
        
        micro_dt = diff(szs_binary);
        
        
        [ep,op] = find(micro_dt == 1);
        [pip,pup] = find(micro_dt == -1);
        
        
        if pip(1,1) < ep(1,1)
            pip(1,:) = []
        end
        est=0
        est = find(ep<half_sec*33)
        if est
            pip(1,:) = []
        end
        ep(find(ep<half_sec*33)) = []
        pip(find(pip<half_sec*33)) = []
        if pip(1,1) < ep(1,1)
            pip(1,:) = []
            
        end
        jut=1;
        if initial.no_imaging(1,iii)
            recording(iii).initial2.samplingratehz = 10000
        end
        
        for ju = 1:length(pip)
            % if ep(ju,1)>half_sec*100
            if (ep(ju,1) > 100*add_params.first_frame(1,iii)/recording(iii).initial2.samplingratehz && ...
                    (ep(ju,1) < 100*add_params.last_frame(1,iii)/recording(iii).initial2.samplingratehz) || add_params.last_frame(1,iii) == 0)
                All_EEGs(iii).seiz(jut).start = ep(ju,1);
                All_EEGs(iii).seiz(jut).end = pip(ju,1);
                All_EEGs(iii).seiz(jut).length_s = (pip(ju,1) - ep(ju,1))/100;
                [All_EEGs(iii).seiz(jut).max_amp, mpl] = max(mor_LF_avg_thr(ep(ju,1):pip(ju,1)));
                All_EEGs(iii).seiz(jut).max_loc = ep(ju,1) + mpl;
               
                jut=jut+1;
                
                
                if jut>2 && (All_EEGs(iii).seiz(jut-1).start - ...
                        All_EEGs(iii).seiz(jut-2).end) < 65     %edited 20230816 JM
                    
                    All_EEGs(iii).seiz(jut-2).end = ...
                        All_EEGs(iii).seiz(jut-1).end;
                    All_EEGs(iii).seiz(jut-1).end = [];
                    All_EEGs(iii).seiz(jut-1).start = [];
                    
                    All_EEGs(iii).seiz(jut-2).length_s = (All_EEGs(iii).seiz(jut-2).end - ...
                        All_EEGs(iii).seiz(jut-2).start)/100;
                    All_EEGs(iii).seiz(jut-1).length_s = [];
                    %
                    jut=jut-1;
                end
                
            end
           
        end
        All_EEGs(iii).seiz(1).num_ms = jut-1;
        All_EEGs(iii).seiz(1).ms_per_hr = ((jut-1) / tot_dur_sec)*3600;
        % 
        All_EEGs(iii).seiz(1).seiz = All_EEGs(iii).seiz;
        All_EEGs(iii).seiz(1).tot_dur_s = tot_dur_sec;
        tmprej = 0;
        for j = 1:size(All_EEGs(iii).seiz,2)
            if ~isempty(All_EEGs(iii).seiz(j).start)
                tmprej(j,1) = All_EEGs(iii).seiz(j).start;
                tmprej(j,2) = All_EEGs(iii).seiz(j).end;
                
            end
        end
        save TMPREJ.mat tmprej
        
        
         All_EEGs_stats(iii).seiz = All_EEGs(iii).seiz;

         close all
         figure(809)

         plot(All_EEGs(iii).EEG_extrap_1000)
         hold on
         xc=size(All_EEGs(iii).seiz,2)

         for v = 1:xc

             x = All_EEGs(iii).seiz(1).seiz(v).start*10
             xx = All_EEGs(iii).seiz(1).seiz(v).end*10
             if isempty(x)
             else
                 line([x x],[0 1.5],'Color',[0 0 0])
                 hold on
                 line([xx xx],[0 1.5],'Color',[1 0 0])
                 hold on
             end
         end
         saveas(809,[Folder 'EEG_w_seiz_rec' num2str(iii) '.fig' ],'fig');

    end
end


%identify 9Hz burst trains
load('mean_9Hz_burst.mat')
for iii = 1:size(recording,2)
    Folder = subfolders(iii).name;
    cd(Folder_master)
    cd(Folder)
    
    %make sure it's the preferred EEG
    All_EEGs_stats(iii).seiz_9Hz=[];
    
    eeg1 = All_EEGs(iii).EEG_extrap_1000(1,:);
    eeg2 = All_EEGs(iii).EEG_2_extrap_1000(1,:);
    
    figure(789)
    subplot(2,1,1)
    plot(eeg1(1,1:min(40000,length(eeg1))))
    subplot(2,1,2)
    plot(eeg2(1,1:min(40000,length(eeg1))))
    
    options.WindowStyle = 'normal';
    prompt = {'EEG1 or EEG2 better?'};
    dlg_title = 'better EEG?';
    num_lines = 1;
    def = {'1'};
    answer = inputdlg(prompt,dlg_title,num_lines,def,options);
    rd = str2mat(answer);
    preferee = str2num(rd);
    
    if preferee==1
        mo = All_EEGs(iii).morlet_extrap_1;
        eo = All_EEGs(iii).EEG_extrap_1000;
    else
        mo = All_EEGs(iii).morlet_extrap_2;
        eo = All_EEGs(iii).EEG_2_extrap_1000(1,:);
    end
    
    
    EEG_bp_9Hz = bandpass(eo,[8 11],1000);
    EEG_bp_250to500Hz = bandpass(eo,[250 499],1000);
    
    
    daEEG_bp_9Hz = abs(diff(EEG_bp_9Hz));
    daEEG_bp_250to500Hz = abs(diff(EEG_bp_250to500Hz));
    clear emo9 emo25 cmo pcmo
    
    tic
    for k = 151: length(daEEG_bp_9Hz)-150
        
        
        c = sum(daEEG_bp_9Hz(1,k-150:k+150));
        d = sum(daEEG_bp_250to500Hz(1,k-150:k+150));
        
        emo9(k,1) = c;
        emo25(k,1) = d;
    end
    toc
    
    memo9 = median(emo9)
    
    mademo9 = emo9-memo9;
    absemo9 = abs(mademo9);
    mad9 = median(absemo9)*1.4826;
    thr9 = memo9+2.8*mad9
    
    memo25 = median(emo25)
    mademo25 = emo25-memo25;
    absemo25 = abs(mademo25);
    mad25 = median(absemo25)*1.4826;
    thr25 = memo25+8.3*mad25
    
    All_EEGs_stats(iii).seiz_9Hz.thr9= thr9;
    All_EEGs_stats(iii).seiz_9Hz.thr25= thr25;
    
    thremo9 = zeros(size(emo9));
    thremo25 = zeros(size(emo25));
    semo925 = zeros(size(emo25));
    burst_9Hz = zeros(size(emo25));
    for k = 1: length(emo9)
        if emo9(k,1)>thr9
            thremo9(k,1) = 0.5;
        end
        if emo25(k,1)>thr25
            thremo25(k,1) = 0.5;
        end
    end
    
    semo925 = thremo9 + thremo25;
    burst_9Hz=semo925>0.5;
    
    cmo = emo9;
    pcmo = emo25;
    
    All_EEGs_stats(iii).seiz_9Hz.burst_9Hz= burst_9Hz;
    All_EEGs_stats(iii).seiz_9Hz.pcmo= pcmo;
    All_EEGs_stats(iii).seiz_9Hz.cmo= cmo;
    %add a condition that removes events <0.3sec in duration
    clear s_inds szs
    [s_inds szs] = find(burst_9Hz>0.5);
    
    tot_dur_sec = size(burst_9Hz,1)/1000;
    All_EEGs_stats(iii).seiz_9Hz.tot_dur_in_szs_s = sum(burst_9Hz)/1000;
    
    
    All_EEGs_stats(iii).seiz_9Hz.szs_binary = burst_9Hz;
    All_EEGs_stats(iii).seiz_9Hz.s_inds = s_inds;
    
    All_EEGs_stats(iii).seiz_9Hz.tot_dur_in_szs_s = sum(burst_9Hz)/1000;
    
    a = 1;
    b = 1;
    half_sec=3
    All_EEGs_stats(iii).seiz_9Hz.seiz=[]
    if All_EEGs_stats(iii).seiz_9Hz.tot_dur_in_szs_s>0 % && sum(microseiz_summary(i).ca_stats_deconv.microszs_binary(1:10)==0)
        
        micro_dt = diff(burst_9Hz);
        
        [ep,op] = find(micro_dt == 1);
        [pip,pup] = find(micro_dt == -1);
        
        if pip(1,1) < ep(1,1)
            pip(1,:) = []
        end
        est=0
        est = find(ep<half_sec*33)
        if est
            pip(1,:) = []
        end
        ep(find(ep<half_sec*33)) = []
        pip(find(pip<half_sec*33)) = []
        if pip(1,1) < ep(1,1)
            pip(1,:) = []
        end
        
        jut=1;
        if initial.no_imaging(1,iii)
            recording(iii).initial2.samplingratehz = 10000
        end
        
        for ju = 1:length(pip)
            % if ep(ju,1)>half_sec*100
            if (ep(ju,1) > 1000*add_params.first_frame(1,iii)/recording(iii).initial2.samplingratehz && ...
                    (ep(ju,1) < 100*add_params.last_frame(1,iii)/recording(iii).initial2.samplingratehz) || ...
                    add_params.last_frame(1,iii) == 0)
                All_EEGs_stats(iii).seiz_9Hz.seiz(jut).start = ep(ju,1);
                All_EEGs_stats(iii).seiz_9Hz.seiz(jut).end = pip(ju,1);
                All_EEGs_stats(iii).seiz_9Hz.seiz(jut).length_s = (pip(ju,1) - ep(ju,1))/1000;
                [All_EEGs_stats(iii).seiz_9Hz.seiz(jut).max_amp, mpl] = max(pcmo(ep(ju,1):pip(ju,1)));
                All_EEGs_stats(iii).seiz_9Hz.seiz(jut).max_loc = ep(ju,1) + mpl;
                
                %
                jut=jut+1;
                
                if jut>2 && (All_EEGs_stats(iii).seiz_9Hz.seiz(jut-1).start - ...
                        All_EEGs_stats(iii).seiz_9Hz.seiz(jut-2).end) < 550     %edited 20230816 JM
                    All_EEGs_stats(iii).seiz_9Hz.seiz(jut-2).end = ...
                        All_EEGs_stats(iii).seiz_9Hz.seiz(jut-1).end;
                    All_EEGs_stats(iii).seiz_9Hz.seiz(jut-1).end = [];
                    All_EEGs_stats(iii).seiz_9Hz.seiz(jut-1).start = [];
                    All_EEGs_stats(iii).seiz_9Hz.seiz(jut-2).length_s = (All_EEGs_stats(iii).seiz_9Hz.seiz(jut-2).end - ...
                        All_EEGs_stats(iii).seiz_9Hz.seiz(jut-2).start)/1000;
                    All_EEGs_stats(iii).seiz_9Hz.seiz(jut-1).length_s = [];
                    jut=jut-1;
                end
                
            end
           
        end
        All_EEGs_stats(iii).seiz_9Hz.seiz(1).num_ms = jut-1;
        All_EEGs_stats(iii).seiz_9Hz.seiz(1).ms_per_hr = ((jut-1) / tot_dur_sec)*3600;
      
        All_EEGs_stats(iii).seiz_9Hz.seiz(1).tot_dur_s = tot_dur_sec;
        tmprej = 0;
        for j = 1:size(All_EEGs_stats(iii).seiz_9Hz.seiz,2)
            if isfield(All_EEGs_stats(iii).seiz_9Hz.seiz(j),'start')
                if ~isempty(All_EEGs_stats(iii).seiz_9Hz.seiz(j).start)
                    if (All_EEGs_stats(iii).seiz_9Hz.seiz(j).end - ...
                            All_EEGs_stats(iii).seiz_9Hz.seiz(j).start >250)
                        All_EEGs_stats(iii).seiz_9Hz.seiz(j).too_short=0
                        tmprej(j,1) = All_EEGs_stats(iii).seiz_9Hz.seiz(j).start;
                        tmprej(j,2) = All_EEGs_stats(iii).seiz_9Hz.seiz(j).end;
                        session_9Hz(1).All_EEGs(iii).tmprej_9Hz(j,1) = tmprej(j,1);
                        session_9Hz(1).All_EEGs(iii).tmprej_9Hz(j,2) = tmprej(j,2);
                        
                    else
                        All_EEGs_stats(iii).seiz_9Hz.seiz(j).too_short=1
                    end
                end
            end
        end
        save TMPREJ_9Hz_bursts_longerthanpoint3sec.mat tmprej
        
        close all
        figure(809)
        plot(eo)
        hold on
        xc=size(All_EEGs_stats(iii).seiz_9Hz.seiz,2)
        if isfield(All_EEGs_stats(iii).seiz_9Hz.seiz(j),'start')
            for v = 1:xc
                if All_EEGs_stats(iii).seiz_9Hz.seiz(v).too_short==1
                else
                    x = All_EEGs_stats(iii).seiz_9Hz.seiz(v).start
                    xx = All_EEGs_stats(iii).seiz_9Hz.seiz(v).end
                    if isempty(x)
                    else
                        line([x x],[0 1.5],'Color',[0 0 0])
                        hold on
                        line([xx xx],[0 1.5],'Color',[1 0 0])
                        hold on
                    end
                end
            end
          
        end
    end
    session_9Hz(1).All_EEGs_stats = All_EEGs_stats
end



 save All_EEGs_stats.mat All_EEGs_stats session_9Hz -v7.3






