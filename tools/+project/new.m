function new(project, type)
arguments
    project string
    type string = string([])
end
thisPath = fileparts(mfilename('fullpath'));
folderProject = fullfile(thisPath,"..","..","projects", project);
mkdir(folderProject)

% create basic folders
folder = fullfile(folderProject, ["data" "stim" "results" "doc"]);
arrayfun(@mkdir, folder)

% initiate log file
fid = fopen(fullfile(folder{4}, "log.md"), "w");
fprintf(fid, "# %s log file\n\n", project);
fprintf(fid, "Initiated at %s\n", datetime('now'));
fclose(fid);

% initiate readme file
fid = fopen(fullfile(folderProject, "README.md"), "w");
fprintf(fid, "# %s \n\n", project);
fprintf(fid, "Initiated at %s\n", datetime('now'));
fclose(fid);

% additional depending on type of project
if type == "eyetracking"
        subfolder = fullfile(folder(1), ["edf" "csv"]);
        arrayfun(@mkdir, subfolder)
end



