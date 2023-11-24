disp('Plotting the frequency domain parameters');

% figures for sampled electric fields
for ind=1:number_of_sampled_electric_fields
    if isfield(sampled_electric_fields(ind),'frequency_unit')
        switch sampled_electric_fields(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = sampled_electric_fields(ind).frequencies*freq_factor;
    fd_value = sampled_electric_fields(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    if isfield(sampled_electric_fields(ind),'plot_title')
        title(sampled_electric_fields(ind).plot_title);
    else
        title(['Sampled electric field [' num2str(ind) ']']);
    end
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on; 
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for sampled magnetic fields
for ind=1:number_of_sampled_magnetic_fields
    if isfield(sampled_magnetic_fields(ind),'frequency_unit')
        switch sampled_magnetic_fields(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = sampled_magnetic_fields(ind).frequencies*freq_factor;
    fd_value = sampled_magnetic_fields(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    if isfield(sampled_magnetic_fields(ind),'plot_title')
        title(sampled_magnetic_fields(ind).plot_title);
    else
        title(['Sampled magnetic field [' num2str(ind) ']']);
    end
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on;
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for sampled voltages
for ind=1:number_of_sampled_voltages
    if isfield(sampled_voltages(ind),'frequency_unit')
        switch sampled_voltages(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = sampled_voltages(ind).frequencies*freq_factor;
    fd_value = sampled_voltages(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    if isfield(sampled_voltages(ind),'plot_title')
        title(sampled_voltages(ind).plot_title);
    else
        title(['Sampled voltage [' num2str(ind) ']']);
    end
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on;
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for sampled currents
for ind=1:number_of_sampled_currents
    if isfield(sampled_currents(ind),'frequency_unit')
        switch sampled_currents(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = sampled_currents(ind).frequencies*freq_factor;
    fd_value = sampled_currents(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    if isfield(sampled_currents(ind),'plot_title')
        title(sampled_currents(ind).plot_title);
    else
        title(['Sampled current [' num2str(ind) ']']);
    end
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on;
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for voltage sources
for ind=1:number_of_voltage_sources
    if isfield(voltage_sources(ind),'frequency_unit')
        switch voltage_sources(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = voltage_sources(ind).frequencies*freq_factor;
    fd_value = voltage_sources(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    title(['Voltage source [' num2str(ind) ']']);
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on;
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for current sources
for ind=1:number_of_current_sources
    if isfield(current_sources(ind),'frequency_unit')
        switch current_sources(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    frequencies = current_sources(ind).frequencies*freq_factor;
    fd_value = current_sources(ind).frequency_domain_value;
    figure;
    subplot(2,1,1);
    plot(frequencies, abs(fd_value),'b-','linewidth',lw);
    title(['Current source [' num2str(ind) ']']);
    xlabel(['Frequency ' freq_str]);
    ylabel('Magnitude');
    grid on; box on;
    subplot(2,1,2);
    plot(frequencies, angle(fd_value)*180/pi,'r-','linewidth',lw);
    xlabel(['Frequency ' freq_str]);
    ylabel('Phase (degrees)');
    grid on; box on;
    drawnow;
end

% figures for S-parameters
for ind=1:number_of_ports
    if isfield(ports(ind),'frequency_unit')
        switch ports(ind).frequency_unit
            case 'kilohertz'
                freq_str='(kHz)';
                freq_factor=1e-3;
            case 'megahertz'
                freq_str='(MHz)';
                freq_factor=1e-6;
            case 'gigahertz'
                freq_str='(GHz)';
                freq_factor=1e-9;
            otherwise
                freq_str='(Hz)';
                freq_factor=1;
        end
    else
        freq_str='(Hz)';
        freq_factor=1;
    end
    if ports(ind).is_source_port == true
        frequencies = ports(ind).frequencies*freq_factor;
        for oind=1:number_of_ports
            S = ports(ind).S(oind).values;
            Sdb = 20 * log10(abs(S));
            Sphase = angle(S)*180/pi;
            figure;
            subplot(2,1,1);
            plot(frequencies, Sdb,'b-','linewidth',lw);
            title(['S' num2str(oind) num2str(ind)]);
            xlabel(['Frequency ' freq_str]);
            ylabel('magnitude (dB)');
            grid on; box on;
            subplot(2,1,2);
            plot(frequencies, Sphase,'r-','linewidth',lw);
            xlabel(['Frequency ' freq_str]);
            ylabel('Phase (degrees)');
            grid on; box on;
            drawnow;
            % draw smith chart
            figure;
            draw_smith_chart('resolution',0.5,'numbers','on');
            show_s_on_smith(S,'numbers','off');
        end
    end
end

clear freq_str freq_factor

