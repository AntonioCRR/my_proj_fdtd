disp('Defining sources and lumped element components'); 

% current sources
% direction: 'xp', 'xn', 'yp', 'yn', 'zp', or 'zn' 
% resistance : ohms, magnitude   : amperes 

% a voltage source
current_sources(1).min_x = 5.0000;
current_sources(1).min_y = 10;
current_sources(1).min_z = 1.5000;
current_sources(1).max_x = 5.0000;
current_sources(1).max_y = 10;
current_sources(1).max_z = 2.5000;
current_sources(1).direction = 'zn';
current_sources(1).resistance = exp(1000);
current_sources(1).magnitude = 36700;
current_sources(1).waveform_type = 'double_exponential';
current_sources(1).amplitude_correction_factor = 1;
current_sources(1).alpha = 77140;
current_sources(1).beta = 249000;
% voltage_sources(1).rise_time = 8e-6;
% voltage_sources(1).decay_time = 20e-6;
% voltage_sources(1).n = 2;
current_sources(1).time_unit = 'microsecond';
current_sources(1).frequency_unit = 'megahertz';
% voltage_sources(1).pulse_width_in_timesteps = 4.6572e+04;
% voltage_sources(1).number_of_cells_per_wavelength = nc;
% voltage_sources(1).rise_time = 8e-6;
% voltage_sources(1).decay_time = 20e-6;
% voltage_sources(1).n = 2;
% voltage_sources(1).alpha = 7e3;
% voltage_sources(1).beta = 3.4e7;
% voltage_sources(1).filename = 'teste.txt';

% % a resistor
% resistors(1).min_x = 0.1;
% resistors(1).min_y = 0.1;
% resistors(1).min_z = 0;
% resistors(1).max_x = 0.2;
% resistors(1).max_y = 0.2;
% resistors(1).max_z = 0.1;
% resistors(1).direction = 'z';
% resistors(1).resistance = 50;

% Define incident plane wave, angles are in degrees
incident_plane_wave.E_theta = 1;
incident_plane_wave.E_phi = 0;
incident_plane_wave.theta_incident = 0;
incident_plane_wave.phi_incident = 0;
incident_plane_wave.waveform_type = 'gaussian';
incident_plane_wave.number_of_cells_per_wavelength = 20;
incident_plane_wave.enable = false;
incident_plane_wave.time_unit = 'microsecond';
incident_plane_wave.frequency_unit = 'megahertz';




