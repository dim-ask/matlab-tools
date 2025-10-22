function filenames_ = filenames(folder, pattern, opts)
% get filenames in folder, optionally based on pattern. Export the filenames or their relative full path (wrt cd)
arguments
    folder (1,1) string {mustBeFolder}
    pattern (1,1) string = "*"
    opts.fullpath (1,1) logical = false
end


dir_ = dir(fullfile(folder, pattern));

dir_([dir_.isdir]) = [];

filenames_ = string({dir_.name});

if opts.fullpath
    filenames_ = fullfile(folder, filenames_);
end

end