





% ROI_clust_mat_sorted_pre_clusterone = sortrows(ROI_clust_mat_clusterone,2);
% recordingc.clust_results.ROI_clust_mat_sorted_pre_clusterone =  ROI_clust_mat_sorted_pre_clusterone;



cd(Folder_master)
folders = dir(Folder_master);
ict_or_int_or_all = 'all';

for ii = 1:size(subfolders,2)
    clear ROI_clust_mat_sorted_pre_clusterone ROI_clust_mat_sorted_post_clusterone


    close all
    Folder = subfolders(ii).name;
    cd(Folder_master)
    cd(Folder)
    if isstruct(recording(ii).cluster_results_all)
        ROI_clust_mat_clusterone = recording(ii).cluster_results_all.clust_results.ROI_clust_mat_clusterone;
        beg_sec_prez(1,ii) = recording(ii).cluster_results_all.corr_results.beg_sec_2;
        end_sec_prez(1,ii) = recording(ii).cluster_results_all.corr_results.beg_sec_2 +60; %[60,60 ,60 ,60];
        beg_sec_pre = beg_sec_prez(1,ii);
        end_sec_pre = end_sec_prez(1,ii);
        beg_sec_postz(1,ii) = recording(ii).cluster_results_all.corr_results.beg_sec_1; %[1302 ,1140 ,400 ,600];
        end_sec_postz(1,ii) = recording(ii).cluster_results_all.corr_results.beg_sec_1 + 60;
        beg_sec_post = beg_sec_postz(1,ii);
        end_sec_post = end_sec_postz(1,ii);
        begfr_pre = ceil(beg_sec_pre*recording(ii).initial2.samplingratehz)+1;
        endfr_pre = round(end_sec_pre*recording(ii).initial2.samplingratehz);
        begfr_post = round(beg_sec_post*recording(ii).initial2.samplingratehz);
        sdec_bin = recording(ii).cluster_results_all.clust_results.sdec_bin;

        endfr_post = min(size(sdec_bin,2),round(end_sec_post*recording(ii).initial2.samplingratehz));
        %ROI_clust_mat_sorted_pre_clusterone = recording(ii).cluster_results_ict.clust_results.ROI_clust_mat_sorted_pre_clusterone;
        interp = ms(ii).ernoiv_final;
        endframe=size(sdec_bin,1)
        %moduleid_post = recording(ii).cluster_results_ict.clust_results.moduleid_post_clusterone ;
        moduleid_pre = recording(ii).cluster_results_all.clust_results.moduleid_pre_clusterone ;
        cs_SBE = recording(ii).cluster_results_all.clust_results.cs_SBE ;
        %ROI_clust_mat_clusterone(:,7) = round(cs_SBE*moduleid_post(:,1));
        ROI_clust_mat_sorted_pre_clusterone = sortrows(ROI_clust_mat_clusterone,2);
        recording(ii).cluster_results_all.clust_results.ROI_clust_mat_sorted_pre_clusterone_bak = recording(ii).cluster_results_all.clust_results.ROI_clust_mat_sorted_pre_clusterone;
        recording(ii).cluster_results_all.clust_results.ROI_clust_mat_sorted_pre_clusterone =  ROI_clust_mat_sorted_pre_clusterone;
        %     ROI_clust_mat_sorted_post_clusterone = sortrows(ROI_clust_mat_clusterone,3);
        %     recording(ii).cluster_results_ict.clust_results.ROI_clust_mat_sorted_post_clusterone_bak = recording(ii).cluster_results_ict.clust_results.ROI_clust_mat_sorted_post_clusterone;
        %     recording(ii).cluster_results_ict.clust_results.ROI_clust_mat_sorted_post_clusterone = ROI_clust_mat_sorted_post_clusterone;
        %


        figure(5892)
        set(gcf,'color','w');
        for iii = 1:endframe
            roinum = ROI_clust_mat_sorted_pre_clusterone(iii,1);
            if ROI_clust_mat_sorted_pre_clusterone(iii,4) == 0
                co = [0,0,0];
            else
                co = colorpal_int(ROI_clust_mat_sorted_pre_clusterone(iii,4),:);
                if sum(co) == 0
                    co = [0.3, 0.7, 0.2];
                end
            end
            klo = sdec_bin(roinum,begfr_pre:endfr_pre)';

            gsu = subaxis (endframe,1,iii,'SpacingVert',0);

            plot(klo,'Color',co);
            %     gsu.XTick = [];
            %     gsu.YTick = [];
            ylim([0.3 1])
            set(gca,'xtick',[],'ytick',round(100*max(klo))/100)
            set(gca,'Yticklabel', num2str(round(100*max(klo))/100))

            %subaxis
            %set(gca,'visible', off)
            %ylabel(num2str(neuron_numbers(i,1)), 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
            box off
            axis off
        end
        saveas(5892,[Folder 'redone_ROI_clust_mat_sorted_pre_clusterone' ict_or_int_or_all '.png' ],'png');


        %ROI_clust_mat_sorted_post_clusterone = recording(ii).cluster_results_ict.clust_results.ROI_clust_mat_sorted_post_clusterone;
        %
        %     if endfr_post==0
        %     else
        %         figure(58912)
        %         set(gcf,'color','w');
        %         for iii = 1:endframe
        %             roinum = ROI_clust_mat_sorted_post_clusterone(iii,1);
        %             if ROI_clust_mat_sorted_post_clusterone(iii,7) == 0
        %                 co = [0,0,0];
        %             else
        %                 co = colorpal_int(ROI_clust_mat_sorted_post_clusterone(iii,7),:);
        %             end
        %             klo = sdec_bin(roinum,begfr_post:endfr_post)';
        %
        %             gsu = subaxis (endframe,1,iii,'SpacingVert',0);
        %
        %             plot(klo,'Color',co);
        %             %     gsu.XTick = [];
        %             %     gsu.YTick = [];
        %             ylim([0.3 1])
        %             set(gca,'xtick',[],'ytick',round(100*max(klo))/100)
        %             set(gca,'Yticklabel', num2str(round(100*max(klo))/100))
        %
        %             %subaxis
        %             %set(gca,'visible', off)
        %             %ylabel(num2str(neuron_numbers(i,1)), 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
        %             box off
        %             axis off
        %         end
        %         saveas(58912,[Folder 'redone_ROI_clust_mat_sorted_post_clusterone' ict_or_int_or_all '.png' ],'png');
        %     end
        %%%%%%%%%%%%%%%%%%%%%%%%%%%

        %%%% plot clustered network as overlay on avg_ch1

        if isfield(recording(ii),'movie_avg')
            if ~isempty(recording(ii).movie_avg)
                movie_avg = recording(ii).movie_avg;
            else
                if isfield(recording(ii),'initial1')
                    if isfield(recording(ii).initial1,'g')
                        if recording(ii).initial1.g==0
                            movie_avg = imread('avg_ch2.tif');
                        else
                            movie_avg = squeeze(mean(recording(ii).initial1.g,3));
                        end
                    else
                        movie_avg = imread('avg_ch2.tif');
                    end
                else
                    movie_avg = imread('avg_ch2.tif');
                end

            end
        else
            if isfield(recording(ii),'initial1')
                if isfield(recording(ii).initial1,'g')
                    if recording(ii).initial1.g==0
                        movie_avg = imread('avg_ch2.tif');
                    else
                        movie_avg = squeeze(mean(recording(ii).initial1.g,3));
                    end
                else
                    movie_avg = imread('avg_ch2.tif');
                end
            else
                movie_avg = imread('avg_ch2.tif');
            end
        end

        h = size(movie_avg,1);
        w = size(movie_avg,2);
        clear oyt_vec p1 p2 c
        oyt_vec = reshape(movie_avg,h*w,1);
        p1 = prctile(oyt_vec,0.5)
        p2 = prctile(oyt_vec,99);

        if onep
            RI = recording(ii).onep_results_2.RL;
        else
            RI = recording(ii).ROI_list;
        end

        if isfield(recording(ii),'Cn')
            Cn = recording(ii).Cn;
        else
            Cn = recording(ii).initial.height;
        end
        numrois = size(ROI_clust_mat_clusterone,1)


        if onep_binned_twice
            movie_avg = movie_avg(round(recording(ii).crop(1,2)):round(recording(ii).crop(1,2))+round(recording(ii).crop(1,4)),...
                round(recording(ii).crop(1,1)):round(recording(ii).crop(1,1))+round(recording(ii).crop(1,3)));
            %add here: downsample movie_avg_for plotting!
            movie_avg_resized = imresize(movie_avg, 0.5, 'nearest');


            height = size(movie_avg_resized,1);
            width = size(movie_avg_resized,2);
            h = height;
            w = width;
        else
            movie_avg_resized=movie_avg;
            height = size(movie_avg,1);
            width = size(movie_avg,2);
        end

        %         %crop this image
        %
        %           movie_avg_resized = movie_avg_resized(round(recording(iii).crop(1,2)):round(recording(iii).crop(1,2))+round(recording(iii).crop(1,4)),...
        %             round(recording(iii).crop(1,1)):round(recording(iii).crop(1,1))+round(recording(iii).crop(1,3)));
        %

        figure(909)
        ima = imagesc(movie_avg_resized,[p1 p2])
        colormap(gray)
        hold on
        clear c
        transpline = 0.4;
        if onep
            transpline = 0.03;
            for k = 1:size(ROI_clust_mat_clusterone,1)

                %convert k into the accepted ROI number first:

                ksz =  size(recording(ii).onep_results_2.accep_ROI_LH,2)+1;
                if k<ksz
                    kk = recording(ii).onep_results_2.accep_ROI_LH(1,k);

                else

                    kk = recording(ii).onep_results_2.accep_ROI_RH(1,1+k-ksz);

                end


                %c1 = recording(ii).onep_results_2.RL.ROI_info(kk,1);
                c3 = recording(ii).onep_results_2.RL.ROI_info(kk,3);
                c4 = recording(ii).onep_results_2.RL.ROI_info(kk,4);

                midx = floor(c3); %floor((c1+c3)/2);
                midy = floor(c4);
                RI(k).centerPos(1,1) = midx;
                RI(k).centerPos(1,2) = midy;
                midpix = round((midy-1)*height+midx);
                curr_pix = [midpix-1:1:midpix+1];
                RI(k).pixel_list = curr_pix;
            end
        end



        for k = 1:size(ROI_clust_mat_clusterone,1)
            dx = numrois/ROI_clust_mat_clusterone(k,5)
            if ROI_clust_mat_clusterone(k,2) == 0
                c(k,:) = [17 17 17]/255
            else
                c(k,:) = colorpal_int(ROI_clust_mat_clusterone(k,2),:)
            end
            clear curr_pix curr_pix_bin si curr_color ho

            %             if onep
            %                 c1 = recording(ii).onep_results_2.RL.ROI_info(k,1);
            %                 c3 = recording(ii).onep_results_2.RL.ROI_info(k,3);
            %                 c4 = recording(ii).onep_results_2.RL.ROI_info(k,4);
            %
            %                 midx = floor((c1+c3)/2);
            %                 midy = c4;
            %                 %RI(k).centerPos(1,1) = midx;
            %                 %RI(k).centerPos(1,2) = midy;
            %                 midpix = round(midy*height+midx);
            %                 curr_pix = [midpix-1:1:midpix+1];
            %                 %RI(k).pixel_list = curr_pix;
            %             else
            curr_pix = RI(k).pixel_list;
            % end

            if isfield(recording(ii).initial,'height')
                rh = recording(ii).initial.height;
                if onep_binned_twice
                    rh = h;
                end
            else
                rh = recording(ii).initial2.linesperframe;
            end

            if rh==size(Cn,1)
                curr_pix_bin = zeros(h,w);
            else
                curr_pix_bin = zeros(h,w);
            end

            for j = 1:size(RI(k).pixel_list,1)
                prx = RI(k).pixel_list(j,1);
                if prx>0
                    curr_pix_bin(prx) = 1;
                end
            end
            si = size(curr_pix_bin);
            curr_color = cat(3,ones(si)*c(k,1),ones(si)*c(k,2),ones(si)*c(k,3));
            ho = imshow(curr_color);
            set(ho, 'AlphaData', curr_pix_bin/1.7)%/dx)
            hold on

            edgmult = 15;
            if onep
                edgmult = 2;
            end
            matrix_pre_nonz = recording(ii).cluster_results_all.clust_results.matrix_pre;
            %now add lines between significantly connected ROIs
            if k<size(matrix_pre_nonz,2)

                %new approach: search for other ROIS with the same
                %moduleID, then add them to  a vector containing all
                %moduleID numbers and for the next one ake sure it's not
                %already in that vector...


                for l = k+1:size(matrix_pre_nonz,2)
                    if matrix_pre_nonz(k,l)>0  && ROI_clust_mat_clusterone(k,2) == ROI_clust_mat_clusterone(l,2)...
                            && ROI_clust_mat_clusterone(k,2) > 0 && ROI_clust_mat_clusterone(l,2) > 0
                        %added the last 2 terms of above line 10/10/2020
                        if matrix_pre_nonz(k,l)>0 && (l-1)<length(RI)

                            edgewidthy = ceil(matrix_pre_nonz(k,l)*edgmult);
                            if onep
                                x1 = RI(k).centerPos(1,2);
                                y1 = RI(k).centerPos(1,1);
                                x2 = RI(l).centerPos(1,2);
                                y2 = RI(l).centerPos(1,1);

                            else
                                x1 = RI(k).centerPos(1,2);
                                y1 = RI(k).centerPos(1,1);
                                x2 = RI(l).centerPos(1,2);
                                y2 = RI(l).centerPos(1,1);
                            end
                            recording(ii).cluster_results_all.edgewidth_redone(k,l) = edgewidthy;
                            recording(ii).cluster_results_all.edgecolor_redone(k).c = c;
                            L =  line([x1 x2],[y1 y2],'Color',c(k,:),'LineWidth',edgewidthy);
                            L.Color(4) = transpline;
                        end
                    end
                end


                %
                %                 for l = k+1:size(matrix_pre_nonz,2)
                %                     if matrix_pre_nonz(k,l)>0  && ROI_clust_mat_clusterone(k,2) > 0 && ROI_clust_mat_clusterone(l,2) > 0
                %                         %added the last 2 terms of above line 10/10/2020
                %                         if matrix_pre_nonz(k,l)>0 && (l-1)<length(RI)
                %
                %                             edgewidthy = ceil(matrix_pre_nonz(k,l)*edgmult);
                %                             if onep
                %                                 x1 = RI(k).centerPos(1,2);
                %                                 y1 = RI(k).centerPos(1,1);
                %                                 x2 = RI(l).centerPos(1,2);
                %                                 y2 = RI(l).centerPos(1,1);
                %
                %                             else
                %                                 x1 = RI(k).centerPos(1,2);
                %                                 y1 = RI(k).centerPos(1,1);
                %                                 x2 = RI(l).centerPos(1,2);
                %                                 y2 = RI(l).centerPos(1,1);
                %                             end
                %                             recordingc(ii).edgewidth(k,l) = edgewidthy;
                %                             recordingc(ii).edgecolor(k).c = c;
                %                             L =  line([x1 x2],[y1 y2],'Color',c(k,:),'LineWidth',edgewidthy);
                %                             L.Color(4) = transpline;
                %                         end
                %                     end
                %                 end
            end
        end
        saveas(909,[Folder 'redone_ROIs_clusters_pre_SBE' ict_or_int_or_all '.png' ],'png');
        %
        %     if endfr_post==0
        %     else
        %         figure(9091)
        %         ima = imagesc(movie_avg_resized,[p1 p2])
        %         recordingc(ii).movie_avg = movie_avg;
        %         colormap(gray)
        %         hold on
        %         clear c
        %         for k = 1:size(ROI_clust_mat_clusterone,1)
        %             dx = numrois/ROI_clust_mat_clusterone(k,6);
        %             if ROI_clust_mat_clusterone(k,3) == 0
        %                 c(k,:) = [17 17 17]/255;
        %             else
        %                 c(k,:) = colorpal_int(ROI_clust_mat_clusterone(k,3),:);
        %             end
        %             clear curr_pix curr_pix_bin si curr_color ho
        %             curr_pix = RI(k).pixel_list;
        %             if rh==size(Cn,1)
        %                 curr_pix_bin = zeros(h,w);
        %             else
        %                 curr_pix_bin = zeros(h,w);
        %             end
        %             for j = 1:size(RI(k).pixel_list,1)
        %                 curr_pix_bin(RI(k).pixel_list(j,1)) = 1;
        %             end
        %             si = size(curr_pix_bin);
        %             curr_color = cat(3,ones(si)*c(k,1),ones(si)*c(k,2),ones(si)*c(k,3));
        %             ho = imshow(curr_color);
        %             set(ho, 'AlphaData', curr_pix_bin/1.7)%/dx)
        %             hold on
        %
        %                     matrix_post_nonz = recording(ii).cluster_results_ict.clust_results.matrix_post;
        %
        %             %now add lines between significantly connected ROIs
        %             for l = k+1:size(matrix_post_nonz,2)
        %                 if matrix_post_nonz(k,l)>0  && ROI_clust_mat_clusterone(k,3) == ROI_clust_mat_clusterone(l,3)...
        %                         && ROI_clust_mat_clusterone(k,3) > 0 && ROI_clust_mat_clusterone(l,3) > 0
        %                     %added the last 2 terms of above line 10/10/2020
        %                     if matrix_post_nonz(k,l)>0 && (l-1)<length(RI)
        %
        %                         edgewidthp = ceil(matrix_post_nonz(k,l)*edgmult);
        %                         if onep
        %                             x1 = RI(k).centerPos(1,2);
        %                             y1 = RI(k).centerPos(1,1);
        %                             x2 = RI(l).centerPos(1,2);
        %                             y2 = RI(l).centerPos(1,1);
        %
        %                         else
        %                             x1 = RI(k).centerPos(1,2);
        %                             y1 = RI(k).centerPos(1,1);
        %                             x2 = RI(l).centerPos(1,2);
        %                             y2 = RI(l).centerPos(1,1);
        %                         end
        %                         recording(ii).cluster_results_all(ii).edgewidthp_redone(k,l) = edgewidthp;
        %                         recording(ii).cluster_results_all(ii).edgecolorp_redone(k).c = c;
        %                         L =  line([x1 x2],[y1 y2],'Color',c(k,:),'LineWidth',edgewidthp);
        %                         L.Color(4) = transpline;
        %                     end
        %                 end
        %             end
        %
        %             %%%%%%%%%%%%%%%%%%%%%%%%%%% replaced this part 01/24/2022
        %
        %             %
        %             %                 if k<size(matrix_post_nonz,2)
        %             %                     for l = k+1:size(matrix_post_nonz,2)
        %             %                         if matrix_post_nonz(k,l) && ROI_clust_mat_clusterone(k,3) > 0 && ROI_clust_mat_clusterone(l,3) > 0
        %             %                             %added the last 2 terms of above line 10/10/2020
        %             %                             if (l+1)<length(RI)
        %             %                                 edgewidth = ceil(matrix_post_nonz(k,l)*edgmult);
        %             %                                 x1 = RI(k).centerPos(1,2);
        %             %                                 y1 = RI(k).centerPos(1,1);
        %             %                                 x2 = RI(l).centerPos(1,2);
        %             %                                 y2 = RI(l).centerPos(1,1);
        %             %
        %             %                                 L =  line([x1 x2],[y1 y2],'Color',c(k,:),'LineWidth',edgewidth);
        %             %                                 L.Color(4) = transpline;
        %             %                             end
        %             %                         end
        %             %                     end
        %             %                 end
        %             %
        %             %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        %
        %
        %         end
        %         saveas(9091,[Folder 'redone_ROIs_clusters_post_SBE' ict_or_int_or_all '.png' ],'png');
        %     end
    end
end




for ii = 1:size(subfolders,2)

    %%%%%%%%%%%%% ADD: 1) average cluster span (avg distance between
    %%%%%%%%%%%%% nodes), 2) average number of nodes per cluster, 3)
    %%%%%%%%%%%%% average cluster strength
  if isstruct(recording(ii).cluster_results_all)
    if onep
        RI = recording(ii).onep_results_2.RL;
    else
        RI = recording(ii).ROI_list;
    end
    ROI_clust_mat_sorted_pre_clusterone = recording(ii).cluster_results_all.clust_results.ROI_clust_mat_sorted_pre_clusterone;
    a=1
    clear modules_pre
    if recording(ii).cluster_results_all.clust_results.num_clusts_pre_SBE>0
        for m = 1: recording(ii).cluster_results_all.clust_results.num_clusts_pre_SBE

            clear curr_module edgewidths

            while ROI_clust_mat_sorted_pre_clusterone(a,2)==0
                a=a+1;
            end

            if ROI_clust_mat_sorted_pre_clusterone(a,2)==m

                b=0
                curr_module(1,1:2) = ROI_clust_mat_sorted_pre_clusterone(a,1:2)
                stop_now=0
                if a+b+1<size(ROI_clust_mat_sorted_pre_clusterone,1)
                    while ROI_clust_mat_sorted_pre_clusterone(a+b+1,2)==ROI_clust_mat_sorted_pre_clusterone(a+b,2) && stop_now==0
                        b=b+1
                        if a+b+2>size(ROI_clust_mat_sorted_pre_clusterone,1)
                            stop_now=1
                        else

                        end
                    end
                end
                if b>0
                    curr_module(2:b+1,1:2) = ROI_clust_mat_sorted_pre_clusterone(a+1:a+b,1:2)




                    pu=1
                    for p = 1: size(curr_module,1)
                        curr_module(p,3) = RI(curr_module(p,1)).centerPos(1,1)             %x coor
                        curr_module(p,4) = RI(curr_module(p,1)).centerPos(1,2)               %y coor

                        if curr_module(p,1)>size(recording(ii).cluster_results_all.edgewidth_redone,2)
                        else
                            ews = nonzeros(recording(ii).cluster_results_all.edgewidth_redone(:,curr_module(p,1)))
                            %w = size(ews,2)
                            edgewidths(pu:pu+length(ews)-1,1) = ews;
                            pu=pu+length(ews);
                        end

                    end

                    x1 = min(curr_module(:,3));
                    x2 = max(curr_module(:,3));
                    y1 = min(curr_module(:,4));
                    y2 = max(curr_module(:,4));

                    area = (x2 - x1) * (y2 - y1)

                    modules_pre(m).area = area;
                    modules_pre(m).num_nodes = size(curr_module,1);
                    modules_pre(m).edgewidths = edgewidths;
                    modules_pre(m).module = curr_module;
                else
                    modules_pre(m).singular_module=1
                end
                a=a+b+1
            end
        end

    else
        modules_pre=[];
    end
    recording(ii).cluster_results_all.modules_pre = modules_pre;
  end
end



