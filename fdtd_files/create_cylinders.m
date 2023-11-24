disp('Creating cylinders');

cx = fdtd_domain.cell_center_x;
cy = fdtd_domain.cell_center_y;
cz = fdtd_domain.cell_center_z;

for ind = 1:number_of_cylinders
    % convert cylinder coordinates to node indices
    ni = get_node_indices(cylinders(ind), fdtd_domain);
    is = ni.is; js = ni.js; ks = ni.ks;
    ie = ni.ie; je = ni.je; ke = ni.ke;
    
    
    switch (cylinders(ind).direction(1))
        case 'x'
            distance = sqrt((cylinders(ind).min_y - cy).^2 ...
                + (cylinders(ind).min_z - cz).^2);
            I = find(distance>cylinders(ind).internal_radius & ...
                distance<=cylinders(ind).external_radius);
            [II, JJ, KK]=ind2sub(size(distance),I);
            tmparr=[II JJ KK];
            indices = find(tmparr(:,1)<is);
            tmparr(indices,:) = [];
            indices = find(tmparr(:,1)>ie-1);
            tmparr(indices,:) = [];
            I=sub2ind(size(distance),tmparr(:,1),tmparr(:,2),tmparr(:,3));
            material_3d_space(I) = cylinders(ind).material_type;
            
        case 'y'
            distance = sqrt((cylinders(ind).min_x - cx).^2 ...
                + (cylinders(ind).min_z - cz).^2);
            I = find(distance>cylinders(ind).internal_radius & ...
                distance<=cylinders(ind).external_radius);
            [II, JJ, KK]=ind2sub(size(distance),I);
            tmparr=[II JJ KK];
            indices = find(tmparr(:,2)<js);
            tmparr(indices,:) = [];
            indices = find(tmparr(:,2)>je-1);
            tmparr(indices,:) = [];
            I=sub2ind(size(distance),tmparr(:,1),tmparr(:,2),tmparr(:,3));
            material_3d_space(I) = cylinders(ind).material_type;
        case 'z'
            distance = sqrt((cylinders(ind).min_x - cx).^2 ...
                + (cylinders(ind).min_y - cy).^2);
            I = find(distance>cylinders(ind).internal_radius & ...
                distance<=cylinders(ind).external_radius);
            [II, JJ, KK]=ind2sub(size(distance),I);
            tmparr=[II JJ KK];
            indices = find(tmparr(:,3)<ks);
            tmparr(indices,:) = [];
            indices = find(tmparr(:,3)>ke-1);
            tmparr(indices,:) = [];
            I=sub2ind(size(distance),tmparr(:,1),tmparr(:,2),tmparr(:,3));
            material_3d_space(I) = cylinders(ind).material_type;
    end
end


clear cx cy cz tmparr indices II JJ KK distance;
