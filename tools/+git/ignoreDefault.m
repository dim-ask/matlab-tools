function ignoreDefault

ignoreString = "*~*\n*.asv\n*.mat\ndata/*\nresults/*\n*old/*\n";

fid = fopen('.gitignore','w');
fprintf('producing .gitignore file:\n')
fprintf('##### start #####\n')
fprintf(ignoreString);
fprintf(fid, ignoreString);
fclose(fid);
fprintf('##### end #####\n')