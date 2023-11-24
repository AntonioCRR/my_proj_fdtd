disp('Defining the problem space parameters'); 

% A factor that determines duration of a time step wrt CFL limit
courant_factor = 0.9;

% Dimensions of a unit cell in x, y, and z directions (meters)
dx = .5;
dy = .5;
dz = .5;

% constant parameters
eps_0 = 8.854187817e-12;    % permittivity of free space               
mu_0  = 4*pi*1e-7;          % permeability of free space                    
c     = 1/sqrt(mu_0*eps_0); % speed of light in free space

% Duration of a time step in seconds
dt = 1/(c*sqrt((1/dx^2)+(1/dy^2)+(1/dz^2)));
dt = courant_factor*dt;

% maximum number of time steps to run FDTD simulation 
simulation_time=50e-6;
number_of_time_steps = round(simulation_time/dt);

% ==<boundary conditions>========
% Here we define the boundary conditions parameters 
% 'pec' : perfect electric conductor
% 'cpml' : convolutional PML 
% if cpml_number_of_cells is less than zero
% CPML extends inside of the domain rather than outwards
a_c=10; 
cpml_c=10; 

boundary.type_xn = 'cpml';
boundary.air_buffer_number_of_cells_xn = a_c;
boundary.cpml_number_of_cells_xn = cpml_c;

boundary.type_xp = 'cpml';
boundary.air_buffer_number_of_cells_xp = a_c;
boundary.cpml_number_of_cells_xp = cpml_c;

boundary.type_yn = 'cpml';
boundary.air_buffer_number_of_cells_yn = a_c;
boundary.cpml_number_of_cells_yn = cpml_c;

boundary.type_yp = 'cpml';
boundary.air_buffer_number_of_cells_yp = a_c;
boundary.cpml_number_of_cells_yp = cpml_c;

boundary.type_zn = 'cpml';
boundary.air_buffer_number_of_cells_zn = 0;
boundary.cpml_number_of_cells_zn = cpml_c;

boundary.type_zp = 'cpml';
boundary.air_buffer_number_of_cells_zp = 0;
boundary.cpml_number_of_cells_zp = cpml_c;

boundary.cpml_order = 3;
boundary.cpml_sigma_factor = 1.3;
boundary.cpml_kappa_max = 7;
boundary.cpml_alpha_min = 0;
boundary.cpml_alpha_max = 0.05;

% ===<material types>============
% Here we define and initialize the arrays of material types
% eps_r   : relative permittivity
% mu_r    : relative permeability
% sigma_e : electric conductivity
% sigma_m : magnetic conductivity

% air
material_types(1).eps_r   = 1;
material_types(1).mu_r    = 1;
material_types(1).sigma_e = 0;
material_types(1).sigma_m = 0;
material_types(1).color   = [1 1 1];

% PEC : perfect electric conductor;
material_types(2).eps_r   = 1;
material_types(2).mu_r    = 1;
material_types(2).sigma_e = 1/eps;
material_types(2).sigma_m = 0;
material_types(2).color   = [1 0 0];

% Copper
material_types(3).eps_r   = 1;
material_types(3).mu_r    = 1;
material_types(3).sigma_e = 5.88e+7;
material_types(3).sigma_m = 0;
material_types(3).color   = [0.94118 0.41176 0.88235];

% Dry clay
material_types(4).eps_r   = 5;
material_types(4).mu_r    = 1;
material_types(4).sigma_e = 2e-3;
material_types(4).sigma_m = 0;
material_types(4).color   = [0.2549 0.88235 0.5098];

% Lightning channel plasma
material_types(5).eps_r   = 9;
material_types(5).mu_r    = 1;
material_types(5).sigma_e = 1/eps;
material_types(5).sigma_m = 0;
material_types(5).color   = [0.56863 0.35294 0.13725];

% Carbon steel
material_types(6).eps_r   = 1;
material_types(6).mu_r    = 1;
material_types(6).sigma_e = 6.99e+006;
material_types(6).sigma_m = 0;
material_types(6).color   = [0 0 1];

% Dry concrete
material_types(7).eps_r   = 4.5;
material_types(7).mu_r    = 1;
material_types(7).sigma_e = 1e-006;
material_types(7).sigma_m = 0;
material_types(7).color   = [0.6510 0.6510 0.6510];

% Aluminium
material_types(8).eps_r   = 1;
material_types(8).mu_r    = 1;
material_types(8).sigma_e = 3.77e+007;
material_types(8).sigma_m = 0;
material_types(8).color   = [1 0 0];

% Polyethilene
material_types(9).eps_r   = 2.25;
material_types(9).mu_r    = 1;
material_types(9).sigma_e = 0;
material_types(9).sigma_m = 0;
material_types(9).color   = [0.8510 0.3294 0.1020];

% Soil 1 
material_types(10).eps_r   = 10;
material_types(10).mu_r    = 1;
material_types(10).sigma_e = 1.3668e-3;
material_types(10).sigma_m = 0;
material_types(10).color   = [0.9294 0.6902 0.1294];


% Steel bar
material_types(11).eps_r   = 1;
material_types(11).mu_r    = 1;
material_types(11).sigma_e = 7.69e6;
material_types(11).sigma_m = 0;
material_types(11).color   = [1 0 1];

% water
material_types(12).eps_r   = 80;
material_types(12).mu_r    = 1;
material_types(12).sigma_e = 0.007;
material_types(12).sigma_m = 0;
material_types(12).color   = [0 1 1];


% Soil 2 
material_types(13).eps_r   = 10;
material_types(13).mu_r    = 1;
material_types(13).sigma_e = 11.4344e-3;
material_types(13).sigma_m = 0;
material_types(13).color   = [0.8500 0.3250 0.0980];


% Soil 3
material_types(14).eps_r   = 10;
material_types(14).mu_r    = 1;
material_types(14).sigma_e = 1.1761e-7;
material_types(14).sigma_m = 0;
material_types(14).color   = [0.6350 0.0780 0.1840];


