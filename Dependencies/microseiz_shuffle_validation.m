

%circularly shuffle curr_syncrh many times, for each shuffle, calculate how
%many microseizures overlap with the "real" ms times.

load('workspace_all_recordings.mat','add_params')

half_sec = 3

iterations = 10000;

rec = 7;

vec = microseiz_summary_no_run_no_whisk(rec).curr_synchr_HP_LP;

vecc = microseiz_summary_no_run_no_whisk(rec).curr_synchr;

l = length(vec);

ll = randi(l,1,iterations);

mss = microseiz_summary_no_run_no_whisk(rec).microseiz;
a=1
for u = 1:size(mss,2)
    s = mss(u).start;
    e = mss(u).end;
    msvec(a:a+e-s,1) = s:1:e;
    a=a+e-s+1;
end
overlap_ms_nums=zeros(1,iterations)
for g = 1:iterations
    iter=g
    lll = ll(1,g);
    gvec(1:lll,1) = vec(l-lll+1:l,1);
    gvec(lll+1:l,1) = vec(1:l-lll,1);
    
    med_cs = median(gvec);
    std_cs = std(gvec,0);
    med_cs=0; %added 20230524 JM
    microszs = gvec - med_cs - 6*std_cs; %changed to 6 JM 20220401
    microszs(microszs<0) = 0;
    microszs(1:100,1) = 0;
    
    
    %alternate method
    gvecc(1:lll,1) = vecc(l-lll+1:l,1);
    gvecc(lll+1:l,1) = vecc(1:l-lll,1);
    
    curr_synchr_BP = bandpass(gvecc,[0.05 0.36],100);
    
    %detect >0.2 rise in 1 sec and then end
    %when goes below 0.
    yi = 100;
    ac=1;
    bc=1;
    in_ms=0;
    microszs_binary = zeros(size(curr_synchr_BP));
    while yi<length(curr_synchr_BP)-101
        if in_ms==0
            if(curr_synchr_BP(yi+100,1)-curr_synchr_BP(yi,1))>0.2
                in_ms = 1;
                microszs_binary(yi:yi+80,1)=1;
                yi=yi+80;
            else
                yi=yi+1;
            end
        end
        
        if in_ms==1
            if curr_synchr_BP(yi,1)<0 && (mean(curr_synchr_BP(yi-15:yi-1,1))-mean(curr_synchr_BP(yi+5:yi+15,1)))>0
                in_ms=0;
                yi=yi+1;
            else
                microszs_binary(yi,1)=1;
                yi=yi+1;
            end
        end
    end
    
    [ms_inds mszs] = find(microszs_binary>0);
    
    micro_dt = diff(microszs_binary);
    
    %              figure(789)
    %         subplot(2,1,1)
    %         plot(micro_dt)
    %         subplot(2,1,2)
    %         plot(curr_synchr_HP)
    
    [ep,op] = find(micro_dt == 1);
    [pip,pup] = find(micro_dt == -1);
    jut=1;
    on=0;
    for ju = 1:length(pip)
        clear cv
        if ep(ju,1)>half_sec*100
            if ep(ju,1) > add_params.first_frame(1,rec) && (ep(ju,1) < add_params.last_frame(1,rec) ||...
                    add_params.last_frame(1,rec) == 0)
                
                cv = ep(ju,1):1:pip(ju,1);
                
                
                if intersect(msvec,cv)
                    on=on+1;
                end
            end
        end
    end
    overlap_ms_nums(1,g) = on;
   

end
 ms_shuf_analysis(rec).overlap_ms_nums = overlap_ms_nums;

save overlap_ms_nums.mat overlap_ms_nums -v7.3

save ms_shuf_analysis.mat ms_shuf_analysis -v7.3




msa = ms_shuf_analysis(16).overlap_ms_nums;

h = histogram(msa,'Normalization','probability')




ernoiv = microseiz_summary_no_run_no_whisk(16).ernoiv_final;

k = length(ernoiv);
j = size(ernoiv,2);

for h = 1:j
    kk(:,h) = randi(k,1,iterations);
end
onep=0
for g = 249:iterations
    iter=g
    clear gernoiv bursts_binary
    hus=1
    for w = 1:j
        kkk = kk(g,w);
        gernoiv(1:kkk,w) = ernoiv(k-kkk+1:k,w);
        gernoiv(kkk+1:k,w) = ernoiv(1:k-kkk,w);
        
    end
    
    
     for ii = 1:j
        trace = squeeze(gernoiv(:,ii));
        roiz=ii
        if onep
            % parfor j = 1:frames-10
            for jj = 1:k-10
                if sum(trace(jj,1))>0
                    bursts_binary(jj,ii) = 1;
                end
            end
            hus=hus+1;
        else
            if ii<j-9
                parfor jj = 1:k-10
                    if sum(trace(jj,1))>0
                        bursts_binary(jj,ii) = 1;
                    end
                end
            else
                for jj = 1:k-10
                    %jip = zeros(frames,1);
                    if sum(trace(jj,1))>0
                        bursts_binary_neurop(jj,10-j+ii) = 1;
                        %jip(j,1) = 1; %10-rois+i) = 1;
                    end
                end
                % bursts_binary_neurop(:,hus) = jip;
                %aaaah=aaaah+1;
                hus=hus+1;
            end
        end
    end
    
    
    clear  burst_synchrony
    for ii = 1:size(bursts_binary,1)
        burst_synchrony(ii) = sum(bursts_binary(ii,:));
    end
    burst_synchrony = burst_synchrony'/size(bursts_binary,2);%max(burst_synchrony);
    synchr = burst_synchrony;
    
    synchr_cells = synchr;
    
    curr_synchr = synchr_cells;
    initial.indicator = 'GCaMP6s'
    initial.msperline = 10
    NP_results.cat_signal = curr_synchr;
    close all
    butterfilt = 0.2;
    maxcount = 5000; %maximum yaksi-friedrich iteration #
    tbin = 0.01;initial.msperline/1000;
    tau = 4;
    thrup = 7;  %estimated noise level in %DF/F, 5 for fast spiral, 7 for resonant w/o fr avg
    apm = zeros(1,size(NP_results.cat_signal,2));
    [NP_DeconvMat5000,NP_FiltMat5000,NP_FiltMat2_5000,NP_deconv_adaptive] = CaDeconvStandAlone(apm,...
        initial,NP_results,tau,thrup,1,2,0,maxcount,tbin,butterfilt,40000,initial);
    
    
    curr_synchr = NP_FiltMat2_5000;
    
    curr_synchr_HP = lowpass(curr_synchr,0.005,100); %was 2 11/04/2022
    
    curr_synchr_HP_LP = highpass(curr_synchr_HP,0.1,100); %was 0.1 11/04/2022 %was 0.5 20230523
    
    
    med_cs = median(curr_synchr_HP_LP)
    std_cs = std(curr_synchr_HP_LP,0)
    med_cs=0 %added 20230524 JM
    microszs = curr_synchr_HP_LP - med_cs - ms_thr*std_cs; %changed to 6 JM 20220401
    microszs(microszs<0) = 0;
    microszs(1:100,1) = 0;
    microszs_binary = microszs;
    microszs_binary(microszs_binary>0) = 1;
    
    [ms_inds mszs] = find(microszs_binary>0);
    
    
    micro_dt = diff(microszs_binary);
    
    [ep,op] = find(micro_dt == 1);
    [pip,pup] = find(micro_dt == -1);
    jut=1;
    shuffled_num_ms(1,g) = length(pip)
    
end




y1 = rms(All_EEGs(1).eegmineeg2,"all") 


y5 = rms(All_EEGs(5).eegmineeg2,"all") 

y16 = rms(All_EEGs(16).eegmineeg2,"all")

wave1 = All_EEGs(1).eegmineeg2;

[f fi] = find(wave>0.1353)



wave = All_EEGs(5).eegmineeg2;

[f fi] = find(wave>0.14916)


wave16 = All_EEGs(16).eegmineeg2;

[f fi] = find(wave16>0.2461)



segs = All_EEGs(1).segments_3
segl__over1 = 0
for o = 1:size(segs,2)
    l = segs(o).endseg - segs(o).begseg
    segls1(1,o) = l/1000
    if segls1(1,o)>1
        segl__over1 = segl__over1+1;
    end
end  
    



segs = All_EEGs(5).segments_3
segl5__over1 = 0
for o = 1:size(segs,2)
    l = segs(o).endseg - segs(o).begseg
    segls5(1,o) = l/1000
    if segls5(1,o)>1
        segl5__over1 = segl5__over1+1;
    end
end  
    
 segs = All_EEGs(16).segments_3
segl16__over1 = 0
for o = 1:size(segs,2)
    l = segs(o).endseg - segs(o).begseg
    segls16(1,o) = l/1000
    if segls16(1,o)>1
    segl16__over1 = segl16__over1+1
    end
end  
  









