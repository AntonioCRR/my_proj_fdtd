if mod(time_step,saving_step) ~= 0   
    return;
end

if save_workspace_to_file
    filename = [project_name '\output_files\fdtd_' project_name '_data_ts=' num2str(time_step) '.mat'];
    save(filename,'fdtd_domain','Ex','Ey','Ez','Hx','Hy','Hz','-v7.3')
    clear filename
end
