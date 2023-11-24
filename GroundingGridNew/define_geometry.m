disp('Defining the problem geometry');

r_g=10e-3/2;


% whater
bricks(1).min_x = -20.0000;
bricks(1).min_y = -20.0000;
bricks(1).min_z = -5.0000;
bricks(1).max_x = 110.0000;
bricks(1).max_y = 50;
bricks(1).max_z = 0;
bricks(1).material_type = 12;

% Soil layer 1 
bricks(2).min_x = -20.0000;
bricks(2).min_y = -20.0000;
bricks(2).min_z = -5.8000;
bricks(2).max_x = 110.0000;
bricks(2).max_y = 50;
bricks(2).max_z = -5.0000;
bricks(2).material_type = 10;

% Soil layer 2
bricks(3).min_x = -20.0000;
bricks(3).min_y = -20.0000;
bricks(3).min_z = -11.2000;
bricks(3).max_x = 110.0000;
bricks(3).max_y = 50;
bricks(3).max_z = -5.8000;
bricks(3).material_type = 13;


% Soil layer 3
bricks(4).min_x = -20.0000;
bricks(4).min_y = -20.0000;
bricks(4).min_z = -26.0000;
bricks(4).max_x = 110.0000;
bricks(4).max_y = 50;
bricks(4).max_z = -11.2000;
bricks(4).material_type = 14;


% Grounding conductors
% Discretiz as diagonais em YZ
%numero de segmentos na discretização
num_segments = 50;
tmpcoords=load('grounding.txt');
new_coords = linspace(1,6,6);

for tmpcount=1:size(tmpcoords,1)
    x1 = tmpcoords(tmpcount,1);
    y1 = tmpcoords(tmpcount,2);
    z1 = tmpcoords(tmpcount,3);
    x2 = tmpcoords(tmpcount,4);
    y2 = tmpcoords(tmpcount,5);
    z2 = tmpcoords(tmpcount,6);
 
    if (z2 - z1) ~= 0 && (y2 - y1) ~= 0
        % Discretizar a reta em segmentos ortogonais
       
        y_cords = linspace(y1,y2,num_segments);
        z_cords = linspace(z1,z2,num_segments);

        % Inicializar matriz para armazenar pontos discretizados
        discretized_points = zeros(num_segments*2-1,3);
        
        controle_z = 1;
        controle_y = 1;
        for i = 1: (num_segments*2-1)
            discretized_points(i, 1) = x1;
            discretized_points(i, 2) = y_cords(controle_y);
            discretized_points(i, 3) = z_cords(controle_z);
            
            if mod(i, 2)~=0 
                controle_z = controle_z+1;
            else
                controle_y = controle_y+1;
            end
        end
        j=2;
        i=1;
        while j<=num_segments*2-1
              
              
              resultado(i,1) = discretized_points(i, 1);
              resultado(i,2) = discretized_points(i, 2);
              resultado(i,3) = discretized_points(i, 3);
              resultado(i,4) = discretized_points(j, 1);
              resultado(i,5) = discretized_points(j, 2);
              resultado(i,6) = discretized_points(j, 3);
              i=i+1;
              j=i+1;
              
        end
        new_coords = [ new_coords;resultado];
     
    else
         new_coords = [ new_coords;tmpcoords(tmpcount,:)];
    end
        
        
    
end

tmpcoords = new_coords(2:size(new_coords),:);

k=1;
for tmpcount=1:size(tmpcoords,1)
    
    thin_wires(k).min_x = tmpcoords(tmpcount,1);
    thin_wires(k).min_y = tmpcoords(tmpcount,2);
    thin_wires(k).min_z = tmpcoords(tmpcount,3);
    thin_wires(k).max_x = tmpcoords(tmpcount,4);
    thin_wires(k).max_y = tmpcoords(tmpcount,5);
    thin_wires(k).max_z = tmpcoords(tmpcount,6);
     if ~(thin_wires(k).min_x == thin_wires(k).max_x && thin_wires(k).min_y == thin_wires(k).max_y &&thin_wires(k).min_z== thin_wires(k).max_z)
             parse_line_from_CAD;
             thin_wires(k).radius = r_g;
             thin_wires(k).direction = get_direction(thin_wires(k).min_x,thin_wires(k).min_y,thin_wires(k).min_z, ...
             thin_wires(k).max_x,thin_wires(k).max_y,thin_wires(k).max_z);
             k=k+1;
    else end
end

% Source circuit
tmpcoords=load('source_circuit.txt');
for tmpcount=1:size(tmpcoords,1)
    thin_wires(k).min_x = tmpcoords(tmpcount,1);
    thin_wires(k).min_y = tmpcoords(tmpcount,2);
    thin_wires(k).min_z = tmpcoords(tmpcount,3);
    thin_wires(k).max_x = tmpcoords(tmpcount,4);
    thin_wires(k).max_y = tmpcoords(tmpcount,5);
    thin_wires(k).max_z = tmpcoords(tmpcount,6);
    parse_line_from_CAD;
    thin_wires(k).radius = r_g;
    thin_wires(k).direction = get_direction(thin_wires(k).min_x,thin_wires(k).min_y,thin_wires(k).min_z, ...
        thin_wires(k).max_x,thin_wires(k).max_y,thin_wires(k).max_z);
     k=k+1;
end

clear k tmpcoords tmpcount
