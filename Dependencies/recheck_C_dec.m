

%for iii=1:3 %size(recording,2)

%does C_dec need to be HP-filtered, and ca-stats run again?
F_dff = recording(iii).F_dff;
sdec = recording(iii).S_dec;
cdec=recording(iii).C_dec;

rois = size(cdec,1);
rannu = randi(rois,6);

close all


if size(F_dff,2)<3500
    xc = 700
else
    xc=3500
end
figure(907)
subplot(3,2,1)
plot(F_dff(rannu(1,1),1:xc))
subplot(3,2,2)
plot(F_dff(rannu(1,2),1:xc))
subplot(3,2,3)
plot(F_dff(rannu(2,1),1:xc))
subplot(3,2,4)
plot(F_dff(rannu(2,4),1:xc))
subplot(3,2,5)
plot(F_dff(rannu(3,2),1:xc))
subplot(3,2,6)
plot(F_dff(rannu(4,6),1:xc))

figure(908)
subplot(3,2,1)
plot(cdec(rannu(1,1),1:xc))
subplot(3,2,2)
plot(cdec(rannu(1,2),1:xc))
subplot(3,2,3)
plot(cdec(rannu(2,1),1:xc))
subplot(3,2,4)
plot(cdec(rannu(2,4),1:xc))
subplot(3,2,5)
plot(cdec(rannu(3,2),1:xc))
subplot(3,2,6)
plot(cdec(rannu(4,6),1:xc))

figure(9081)
subplot(3,2,1)
plot(sdec(rannu(1,1),1:xc))
subplot(3,2,2)
plot(sdec(rannu(1,2),1:xc))
subplot(3,2,3)
plot(sdec(rannu(2,1),1:xc))
subplot(3,2,4)
plot(sdec(rannu(2,4),1:xc))
subplot(3,2,5)
plot(sdec(rannu(3,2),1:xc))
subplot(3,2,6)
plot(sdec(rannu(4,6),1:xc))


prompt = {'redo C_dec with F_dff (2), old C_dec (1) or not (0) ?'};
dlg_title = '1 if C_dec loks bad, 0 if good';
num_lines = 1;
def = {'1'};
answer = inputdlg(prompt,dlg_title,num_lines,def);
answer = str2mat(answer);
answer = str2num(answer);

if answer
    xml_file=0;
    if answer==1
        RK.cat_signal = real(cdec)'+0.5;
    else
        %OR
        RK.cat_signal = real(F_dff)'+0.5;
    end
    RK.ROI_info = 0;
    RK(:).centerPos = recording(iii).ROI_list(:).centerPos;
    RK(:).pixel_list = recording(iii).ROI_list(:).pixel_list;
    baseline_tconst_ms = 5000;
    [DF_fr_cdec,results] = calciumsignalcalculator_matlab(recording(iii).initial,Folder,xml_file,RK,...
        baseline_tconst_ms,1,recording(iii).initial2,onep,1,0);
    
    %
    %close all
    if answer==2
        butterfilt = 0.32;
        maxcount = 10000; %maximum yaksi-friedrich iteration #
        tbin = recording(iii).initial2.msperline/1000;
        tau = 1.5;
        if recording(1).initial.spiral_scan(1,iii)
            thrup = 5;
        else
            thrup = 7;  %estimated noise level in %DF/F, 5 for fast spiral, 7 for resonant w/o fr avg
        end
        apm = zeros(1,size(results.cat_signal,2));
        [sdec,DF_fr_cdec,DF_fr_cdec,deconv_adaptive] = CaDeconvStandAlone(apm,...
            initial,RK,tau,thrup,0,2,0,maxcount,tbin,butterfilt,baseline_tconst_ms,recording(iii).initial2);
    end
    
    %%%%%%% denoise DF/F traces
    DF_fr_cdec = real(DF_fr_cdec);
    if size(sdec,1)==size(DF_fr_cdec,1)
    else
        sdec=sdec';
    end
    clear deltaf_no_noise
    [deconv_no_noise,activity_per_min_deconv,deltaf_no_noise,activity_per_min_deltaf,noisedata] = ...
        denoise(recording(iii).initial,real(sdec),DF_fr_cdec,std_level,recording(iii).initial2,0);
    
    
    %     rois = size(cdec_new,2);
    %     rannu = randi(rois,6);
    %
    if answer==1
        cdec_new=deltaf_no_noise;
        figure(919)
        subplot(3,2,1)
        plot(cdec_new(1:xc,rannu(1,1)))
        subplot(3,2,2)
        plot(cdec_new(1:xc,rannu(1,2)))
        subplot(3,2,3)
        plot(cdec_new(1:xc,rannu(2,1)))
        subplot(3,2,4)
        plot(cdec_new(1:xc,rannu(2,4)))
        subplot(3,2,5)
        plot(cdec_new(1:xc,rannu(3,2)))
        subplot(3,2,6)
        plot(cdec_new(1:xc,rannu(4,6)))
        
    else
        cdec_new_fr_F_dff = deltaf_no_noise;
        figure(929)
        subplot(3,2,1)
        plot(cdec_new_fr_F_dff(1:xc,rannu(1,1)))
        subplot(3,2,2)
        plot(cdec_new_fr_F_dff(1:xc,rannu(1,2)))
        subplot(3,2,3)
        plot(cdec_new_fr_F_dff(1:xc,rannu(2,1)))
        subplot(3,2,4)
        plot(cdec_new_fr_F_dff(1:xc,rannu(2,4)))
        subplot(3,2,5)
        plot(cdec_new_fr_F_dff(1:xc,rannu(3,2)))
        subplot(3,2,6)
        plot(cdec_new_fr_F_dff(1:xc,rannu(4,6)))
    end
    
end


prompt = {'use C_dec with F_dff (2), old C_dec (1) or not (0) ?'};
dlg_title = '1 if C_dec loks bad, 0 if good';
num_lines = 1;
def = {'1'};
answer = inputdlg(prompt,dlg_title,num_lines,def);
answer = str2mat(answer);
answer = str2num(answer);


pause on

if answer==1
    
    recording(iii).C_dec_old = recording(iii).C_dec;
    recording(iii).C_dec = cdec_new';
else
    if answer==2
        recording(iii).C_dec_old = recording(iii).C_dec;
        recording(iii).C_dec = cdec_new_fr_F_dff';
        
    end
end

close all

%end

