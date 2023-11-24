% displaying sampled parameters

% find_timesteps_to_plot

if mod(time_step,plotting_step) ~= 0
    return;
end

elapsed_iteration_time=toc(start_iteration_time);
remaining_time = (number_of_time_steps-time_step) * elapsed_iteration_time;

if output_calculation_progress
disp([num2str(time_step) ' of ' ...
    num2str(number_of_time_steps) ' is completed, estimated ' ...
    secs2hms(remaining_time) ' remaining']);
end

% display sampled electric fields
for ind = 1:number_of_sampled_electric_fields
    if sampled_electric_fields(ind).display_plot == true
        if isfield(sampled_electric_fields(ind),'time_unit')
            switch sampled_electric_fields(ind).time_unit
                case 'milisecond'
                    time_factor=1e3;
                case 'microsecond'
                    time_factor=1e6;
                case 'nanosecond'
                    time_factor=1e9;
                otherwise
                    time_factor=1;
            end
        else
            time_factor=1;
        end
        sampled_time = sampled_electric_fields(ind).time(1:time_step)*time_factor;
        sampled_value = sampled_electric_fields(ind).sampled_value(1:time_step);
        figure(sampled_electric_fields(ind).figure_number);
        delete(sampled_electric_fields(ind).plot_handle);
        sampled_electric_fields(ind).plot_handle = ...
            plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
        drawnow;
    end
end

% display sampled magnetic fields
for ind = 1:number_of_sampled_magnetic_fields
    if sampled_magnetic_fields(ind).display_plot == true
        if isfield(sampled_magnetic_fields(ind),'time_unit')
            switch sampled_magnetic_fields(ind).time_unit
                case 'milisecond'
                    time_factor=1e3;
                case 'microsecond'
                    time_factor=1e6;
                case 'nanosecond'
                    time_factor=1e9;
                otherwise
                    time_factor=1;
            end
        else
            time_factor=1;
        end
        sampled_time = sampled_magnetic_fields(ind).time(1:time_step)*time_factor;
        sampled_value = sampled_magnetic_fields(ind).sampled_value(1:time_step);
        figure(sampled_magnetic_fields(ind).figure_number);
        delete(sampled_magnetic_fields(ind).plot_handle);
        sampled_magnetic_fields(ind).plot_handle = ...
            plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
        drawnow;
    end
end

% display sampled voltages
for ind = 1:number_of_sampled_voltages
    if sampled_voltages(ind).display_plot == true
        if isfield(sampled_voltages(ind),'time_unit')
            switch sampled_voltages(ind).time_unit
                case 'milisecond'
                    time_factor=1e3;
                case 'microsecond'
                    time_factor=1e6;
                case 'nanosecond'
                    time_factor=1e9;
                otherwise
                    time_factor=1;
            end
        else
            time_factor=1;
        end
        sampled_time = sampled_voltages(ind).time(1:time_step)*time_factor;
        sampled_value = sampled_voltages(ind).sampled_value(1:time_step);
        figure(sampled_voltages(ind).figure_number);
        delete(sampled_voltages(ind).plot_handle);
        sampled_voltages(ind).plot_handle = ...
            plot(sampled_time, sampled_value(1:time_step),'b-');
        drawnow;
    end
end

% display sampled currents
for ind = 1:number_of_sampled_currents
    if sampled_currents(ind).display_plot == true
        if isfield(sampled_currents(ind),'time_unit')
            switch sampled_currents(ind).time_unit
                case 'milisecond'
                    time_factor=1e3;
                case 'microsecond'
                    time_factor=1e6;
                case 'nanosecond'
                    time_factor=1e9;
                otherwise
                    time_factor=1;
            end
        else
            time_factor=1;
        end
        sampled_time = sampled_currents(ind).time(1:time_step)*time_factor;
        sampled_value = sampled_currents(ind).sampled_value(1:time_step);
        figure(sampled_currents(ind).figure_number);
        delete(sampled_currents(ind).plot_handle);
        sampled_currents(ind).plot_handle = ...
            plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
        drawnow;
    end
end

% display sampled transient resistances
for ind = 1:number_of_sampled_transient_resistances
    if sampled_transient_resistances(ind).display_plot == true
        if isfield(sampled_transient_resistances(ind),'time_unit')
            switch sampled_transient_resistances(ind).time_unit
                case 'milisecond'
                    time_factor=1e3;
                case 'microsecond'
                    time_factor=1e6;
                case 'nanosecond'
                    time_factor=1e9;
                otherwise
                    time_factor=1;
            end
        else
            time_factor=1;
        end
        sampled_time = sampled_transient_resistances(ind).time(1:time_step)*time_factor;
        sampled_value = sampled_transient_resistances(ind).sampled_value(1:time_step);
        figure(sampled_transient_resistances(ind).figure_number);
        delete(sampled_transient_resistances(ind).plot_handle);
        sampled_transient_resistances(ind).plot_handle = ...
            plot(sampled_time, sampled_value(1:time_step),'b-','linewidth',lw);
        drawnow;
    end
end

% display animated fields
display_animation;

clear time_factor

