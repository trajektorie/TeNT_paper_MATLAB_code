function TFMap = qcwt( x, Fs, Fw, Qf, varargin )
%QCWT - continuous wavelet transform for time series using multiple 
%   Q-factor Gabor wavelets
%
%   TFMap = qcwt( X, Fs, Fw, Qf ) computes the combinations of multiple 
%   sets of continuous wavelet coefficients obtained for different quality 
%   factors of the mother wavelet, for the time series X sampled at 
%   frequency Fs, at the frequency values in the Fw vector. 
%
%   The values in the Fw vector correspond to frequencies at which the
%   wavelet transform is calculated.
%
%   Qf is a vector of quality factors for the Gabor wavelets used. The
%   quality factor is the product between standard deviation (sigma) of the
%   Gaussian envelope and the frequency of the oscillatory component. It 
%   is related to the number of oscillations in a Gabor wavelet.
%   A value of 5/(2*sqrt(2*log(2))) corresponds to the Morlet wavelet. 
%   Higher Q factors result in a better frequency resolution, at the expense
%   of a lower time resolution. 
%   When multiple Qf values are specified, the sets of coefficients for each
%   Q value are combined using the specified projection method. By 
%   selecting 'Method' option to 'MinIP', the minimum absolute value at 
%   every point, a method similar to minimum intensity projection in medical
%   imaging. By applying this algorithm, the better time resolution of the
%   transform at low Qs is combined with the better frequency resolution at
%   high Qs. 'MinIP' is a "hard" projection method, cutting through the 
%   maps' features and artifacts in both time and frequency. 'Average' is 
%   a "soft" method, preserving the artifacts at each Qf value, but highly
%   attenuated, as the most salient features of the signal are being
%   highlighted.
%
%   The way the input arguments are chosen, the qcwt function can be used
%   to directly calculate time-frequency maps of a signal at the 
%   frequencies specified in the Fw vector. Specifying multiple Qf
%   values contributes to a simultaneous increase in the time and 
%   frequency resolution of the maps, within the limits of the Qf range.
%   
%   TFMap = qcwt(...,Name,Value) specifies optional arguments using one or 
%   more Name,Value pair arguments. The projection method for combining
%   multiple time-frequency maps, the 'Method' option can take the values:
%       'Average' (default) - the maps for each Qf value are combined by
%                             averaging individual maps
%       'MinIP' - the maps are combined using minimum intensity projection
%       'MIP'   - the maps are combine using maximum intensity projection
%
%  Output argument TFMap is a m-by-n matrix where m is
%    the length of SCALES and n is the length of the signal. 
%    TFMap is a real matrix, as the minimum intensity
%    projection used operates on real values representing the absolute 
%    value of the complex coefficients.
%
%  Note: if any issues with adding or deleting the wavelets is encountered,
%    please issue the command wavemngr('rescue') and manually delete any
%    local copies of the files: wavelets.asc, wavelets.inf, wavelets.prv,
%    if present.
%
%  Requires wavelet toolbox.
%
%  Authors: Andrei Barborica, Cristian Donos, Mar 2016
%  Physics Department, Bucharest University, Romania.
%

    p = inputParser;
    addParameter(p,'Method','Average',@ischar);
    parse(p,varargin{:});
    
    V = zeros(length(Fw),length(x),length(Qf));

    for k = 1:length(Qf)
        fWav = 5/(2*pi);    % Original Morlet definition, to preserve the same frequency scaling as for Morlet transform
        sigmaWav = Qf(k) * 2*sqrt(2*log(2)) / 5;    % 2*sqrt(2*log(2)) = 2.3548
        nco = 2*pi * sigmaWav * fWav;  
        xmin = -5*sigmaWav;
        xmax = 5*sigmaWav;
        gw = 2*pi*fWav;     % Angular frequency
        n2 = 64*gw*sigmaWav;     % 64 points per oscillation
        x1 = linspace(xmin,xmax,n2);
        y1 = exp(-x1.^2/(2*sigmaWav^2)).*exp(complex(0,gw*x1));  % Modified Morlet wavelet, variable sigma and oscillation frequency
        yw = y1;    % Non-normalized values
        %yw = y1/sum(abs(y1).^2);    % L2 Normalized values
        xw = linspace(0,1,length(y1));
        wname = 'gabr';
        X=xw;Y=yw;
        save('GaborQ', 'X', 'Y')
        wavemngr('add','GaborQ',wname,4,'','GaborQ.mat',[0 1]);
        SIG = {x,1/Fs};
        WAV = {wname,1/n2};
        GaborFourierFactor = 2 * pi / (gw * (xmax-xmin));
        scales = 1./(Fw.*GaborFourierFactor);
        cwtS2 = cwt(SIG,scales,WAV);
        % Cleanup
        wavemngr('del',wname);
        % Save current set of coefficients in the 3-D volume V
        V(:,:,k)=abs(cwtS2);
    end
    % Cleanup
    if (exist('GaborQ.mat','file'))
        delete('GaborQ.mat');
    end
    if (exist('wavelets.inf','file'))
        delete('wavelets.inf');
    end
    if (exist('wavelets.asc','file'))
        delete('wavelets.asc');
    end
    if (exist('wavelets.prv','file'))
        delete('wavelets.prv');
    end
    switch lower(p.Results.Method)
        case 'minip'
            TFMap = min(V,[],3);    % MinIP
        case 'mip'
            TFMap = max(V,[],3);    % MaxIP
        otherwise
            TFMap = mean(V,3);   % Average
    end
end


