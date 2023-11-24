% initialize farfield arrays
if exist('farfield','var')
    number_of_farfield_frequencies = size(farfield.frequencies,2);
else
    number_of_farfield_frequencies = 0;
    return;
end

nc_farbuffer = farfield.number_of_cells_from_outer_boundary; 
li = nc_farbuffer + 1;
lj = nc_farbuffer + 1;
lk = nc_farbuffer + 1;
ui = nx - nc_farbuffer+1;
uj = ny - nc_farbuffer+1;
uk = nz - nc_farbuffer+1;

farfield_w = 2*pi*farfield.frequencies;

tjxyp = zeros(1,ui-li,1,uk-lk, 'single');
tjxzp = zeros(1,ui-li,uj-lj,1, 'single');
tjyxp = zeros(1,1,uj-lj,uk-lk, 'single');
tjyzp = zeros(1,ui-li,uj-lj,1, 'single');
tjzxp = zeros(1,1,uj-lj,uk-lk, 'single');
tjzyp = zeros(1,ui-li,1,uk-lk, 'single');
tjxyn = zeros(1,ui-li,1,uk-lk, 'single');
tjxzn = zeros(1,ui-li,uj-lj,1, 'single');
tjyxn = zeros(1,1,uj-lj,uk-lk, 'single');
tjyzn = zeros(1,ui-li,uj-lj,1, 'single');
tjzxn = zeros(1,1,uj-lj,uk-lk, 'single');
tjzyn = zeros(1,ui-li,1,uk-lk, 'single');
tmxyp = zeros(1,ui-li,1,uk-lk, 'single');
tmxzp = zeros(1,ui-li,uj-lj,1, 'single');
tmyxp = zeros(1,1,uj-lj,uk-lk, 'single');
tmyzp = zeros(1,ui-li,uj-lj,1, 'single');
tmzxp = zeros(1,1,uj-lj,uk-lk, 'single');
tmzyp = zeros(1,ui-li,1,uk-lk, 'single');
tmxyn = zeros(1,ui-li,1,uk-lk, 'single');
tmxzn = zeros(1,ui-li,uj-lj,1, 'single');
tmyxn = zeros(1,1,uj-lj,uk-lk, 'single');
tmyzn = zeros(1,ui-li,uj-lj,1, 'single');
tmzxn = zeros(1,1,uj-lj,uk-lk, 'single');
tmzyn = zeros(1,ui-li,1,uk-lk, 'single');

cjxyp = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cjxzp = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cjyxp = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cjyzp = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cjzxp = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cjzyp = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cjxyn = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cjxzn = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cjyxn = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cjyzn = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cjzxn = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cjzyn = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cmxyp = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cmxzp = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cmyxp = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cmyzp = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cmzxp = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cmzyp = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cmxyn = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
cmxzn = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cmyxn = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cmyzn = zeros(number_of_farfield_frequencies,ui-li,uj-lj,1, 'single');
cmzxn = zeros(number_of_farfield_frequencies,1,uj-lj,uk-lk, 'single');
cmzyn = zeros(number_of_farfield_frequencies,ui-li,1,uk-lk, 'single');
