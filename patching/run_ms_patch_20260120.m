
close all

ms = microseiz_summary_incl_evrthg_curr_synchr;
 
 
for o = 1:10
    
    figure(o)
   
    
    plot(ms(o).curr_synchr_actualsynchrony)
    hold on
    plot(ms(o).curr_synchr_HP_LP)
    hold on
    m = ms(o).microseiz
    for k = 1:size(m,2)
        if isempty(m(k).start)
        else
        line([m(k).start m(k).start],[0 1],'Color',[0 0 0])
        hold on
        line([m(k).end m(k).end],[0 1],'Color',[1 0 0])
        end
    end
    
    
    
end



%microseizures to use

ms_to_use(1,1) = 0
ms_to_use(2,1) = 0
ms_to_use(3,1) = 1
ms_to_use(4,1) = 2
ms_to_use(5,1) = 2
ms_to_use(6,1) = 2
ms_to_use(7,1) = 0
ms_to_use(8,1) = 0
ms_to_use(9,1) = 1
ms_to_use(10,1) = 1



close all

for iii = 1:10
    
[ms_corr] = ms_correlations(ms,iii,results(iii).spike_corrs,initial,recording(iii).initial2,ms_to_use)
ms_patch(iii).ms_corr = ms_corr;
end

close all

%ms = microseiz_summary_incl_evrthg;
clear msc_2 msc_2_1percell
ms_correlations_2

ms_correlations_3





