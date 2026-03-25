




function [ms_corr] = ms_correlations(microseiz_summary,iii,spike_corrs,initial,initial2,ms_to_use)

%first verify ms start and end points


vnap = spike_corrs.results.voltage_trace_no_APs;

frnew = 100
frold = initial2.triggersync_hz

vnap_100Hz = resample(vnap,frnew,frold);

ms_corr.vnap_100Hz = vnap_100Hz

fr100hz =      spike_corrs.results.firing_rate_Hz_100Hz;


for k = 1:size(microseiz_summary(iii).ca_stats_deconv.microseiz,2)
    if k==ms_to_use(iii,1)
        starth = microseiz_summary(iii).ca_stats_deconv.microseiz(k).start;
        enth = microseiz_summary(iii).ca_stats_deconv.microseiz(k).end;
        
        %plot starts
        figure (4+k+11*iii)
        subplot(2,1,1)
        plot(microseiz_summary(iii).curr_synchr_HP_LP(starth-min((starth-1),500):starth+500,1))
        hold on
        plot(microseiz_summary(iii).curr_synchr(starth-min((starth-1),500):starth+500,1))
        maxy=max(microseiz_summary(iii).curr_synchr(starth-min((starth-1),500):starth+500,1))
        miny=min(microseiz_summary(iii).curr_synchr(starth-min((starth-1),500):starth+500,1))
        hold on
        plot([min((starth-1),500) min((starth-1),500)],[miny maxy])
        hold on
        plot(vnap_100Hz(starth-min((starth-1),500):starth+500,1))
        
        subplot(2,1,2)
        
        if length(fr100hz)>starth+500
            plot(fr100hz(starth-min((starth-1),500):starth+500,1))
        end
        
        saveas(4+k+11*iii,['microseiz_start_overlay_recording' num2str(iii) 'microseiz' num2str(k) '.png'],'png')
        
        
        
        
        
        
        %plot ends
        figure (40000+k+1000*iii)
        subplot(2,1,1)
        plot(microseiz_summary(iii).curr_synchr_HP_LP(enth-500:enth+500,1))
        hold on
        plot(microseiz_summary(iii).curr_synchr(enth-500:enth+500,1))
        maxy=max(microseiz_summary(iii).curr_synchr(enth-500:enth+500,1))
        miny=min(microseiz_summary(iii).curr_synchr(enth-500:enth+500,1))
        hold on
        plot([500 500],[miny maxy])
        hold on
        plot(vnap_100Hz(enth-500:enth+500,1))
        
        subplot(2,1,2)
        
        if length(fr100hz)>enth+500
            plot(fr100hz(enth-500:enth+500,1))
        end
        saveas(40000+k+1000*iii,['microseiz_end_overlay_recording' num2str(iii) 'microseiz' num2str(k) '.png'],'png')
    end
end



   
   
   
   
   

