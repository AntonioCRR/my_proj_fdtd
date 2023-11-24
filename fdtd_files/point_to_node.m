function [I, J, K] = point_to_node(X, Y, Z, fdtd_domain)
% convert coordinates to node indices on the FDTD grid

I = 1+round((X - fdtd_domain.min_x)./fdtd_domain.dx);
J = 1+round((Y - fdtd_domain.min_y)./fdtd_domain.dy);
K = 1+round((Z - fdtd_domain.min_z)./fdtd_domain.dz);

end