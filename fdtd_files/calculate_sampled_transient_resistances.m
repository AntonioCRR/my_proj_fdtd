% Capturing sampled voltages

for ind=1:number_of_sampled_transient_resistances
    v_index= sampled_transient_resistances(ind).voltage_index;
    i_index=sampled_transient_resistances(ind).current_index;
    sampled_value = sampled_voltages(v_index).sampled_value(time_step) / ...
        sampled_currents(i_index).sampled_value(time_step);
    sampled_transient_resistances(ind).sampled_value(time_step) = sampled_value;
end

clear v_index i_index