function displayHelper(thisPath, thisLib)

m1 = dir(fullfile(thisPath, "*.m"));

m2 = dir(fullfile(thisPath, "src/**/*.m"));
fprintf("### Displaying library ""%s"": ###\n", thisLib)
fprintf("%s\n\n", arrayfun(@(w)string(w.path), what(thisPath)))
fprintf("%s\n", thisLib + filesep)
fprintf("\t%s\n", arrayfun(@(x)string(x.name), m1))

subfolders = arrayfun(@(x)extractAfter(string(x.folder), thisLib + filesep), m2);
scripts = arrayfun(@(x)string(x.name), m2);
uniqueSub = unique(subfolders);
for i = 1:length(uniqueSub)
    fprintf("%s\n", uniqueSub(i) + filesep)
    fprintf("\t%s\n", scripts(subfolders == uniqueSub(i)))
end

