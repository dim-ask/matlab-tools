function updateRegistry(pathDirLibraries)
arguments
    pathDirLibraries string {mustBeFolder} = fullfile(string(fileparts(mfilename('fullpath'))), "../../libraries");
end

%%
folderOfThisScript = string(fileparts(mfilename('fullpath')));
[libs, folders] = lib.getall(pathDirLibraries);

%% update include.m

updateScript("include")
updateScript("display")




function updateScript(scriptName)

    fin = fopen(fullfile(folderOfThisScript,"_" + scriptName + ".txt"),"r");
    fout = fopen(fullfile(folderOfThisScript,scriptName + ".m"),"w");
    
    textIn = fscanf(fin,"%c");
    printedLibraries = sprintf('"%s", ', libs);
    printedLibraries(end-1:end) = [];
    printedFolders = sprintf('"%s", ', folders);
    printedFolders(end-1:end) = [];
    
    textOut = sprintf(textIn, printedLibraries, printedLibraries, printedFolders);
    fprintf(fout, "%s", textOut);
    
    fclose(fin);
    fclose(fout);
end

end