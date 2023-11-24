disp('Initializing display parameters');

% set_plot_params

% open figures for sampled electric fields
for ind=1:number_of_sampled_electric_fields
    if sampled_electric_fields(ind).display_plot == true
        sampled_electric_fields(ind).figure_number = figure;
        sampled_electric_fields(ind).plot_handle = plot(0,0,'b-');
        if isfield(sampled_electric_fields(ind),'time_unit')
            switch sampled_electric_fields(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                case 'microsecond'
                    time_str='(\mus)';
                case 'nanosecond'
                    time_str='(ns)';
                otherwise
                    time_str='(s)';
            end
        else
            time_str='(s)';
        end
        xlabel(['Time ' time_str]);
        ylabel('(volt/meter)');
        if isfield(sampled_electric_fields(ind),'plot_title')
            title(sampled_electric_fields(ind).plot_title);
        else
            title(['Sampled electric field [' num2str(ind) ']']);
        end
        grid on; box on;
        hold on;
    end
end

% open figures for sampled magnetic fields
for ind=1:number_of_sampled_magnetic_fields
    if sampled_magnetic_fields(ind).display_plot == true
        sampled_magnetic_fields(ind).figure_number = figure;
        sampled_magnetic_fields(ind).plot_handle = plot(0,0,'b-');
        if isfield(sampled_magnetic_fields(ind),'time_unit')
            switch sampled_magnetic_fields(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                case 'microsecond'
                    time_str='(\mus)';
                case 'nanosecond'
                    time_str='(ns)';
                otherwise
                    time_str='(s)';
            end
        else
            time_str='(s)';
        end
        xlabel(['Time ' time_str]);
        ylabel('(ampere/meter)');
        if isfield(sampled_magnetic_fields(ind),'plot_title')
            title(sampled_magnetic_fields(ind).plot_title);
        else
            title(['Sampled magnetic field [' num2str(ind) ']']);
        end
        grid on; box on;
        hold on;
    end
end

% initialize figures for sampled voltages
for ind=1:number_of_sampled_voltages
    if sampled_voltages(ind).display_plot == true
        sampled_voltages(ind).figure_number = figure;
        sampled_voltages(ind).plot_handle = plot(0,0,'b-');
        if isfield(sampled_voltages(ind),'time_unit')
            switch sampled_voltages(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                case 'microsecond'
                    time_str='(\mus)';
                case 'nanosecond'
                    time_str='(ns)';
                otherwise
                    time_str='(s)';
            end
        else
            time_str='(s)';
        end
        xlabel(['Time ' time_str]);
        ylabel('(volt)');
        if isfield(sampled_voltages(ind),'plot_title')
            title(sampled_voltages(ind).plot_title);
        else
            title(['Sampled voltage [' num2str(ind) ']']);
        end
        grid on; box on;
        hold on;
    end
end

% initialize figures for sampled currents
for ind=1:number_of_sampled_currents
    if sampled_currents(ind).display_plot == true
        sampled_currents(ind).figure_number = figure;
        sampled_currents(ind).plot_handle = plot(0,0,'b-');
        if isfield(sampled_currents(ind),'time_unit')
            switch sampled_currents(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                case 'microsecond'
                    time_str='(\mus)';
                case 'nanosecond'
                    time_str='(ns)';
                otherwise
                    time_str='(s)';
            end
        else
            time_str='(s)';
        end
        xlabel(['Time ' time_str]);
        ylabel('(ampere)');
        if isfield(sampled_currents(ind),'plot_title')
            title(sampled_currents(ind).plot_title);
        else
            title(['Sampled current [' num2str(ind) ']']);
        end
        grid on; box on;
        hold on;
    end
end

% initialize figures for sampled transient resistances
for ind=1:number_of_sampled_transient_resistances
    if sampled_transient_resistances(ind).display_plot == true
        sampled_transient_resistances(ind).figure_number = figure;
        sampled_transient_resistances(ind).plot_handle = plot(0,0,'b-');
        if isfield(sampled_transient_resistances(ind),'time_unit')
            switch sampled_transient_resistances(ind).time_unit
                case 'milisecond'
                    time_str='(ms)';
                case 'microsecond'
                    time_str='(\mus)';
                case 'nanosecond'
                    time_str='(ns)';
                otherwise
                    time_str='(s)';
            end
        else
            time_str='(s)';
        end
        xlabel(['Time ' time_str]);
        ylabel('(ohm)');
        if isfield(sampled_transient_resistances(ind),'plot_title')
            title(sampled_transient_resistances(ind).plot_title);
        else
            title(['Sampled transient resistance [' num2str(ind) ']']);
        end
        grid on; box on;
        hold on;
    end
end

% initialize field animation parameters
initialize_animation_parameters;

clear time_str
