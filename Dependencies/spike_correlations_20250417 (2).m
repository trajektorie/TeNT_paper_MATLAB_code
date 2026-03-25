
function [spike_corrs] = spike_correlations_20250417(iii,initial,initial2,recording,Folder)


%iii=5

rawData222 =recording(iii).EEG_results_nonoise.voltage_trace;  % recording(iii).initial.rawData2(:,2);
initial = recording(iii).initial2;


figure(235)
plot(rawData222)

pause


clear answer smoothrawData222 flatrawData222 results
prompt = {'mute rest of flat Vm trace (cutoff)?'};
dlg_title = 'Vm trace cutoff';
num_lines = 1;
def = {'15000000,0'};
answer = inputdlg(prompt,dlg_title,num_lines,def);
cutofff = str2num(answer{1})
cutoff = cutofff(1,1);
if cutoff>0
    last_Vm_sampl = cutoff
    rawData222(last_Vm_sampl:end,1) = 0;
else
    last_Vm_sampl = length(rawData222)
    
    
end

smoothrawData222 (:,1) = smooth (rawData222 (:,1), length(rawData222(:,1))/(30/initial.trig_factor));
flatrawData222 (:,1) = rawData222 (:,1) - smoothrawData222 (:,1) ;
results.flat_voltage_trace(:,1) = flatrawData222(:,1);
results.voltage_trace = rawData222;
clear smooth_voltage_trace smooth_PD_trace


clear smooth_voltage_trace smooth_PD_trace
frame_ms = 1000/initial.triggersync_hz;
last_frame = initial.numberofframes;
initial.samplingratehz = (1000/initial.msperline);
fc=round(0.6/initial.trig_factor);
initial.sampl_fr = initial.triggersync_hz;
close all
%find spike times
if initial.whole_or_attached
    spike_times = 0;
    spikes = zeros(length(results.flat_voltage_trace),1) ;
    spike_times_1 = 0;
    x=1;
    y=1;
    i=1;
    while i<length(results.flat_voltage_trace)-30
        if i>round(5/initial.trig_factor)
            if (results.flat_voltage_trace(i+fc,1)>results.flat_voltage_trace(i,1)+0.04) && (mean(results.flat_voltage_trace(round(i-1.5/initial.trig_factor):round(i-0.5/initial.trig_factor)),1)...
                    < mean(results.flat_voltage_trace(round(i+0.5/initial.trig_factor):round(i+0.7/initial.trig_factor)),1)-0.05) && ((results.flat_voltage_trace(i+fc,1) > ...
                    mean(results.flat_voltage_trace(round(i+3/initial.trig_factor):round(i+4/initial.trig_factor)),1)+0.05))
                
                spikes(i) = 10;
                spike_times_1(y) = i;
                y=y+1;
                i=i+round(0.002*initial.sampl_fr);
            end
        end
        i=i+1;
    end
    results.spike_times = spike_times_1;
    results.spikes = spikes;
else
    clear  spike_times spikes spike_times_1
    results.spikes = zeros(length(results.flat_voltage_trace),1) ;
    spikes = 0;
    spike_times_1 = 0;
    x=1;
    y=1;
    i=1;
    while i<length(results.flat_voltage_trace)-30
        if i>round(5/initial.trig_factor)
            if (results.flat_voltage_trace(i+2,1)>results.flat_voltage_trace(i,1)+0.02) && (mean(results.flat_voltage_trace(round(i-1.5/initial.trig_factor):round(i-0.5/initial.trig_factor)),1)...
                    < mean(results.flat_voltage_trace(round(i+0.15/initial.trig_factor):round(i+0.25/initial.trig_factor)),1)-0.04)
                spikes(i) = 10;
                spike_times_1(y) = i;
                y=y+1;
                i=i+round(0.002*initial.sampl_fr);
            end
        end
        i=i+1;
    end
    results.spike_times = spike_times_1;
    results.spikes = spikes;
end


spike_corrs.results = results;



pre_sp_delay = 0;
results.spike_time_matrix = [];
results.spike_times_bak = results.spike_times;
results.spike_times(:,results.spike_times<recording(iii).initial2.mirror_start_time(1,1)+ceil(pre_sp_delay/initial.trig_factor)) = [];
results.spike_time_matrix = results.spike_times';
clear ISI
ISI=diff(results.spike_time_matrix(:,1));
clear ISI_nonzero
for i=1:max(size(ISI(1,:)))
    if sum(ISI(:,i))==0
        ISI_nonzero(i) = 0;
    else
        ISI_nonzero(i) = find(ISI(:,i),1, 'last');%-1;
    end
end


%ISI_nonzero = ISI;

% for i=1:max(size(ISI(1,:)))
%     ISI(ISI_nonzero(i)+1,i)=0;
% end

ISI_ms = zeros(size(ISI,1),1);

itf = initial.trig_factor;

for i = 1:size(ISI,1)
    ISI_ms(i,1) = ISI(i,1)*itf;
    %ISI_ms(i,1) = i;
end
results.ISI_ms = ISI_ms;

for i = 1:length(results.spike_times)-1
    results.firing_rate_Hz(results.spike_times(1,i):results.spike_times(1,i+1),1) = 1000/ISI_ms(i,1);
end


x = 0:1:10000;
figure(10909)
hist(ISI_ms,x)
saveas (10909,[Folder 'histogram_ISI'  '.png' ],'png')
results.ISI = ISI;
results.ISI_nonzero = ISI_nonzero;

frnew = 100
frold = initial.triggersync_hz

results.firing_rate_Hz_100Hz = resample(results.firing_rate_Hz,frnew,frold);


cutoff = min((last_Vm_sampl/frold)*frnew,length(results.firing_rate_Hz_100Hz))

deltaf_interp = recording(iii).EEG_results_nonoise.deltaf_interp_values;
cutoff = min(cutoff,length(deltaf_interp));
df_cut = deltaf_interp(1:cutoff,:);
fr_cut =  results.firing_rate_Hz_100Hz(1:cutoff,:);
clear curf
for u = 1:size(deltaf_interp,2)
    urf = corrcoef(fr_cut,df_cut(:,u));
    curf(1,u) = urf(1,2)
end

mcn=find(curf==max(curf))

figure(890)
subplot(2,1,1)
plot(df_cut(:,mcn))
subplot(2,1,2)
plot(fr_cut)

results.maxcorr_DF_ROI_to_Vm = mcn;




voltage_trace_no_APs = results.voltage_trace;
for i = 1: size(results.spike_times,2)
    z=0;
    y=0;
    a = results.spike_times(i);
    b = round(5/initial.trig_factor);
    c = round(0.5/initial.trig_factor);
    z = a+b;
    y = a-c;
    curr_vec = zeros(1,z-y+1)';
    x= mean(results.voltage_trace(a-0.7/initial.trig_factor:a-0.2/initial.trig_factor));
    for j = 1:size(curr_vec,1)
        curr_vec(j,1) = x;
    end
    voltage_trace_no_APs(a-round(0.5/initial.trig_factor):a+round(5/initial.trig_factor)) = curr_vec;
end
results.voltage_trace_no_APs = voltage_trace_no_APs;


results.voltage_trace_no_APs_100Hz = resample(results.voltage_trace_no_APs,frnew,frold);





spike_corrs.results = results;


end






