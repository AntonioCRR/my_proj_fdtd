disp('Defining output parameters'); 

% data refresh rates
plotting_step = 1;
saving_step = round(.5e-6/dt);

% mode of operation
run_simulation = true;
show_material_mesh = true;
show_problem_space = true;
save_workspace_to_file = false;
output_calculation_progress = false;

% frequency domain parameters
frequency_domain.start = .1e6;
frequency_domain.end   = 2e6;
frequency_domain.step  = .1e6;

% define sampled electric fields
% component: vector component 'x','y','z', or magnitude 'm'
% display plot = true, in order to plot field during simulation 

% % a sampled electric field
  sampled_electric_fields(1).x = 5;
  sampled_electric_fields(1).y = 10;
  sampled_electric_fields(1).z = 0.5;
  sampled_electric_fields(1).component = 'y';
  sampled_electric_fields(1).display_plot = false;
  sampled_electric_fields(1).plot_title = 'Ey field magnitude @ channel base';
  sampled_electric_fields(1).time_unit = 'microsecond';
  sampled_electric_fields(1).frequency_unit = 'megahertz';
  
% % a sampled electric field
  sampled_electric_fields(2).x = 5;
  sampled_electric_fields(2).y = 11;
  sampled_electric_fields(2).z = 0;
  sampled_electric_fields(2).component = 'y';
  sampled_electric_fields(2).display_plot = false;
  sampled_electric_fields(2).plot_title = 'Ey field magnitude @ +1';
  sampled_electric_fields(2).time_unit = 'microsecond';
  sampled_electric_fields(2).frequency_unit = 'megahertz';
  
% % a sampled electric field
  sampled_electric_fields(3).x = 5;
  sampled_electric_fields(3).y = 12;
  sampled_electric_fields(3).z = 0;
  sampled_electric_fields(3).component = 'y';
  sampled_electric_fields(3).display_plot = false;
  sampled_electric_fields(3).plot_title = 'Ey field magnitude @ +2';
  sampled_electric_fields(3).time_unit = 'microsecond';
  sampled_electric_fields(3).frequency_unit = 'megahertz';
  
% % a sampled electric field
  sampled_electric_fields(4).x = 5;
  sampled_electric_fields(4).y = 13;
  sampled_electric_fields(4).z = 0;
  sampled_electric_fields(4).component = 'y';
  sampled_electric_fields(4).display_plot = false;
  sampled_electric_fields(4).plot_title = 'Ey field magnitude @ +3';
  sampled_electric_fields(4).time_unit = 'microsecond';
  sampled_electric_fields(4).frequency_unit = 'megahertz';
% 
% % a sampled electric field
  sampled_electric_fields(5).x = 5;
  sampled_electric_fields(5).y = 14;
  sampled_electric_fields(5).z = 0;
  sampled_electric_fields(5).component = 'y';
  sampled_electric_fields(5).display_plot = false;
  sampled_electric_fields(5).plot_title = 'Ey field magnitude @ +4';
  sampled_electric_fields(5).time_unit = 'microsecond';
  sampled_electric_fields(5).frequency_unit = 'megahertz';
% 
% % a sampled electric field
  sampled_electric_fields(6).x = 5;
  sampled_electric_fields(6).y = 15;
  sampled_electric_fields(6).z = 0;
  sampled_electric_fields(6).component = 'y';
  sampled_electric_fields(6).display_plot = false;
  sampled_electric_fields(6).plot_title = 'Ey field magnitude @ +5';
  sampled_electric_fields(6).time_unit = 'microsecond';
  sampled_electric_fields(6).frequency_unit = 'megahertz';
  
  % % a sampled electric field
  sampled_electric_fields(7).x = 5;
  sampled_electric_fields(7).y = 18;
  sampled_electric_fields(7).z = 0;
  sampled_electric_fields(7).component = 'y';
  sampled_electric_fields(7).display_plot = false;
  sampled_electric_fields(7).plot_title = 'Ey field magnitude @ +8';
  sampled_electric_fields(7).time_unit = 'microsecond';
  sampled_electric_fields(7).frequency_unit = 'megahertz';


% % a sampled voltage
thisVoltage=1;
sampled_voltages(thisVoltage).min_x = 6.55;
sampled_voltages(thisVoltage).min_y = 11.8182;
sampled_voltages(thisVoltage).min_z = 0;
sampled_voltages(thisVoltage).max_x = 6.55;
sampled_voltages(thisVoltage).max_y = 50;
sampled_voltages(thisVoltage).max_z = 0;
sampled_voltages(thisVoltage).direction = [get_direction(sampled_voltages(1).min_x,sampled_voltages(1).min_y,sampled_voltages(1).min_z, ...
        sampled_voltages(1).max_x,sampled_voltages(1).max_y,sampled_voltages(1).max_z) 'n'];
sampled_voltages(thisVoltage).display_plot = 0;
sampled_voltages(thisVoltage).plot_title = 'Transient ground potential rise';
sampled_voltages(thisVoltage).time_unit = 'microsecond';
sampled_voltages(thisVoltage).frequency_unit = 'megahertz';
thisVoltage=thisVoltage+1;

sampled_voltages(thisVoltage).min_x = 5;
sampled_voltages(thisVoltage).min_y = 10;
sampled_voltages(thisVoltage).min_z = -5.000;
sampled_voltages(thisVoltage).max_x = 5;
sampled_voltages(thisVoltage).max_y = 50;
sampled_voltages(thisVoltage).max_z = -5;
sampled_voltages(thisVoltage).direction = [get_direction(sampled_voltages(2).min_x,sampled_voltages(2).min_y,sampled_voltages(2).min_z, ...
        sampled_voltages(2).max_x,sampled_voltages(2).max_y,sampled_voltages(2).max_z) 'n'];
sampled_voltages(thisVoltage).display_plot = 0;
sampled_voltages(thisVoltage).plot_title = 'Transient ground potential to leito';
sampled_voltages(thisVoltage).time_unit = 'microsecond';
sampled_voltages(thisVoltage).frequency_unit = 'megahertz';
thisVoltage=thisVoltage+1;


sampled_voltages(thisVoltage).min_x = 10;
sampled_voltages(thisVoltage).min_y = 15;
sampled_voltages(thisVoltage).min_z = 0;
sampled_voltages(thisVoltage).max_x = 11;
sampled_voltages(thisVoltage).max_y = 15;
sampled_voltages(thisVoltage).max_z = 0;
sampled_voltages(thisVoltage).direction = [get_direction(sampled_voltages(3).min_x,sampled_voltages(3).min_y,sampled_voltages(3).min_z, ...
        sampled_voltages(3).max_x,sampled_voltages(3).max_y,sampled_voltages(3).max_z) 'n'];
sampled_voltages(thisVoltage).display_plot = 0;
sampled_voltages(thisVoltage).plot_title = 'Transient vch';
sampled_voltages(thisVoltage).time_unit = 'microsecond';
sampled_voltages(thisVoltage).frequency_unit = 'megahertz';
thisVoltage=thisVoltage+1;

sampled_voltages(thisVoltage).min_x = 3.55;
sampled_voltages(thisVoltage).min_y = 3;
sampled_voltages(thisVoltage).min_z = 0;
sampled_voltages(thisVoltage).max_x = 3.55;
sampled_voltages(thisVoltage).max_y = 8.8182;
sampled_voltages(thisVoltage).max_z = 0;
sampled_voltages(thisVoltage).direction = [get_direction(sampled_voltages(4).min_x,sampled_voltages(4).min_y,sampled_voltages(4).min_z, ...
        sampled_voltages(4).max_x,sampled_voltages(4).max_y,sampled_voltages(4).max_z) 'n'];
sampled_voltages(thisVoltage).display_plot = 0;
sampled_voltages(thisVoltage).plot_title = 'Transient toque';
sampled_voltages(thisVoltage).time_unit = 'microsecond';
sampled_voltages(thisVoltage).frequency_unit = 'megahertz';
thisVoltage=thisVoltage+1;


thisCurrent=1;
% a sampled current
sampled_currents(thisCurrent).min_x = 5.0000;
sampled_currents(thisCurrent).min_y = 10.0000;
sampled_currents(thisCurrent).min_z = 1;
sampled_currents(thisCurrent).max_x = 5.0000;
sampled_currents(thisCurrent).max_y = 10.0000;
sampled_currents(thisCurrent).max_z = 1.5;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = 0;
sampled_currents(thisCurrent).plot_title = 'Discharge current @ channel base/out source';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;



sampled_currents(thisCurrent).min_x = 5.0000;
sampled_currents(thisCurrent).min_y = 10.0000;
sampled_currents(thisCurrent).min_z = 2;
sampled_currents(thisCurrent).max_x = 5.0000;
sampled_currents(thisCurrent).max_y = 10.0000;
sampled_currents(thisCurrent).max_z = 2.5;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = false;
sampled_currents(thisCurrent).plot_title = 'Discharge current @ in source';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;


% a sampled current
sampled_currents(thisCurrent).min_x = 6.55;
sampled_currents(thisCurrent).min_y = 13;
sampled_currents(thisCurrent).min_z = -6.0000;
sampled_currents(thisCurrent).max_x = 6.55;
sampled_currents(thisCurrent).max_y = 13;
sampled_currents(thisCurrent).max_z = -5.5000;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = 0;
sampled_currents(thisCurrent).plot_title = 'Leakage current @ rod 1';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;

% a sampled current
sampled_currents(thisCurrent).min_x = 6.55;
sampled_currents(thisCurrent).min_y = 7.4;
sampled_currents(thisCurrent).min_z = -6.0000;
sampled_currents(thisCurrent).max_x = 6.55;
sampled_currents(thisCurrent).max_y = 7.4;
sampled_currents(thisCurrent).max_z = -5.5000;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = 0;
sampled_currents(thisCurrent).plot_title = 'Leakage current @ rod 2';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;

% a sampled current
sampled_currents(thisCurrent).min_x = 3.55;
sampled_currents(thisCurrent).min_y = 13;
sampled_currents(thisCurrent).min_z = -6.0000;
sampled_currents(thisCurrent).max_x = 3.55;
sampled_currents(thisCurrent).max_y = 13;
sampled_currents(thisCurrent).max_z = -5.5000;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = 0;
sampled_currents(thisCurrent).plot_title = 'Leakage current @ rod 3';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;

% a sampled current
sampled_currents(thisCurrent).min_x = 3.55;
sampled_currents(thisCurrent).min_y = 7.4;
sampled_currents(thisCurrent).min_z = -6.0000;
sampled_currents(thisCurrent).max_x = 3.55;
sampled_currents(thisCurrent).max_y = 7.4;
sampled_currents(thisCurrent).max_z = -5.5000;
sampled_currents(thisCurrent).direction = 'zn';
sampled_currents(thisCurrent).display_plot = 0;
sampled_currents(thisCurrent).plot_title = 'Leakage current @ rod 4';
sampled_currents(thisCurrent).time_unit = 'microsecond';
sampled_currents(thisCurrent).frequency_unit = 'megahertz';
thisCurrent=thisCurrent+1;


thisResistance=1;
% a sampled transient resistance
sampled_transient_resistances(thisResistance).voltage_index = 1;
sampled_transient_resistances(thisResistance).current_index = 1;
sampled_transient_resistances(thisResistance).display_plot = false;
sampled_transient_resistances(thisResistance).plot_title = 'Transient grounding resistance';
sampled_transient_resistances(thisResistance).time_unit = 'microsecond';
sampled_transient_resistances(thisResistance).frequency_unit = 'megahertz';
thisResistance=thisResistance+1;

% define animation
% field_type shall be 'e' or 'h'
% plane cut shall be 'xy', 'yz', or 'zx'
% component shall be 'x', 'y', 'z', or 'm'
% an animation
thisAnimation=1;
animation(thisAnimation).field_type = 'e';
animation(thisAnimation).component = 'm';
animation(thisAnimation).plane_cut(1).type = 'xy';
animation(thisAnimation).plane_cut(1).position  = 0;
animation(thisAnimation).display_grid = true;
animation(thisAnimation).display_objects = true;
animation(thisAnimation).save_movie = 0;
animation(thisAnimation).view_angles = [0 90];
animation(thisAnimation).zoom = 1.5;
animation(thisAnimation).color_axis_max_value_override = 100;
animation(thisAnimation).enable = 1;

% display problem space parameters
problem_space_display.labels = false;
problem_space_display.axis_at_origin = false;
problem_space_display.axis_outside_domain = true;
problem_space_display.outer_boundaries = true;
problem_space_display.cpml_boundaries = true;
problem_space_display.grid_xn = false;
problem_space_display.grid_yn = false;
problem_space_display.grid_zn = true;
problem_space_display.grid_xp = true;
problem_space_display.grid_yp = true;
problem_space_display.grid_zp = false;
