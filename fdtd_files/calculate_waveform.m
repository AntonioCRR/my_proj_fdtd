% calculate the waveform for a source

% initialize arbitrary waveform
if strcmp(current_object.waveform_type,'load_from_file')
    if isfield(current_object, 'number_of_cells_per_wavelength')
        nc = current_object.number_of_cells_per_wavelength;
    else
        nc = 20;
    end
    maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    current_object.waveform = load(current_object.filename);
    current_object.tau = tau;
    current_object.t_0 = t_0;
end


% initialize double exponential lightning waveform
if strcmp(current_object.waveform_type,'double_exponential')
    if isfield(current_object, 'number_of_cells_per_wavelength')
        nc = current_object.number_of_cells_per_wavelength;
    else
        nc = 20;
    end
    maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    if ~isfield(current_object, 't_0')
        t_0 = 4.5 * tau;
    else
        t_0=current_object.t_0;
    end
    a=current_object.alpha;
    b=current_object.beta;
    if isfield(current_object, 'amplitude_correction_factor')
        A = current_object.amplitude_correction_factor;
    else
        A=1/(exp(-a*((log(b)-log(a))/(b-a)))-exp(-b*((log(b)-log(a))/(b-a))));
    end
    double_exponential=A.*(exp(-a.*(time - t_0))-exp(-b.*(time - t_0)));
    I = find(time<t_0);
    double_exponential(I) = 0;
    current_object.waveform = double_exponential;
    current_object.tau = tau;
    current_object.t_0 = t_0;
end
 
% initialize standard lightning waveform
if strcmp(current_object.waveform_type,'standard_lightning')
    if isfield(current_object, 'number_of_cells_per_wavelength')
        nc = current_object.number_of_cells_per_wavelength;
    else
        nc = 20;
    end
    maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    t1=current_object.rise_time;
    t2=current_object.decay_time;
    n=current_object.n;
    eta=exp(-(t1/t2)*(n*t1/t2)^(1/n));
    standard_lightning = (1/eta).*(((time - t_0)./t1).^n./(1+((time - t_0)./t1).^n)).*exp(-(time - t_0)./t2);
    I = find(time<t_0);
    standard_lightning(I) = 0;
    current_object.waveform = standard_lightning;
    current_object.tau = tau;
    current_object.t_0 = t_0;
 end

% initialize sinusoidal waveform with a gaussian start
if strcmp(current_object.waveform_type,'sinusoidal')
    % gaussian transition
    nc = 20;
    maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    gaussian_waveform = exp(-((time - t_0)/tau).^2);
    I = find(time>t_0);
    gaussian_waveform(I) = 1;
    % sinusiodal waveform
    if isfield(current_object, 'phase')
        w_phase = current_object.phase*pi/180;
    else
        w_phase = 0;
    end
    current_object.waveform = ...
        sin(2 * pi * current_object.frequency * time + w_phase) ...
        .* gaussian_waveform;
end

% initialize unit step waveform with a gaussian start
if strcmp(current_object.waveform_type,'unit_step')
    % gaussian transition
    nc = 20;
    maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    gaussian_waveform = exp(-((time - t_0)/tau).^2);
    I = find(time>t_0);
    gaussian_waveform(I) = 1;
    current_object.waveform = gaussian_waveform;
end

% initialize Gaussian waveform
if strcmp(current_object.waveform_type,'gaussian')
    if isfield(current_object, 'number_of_cells_per_wavelength')
        nc = current_object.number_of_cells_per_wavelength;
    elseif isfield(current_object, 'pulse_width_in_timesteps')
        nc=round(2*c*current_object.pulse_width_in_timesteps*dt/max([dx dy dz]));
    else
        nc = 20;
    end
    current_object.maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    current_object.waveform = exp(-((time - t_0)/tau).^2);
    current_object.tau = tau;
    current_object.t_0 = t_0;
end

% initialize derivative of Gaussian waveform
if strcmp(current_object.waveform_type,'derivative_gaussian')
    if isfield(current_object, 'number_of_cells_per_wavelength')
        nc = current_object.number_of_cells_per_wavelength;
    else
        nc = 20;
    end
    current_object.maximum_frequency = c/(nc*max([dx,dy,dz]));
    tau = (nc*max([dx,dy,dz]))/(2*c);
    t_0 = 4.5 * tau;
    current_object.waveform = ...
        -(sqrt(2*exp(1))/tau)*(time - t_0).*exp(-((time - t_0)/tau).^2);
    current_object.tau = tau;
    current_object.t_0 = t_0;
end

% initialize cosine modulated Gaussian waveform
if strcmp(current_object.waveform_type,'cosine_modulated_gaussian')
    frequency = ...
        current_object.modulation_frequency;
    tau = 0.966/current_object.bandwidth;
    t_0 = 4.5 * tau;
    current_object.waveform = ...
        cos(2*pi*frequency*(time - t_0)).*exp(-((time - t_0)/tau).^2);
    current_object.tau = tau;
    current_object.t_0 = t_0;
end

clear t1 t2 n eta A a b standard_lightning double_exponential gaussian_waveform I