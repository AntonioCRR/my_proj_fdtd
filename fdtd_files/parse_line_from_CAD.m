if (thin_wires(k).min_x~=thin_wires(k).max_x) && ...
        (thin_wires(k).min_y==thin_wires(k).max_y) && ...
        (thin_wires(k).min_z==thin_wires(k).max_z)
    if thin_wires(k).min_x > thin_wires(k).max_x
        tmpval=thin_wires(k).min_x;
        thin_wires(k).min_x = thin_wires(k).max_x;
        thin_wires(k).max_x = tmpval;
    end
    %     direction = 'x';
elseif (thin_wires(k).min_y~=thin_wires(k).max_y) && ...
        (thin_wires(k).max_x==thin_wires(k).max_x) && ...
        (thin_wires(k).min_z==thin_wires(k).max_z)
    if thin_wires(k).min_y > thin_wires(k).max_y
        tmpval=thin_wires(k).min_y;
        thin_wires(k).min_y = thin_wires(k).max_y;
        thin_wires(k).max_y = tmpval;
    end
    %     direction = 'y';
elseif (thin_wires(k).min_z~=thin_wires(k).max_z) && ...
        (thin_wires(k).min_x==thin_wires(k).max_x) && ...
        (thin_wires(k).min_y==thin_wires(k).max_y)
    if thin_wires(k).min_z > thin_wires(k).max_z
        tmpval=thin_wires(k).min_z;
        thin_wires(k).min_z = thin_wires(k).max_z;
        thin_wires(k).max_z = tmpval;
    end
    %     direction = 'z';
end

clear tmpval