disp('Initializing FDTD arrays');

% time array
time = ([1:number_of_time_steps]-0.5)*dt;

% Create and initialize field and current arrays
disp('Creating field arrays');

Hx = zeros(nxp1, ny,   nz, 'single');   
Hy = zeros(nx,   nyp1, nz, 'single');   
Hz = zeros(nx,   ny,   nzp1, 'single');
Ex = zeros(nx,   nyp1, nzp1, 'single');
Ey = zeros(nxp1, ny,   nzp1, 'single');
Ez = zeros(nxp1, nyp1, nz, 'single');
