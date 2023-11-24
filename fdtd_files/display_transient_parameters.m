disp('Plotting the transient parameters');

set_plot_params

% figures for sampled electric fields
for ind=1:number_of_sampled_electric_fields
    if isfield(sampled_electric_fields(ind),'time_unit')
        switch sampled_electric_fields(ind).time_unit
            case 'milisecond'
                time_str='(ms)';
                time_factor=1e3;
            case 'microsecond'
                time_str='(\mus)';
                time_factor=1e6;
            case 'nanosecond'
                time_str='(ns)';
                time_factor=1e9;
            otherwise
                time_str='(s)';
                time_factor=1;
        end
    else
        time_str='(s)';
        time_factor=1;
    end
    if sampled_electric_fields(ind).display_plot == false
        sampled_electric_fields(ind).figure_number = figure;
        xlabel(['Time ' time_str]);
        ylabel('(volt/meter)');
        if isfield(sampled_electric_fields(ind),'plot_title')
            title(sampled_electric_fields(ind).plot_title);
        else
            title(['Sampled electric field [' num2str(ind) ']']);
        end
        grid on; box on; hold on;
    else
        figure(sampled_electric_fields(ind).figure_number);
        delete(sampled_electric_fields(ind).plot_handle);
    end
    sampled_time = sampled_electric_fields(ind).time(1:time_step)*time_factor;
    sampled_value = sampled_electric_fields(ind).sampled_value(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
    if incident_plane_wave.enable == true
        hold on;
        incident_field = ...
            sampled_electric_fields(ind).incident_field_value(1:time_step);
        plot(sampled_time, incident_field(1:time_step),...
            'r--','linewidth',lw);
        total_field = incident_field + sampled_value;
        plot(sampled_time, total_field(1:time_step),...
            'k-.','linewidth',lw);
        legend('Scattered electric field', ...
            'Incident electric field', 'Total electric field');
        hold off;        
    end
    set(gca);
    drawnow;
end

% figures for sampled magnetic fields
for ind=1:number_of_sampled_magnetic_fields
    if sampled_magnetic_fields(ind).display_plot == false
        sampled_magnetic_fields(ind).figure_number = figure;
        if isfield(sampled_magnetic_fields(ind),'time_unit')
            switch sampled_magnetic_fields(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                    time_factor=1e3;
                case 'microsecond'
                    time_str='(\mus)';
                    time_factor=1e6;
                case 'nanosecond'
                    time_str='(ns)';
                    time_factor=1e9;
                otherwise
                    time_str='(s)';
                    time_factor=1;
            end
        else
            time_str='(s)';
            time_factor=1;
        end
        xlabel(['Time ' time_str]);
        ylabel('(ampere/meter)');
        if isfield(sampled_magnetic_fields(ind),'plot_title')
            title(sampled_magnetic_fields(ind).plot_title);
        else
            title(['Sampled magnetic field [' num2str(ind) ']']);
        end
        grid on; box on; hold on;
    else
        figure(sampled_magnetic_fields(ind).figure_number);
        delete(sampled_magnetic_fields(ind).plot_handle);
    end
    sampled_time = sampled_magnetic_fields(ind).time(1:time_step)*time_factor;
    sampled_value = sampled_magnetic_fields(ind).sampled_value(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
    drawnow;
end

% figures for sampled voltages
for ind=1:number_of_sampled_voltages  
    if sampled_voltages(ind).display_plot == false
        sampled_voltages(ind).figure_number = figure;
        if isfield(sampled_voltages(ind),'time_unit')
            switch sampled_voltages(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                    time_factor=1e3;
                case 'microsecond'
                    time_str='(\mus)';
                    time_factor=1e6;
                case 'nanosecond'
                    time_str='(ns)';
                    time_factor=1e9;
                otherwise
                    time_str='(s)';
                    time_factor=1;
            end
        else
            time_str='(s)';
            time_factor=1;
        end
        xlabel(['Time ' time_str]);
        ylabel('(volt)');
        if isfield(sampled_voltages(ind),'plot_title')
            title(sampled_voltages(ind).plot_title);
        else
            title(['Sampled voltage [' num2str(ind) ']']);
        end
        grid on; box on; hold on;
    else
        figure(sampled_voltages(ind).figure_number);
        delete(sampled_voltages(ind).plot_handle);
    end
    sampled_time = sampled_voltages(ind).time(1:time_step)*time_factor;
    sampled_value = sampled_voltages(ind).sampled_value(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
    drawnow;
end

% figures for sampled currents
for ind=1:number_of_sampled_currents  
    if sampled_currents(ind).display_plot == false
        sampled_currents(ind).figure_number = figure;
        if isfield(sampled_currents(ind),'time_unit')
            switch sampled_currents(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                    time_factor=1e3;
                case 'microsecond'
                    time_str='(\mus)';
                    time_factor=1e6;
                case 'nanosecond'
                    time_str='(ns)';
                    time_factor=1e9;
                otherwise
                    time_str='(s)';
                    time_factor=1;
            end
        else
            time_str='(s)';
            time_factor=1;
        end
        xlabel(['Time ' time_str]);
        ylabel('(ampere)');
        if isfield(sampled_currents(ind),'plot_title')
            title(sampled_currents(ind).plot_title);
        else
            title(['Sampled current [' num2str(ind) ']']);
        end
        grid on; box on; hold on;
    else
        figure(sampled_currents(ind).figure_number);    
        delete(sampled_currents(ind).plot_handle);
    end
    sampled_time = sampled_currents(ind).time(1:time_step)*time_factor;
    sampled_value = sampled_currents(ind).sampled_value(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
    drawnow;
end

% figures for sampled transient resistances
for ind=1:number_of_sampled_transient_resistances  
    if sampled_transient_resistances(ind).display_plot == false
        sampled_transient_resistances(ind).figure_number = figure;
        if isfield(sampled_transient_resistances(ind),'time_unit')
            switch sampled_transient_resistances(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                    time_factor=1e3;
                case 'microsecond'
                    time_str='(\mus)';
                    time_factor=1e6;
                case 'nanosecond'
                    time_str='(ns)';
                    time_factor=1e9;
                otherwise
                    time_str='(s)';
                    time_factor=1;
            end
        else
            time_str='(s)';
            time_factor=1;
        end
        xlabel(['Time ' time_str]);
        ylabel('(ohm)');
        if isfield(sampled_transient_resistances(ind),'plot_title')
            title(sampled_transient_resistances(ind).plot_title);
        else
            title(['Sampled transient resistance [' num2str(ind) ']']);
        end
        grid on; box on; hold on;
    else
        figure(sampled_transient_resistances(ind).figure_number);    
        delete(sampled_transient_resistances(ind).plot_handle);
    end
    sampled_time = sampled_transient_resistances(ind).time(1:time_step)*time_factor;
    sampled_value = sampled_transient_resistances(ind).sampled_value(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
    drawnow;
end

% figures for voltage sources
for ind=1:number_of_voltage_sources 
    voltage_sources(ind).figure_number = figure;
    if isfield(voltage_sources(ind),'time_unit')
        switch voltage_sources(ind).time_unit
            case 'milisecond'
                time_str='(ms)';
                time_factor=1e3;
            case 'microsecond'
                time_str='(\mus)';
                time_factor=1e6;
            case 'nanosecond'
                time_str='(ns)';
                time_factor=1e9;
            otherwise
                time_str='(s)';
                time_factor=1;
        end
    else
        time_str='(s)';
        time_factor=1;
    end
    sampled_time = time(1:time_step)*time_factor;
    sampled_value = voltage_sources(ind).waveform(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'r-','linewidth',lw);
    xlabel(['Time ' time_str]);
    ylabel('(volt)');
    title(['Voltage source [' num2str(ind) ']']);
    grid on; box on; 
    drawnow;
end

% figures for current sources
for ind=1:number_of_current_sources
    current_sources(ind).figure_number = figure;
    if isfield(current_sources(ind),'time_unit')
        switch current_sources(ind).time_unit
            case 'milisecond'
                time_str='(ms)';
                time_factor=1e3;
            case 'microsecond'
                time_str='(\mus)';
                time_factor=1e6;
            case 'nanosecond'
                time_str='(ns)';
                time_factor=1e9;
            otherwise
                time_str='(s)';
                time_factor=1;
        end
    else
        time_str='(s)';
        time_factor=1;
    end
    sampled_time = time(1:time_step)*time_factor;
    sampled_value = current_sources(ind).waveform(1:time_step);
    plot(sampled_time, sampled_value(1:time_step),'r-','linewidth',lw);
    xlabel(['Time ' time_str]);
    ylabel('(ampere)');
    title(['Current source [' num2str(ind) ']']);
    grid on; box on; 
    drawnow;
end

% figure for incident plane wave
if incident_plane_wave.enable == true
    figure;
    if isfield(incident_plane_wave,'time_unit')
        switch incident_plane_wave.time_unit
            case 'milisecond'
                time_str='(ms)';
                time_factor=1e3;
            case 'microsecond'
                time_str='(\mus)';
                time_factor=1e6;
            case 'nanosecond'
                time_str='(ns)';
                time_factor=1e9;
            otherwise
                time_str='(s)';
                time_factor=1;
        end
    else
        time_str='(s)';
        time_factor=1;
    end
    xlabel(['Time ' time_str]);
    ylabel('(volt/meter)');
    title('Incident electric field');
    grid on; box on; hold on;
    sampled_value_theta = incident_plane_wave.E_theta * ...
        incident_plane_wave.waveform;
    sampled_value_phi = incident_plane_wave.E_phi * ...
        incident_plane_wave.waveform;
    sampled_time = time(1:time_step)*time_factor;
    plot(sampled_time, sampled_value_theta,'b-',...
        sampled_time, sampled_value_phi,'r:','linewidth',lw);
    legend('E_{\theta,inc}','E_{\phi,inc}'); drawnow;
end

clear time_str time_factor