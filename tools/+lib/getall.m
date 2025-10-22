function [libs, folders] = getall(pathDirLibraries)
arguments
    pathDirLibraries string {mustBeFolder} = fullfile(string(fileparts(mfilename('fullpath'))), "../../libraries");
end
% get the library folder structure

categories = arrayfun(@(x)string(x.name), dir(pathDirLibraries));
valid = arrayfun(@(x)x.isdir, dir(pathDirLibraries)) & ~startsWith(categories, ["." "+"]);

categories = categories(valid);
libs = string([]);
folders = string([]);

for c = 1:length(categories)
    libs_ = arrayfun(@(x)string(x.name), dir(fullfile(pathDirLibraries, categories(c))));
    valid = arrayfun(@(x)x.isdir, dir(fullfile(pathDirLibraries, categories(c)))) & ~startsWith(libs_, ".");
    libs_ = libs_(valid);
    libs = [libs; libs_]; %#ok<*AGROW>

    folders_ = repmat(categories(c), size(libs_));
    folders = [folders; folders_];
end