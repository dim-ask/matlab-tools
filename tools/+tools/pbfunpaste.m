function pbfunpaste(dirToPaste)
arguments
    dirToPaste (1,1) string {mustBeFolder} = "."
end
% pbfunpaste(dirToPaste)
% assumes the clipboard contains a function definition 
% and saves the function as a file with the function's name as file name.
clipText = clipboard('paste');
assert(contains(lower(clipText), 'function'), "clipboard does not contain function definition")

% Extract function name using regex
nameMatch = regexp(clipText, '^\s*function\s+(?:\[?[\w,\s]*\]?\s*=\s*)?(\w+)', 'tokens', 'once');
assert(~isempty(nameMatch), "Could not extract function name from clipboard content")
nameOfFunction = string(nameMatch{1});

% Create file path and write content
filePath = fullfile(dirToPaste, nameOfFunction + ".m");
assert(~isfile(filePath), "File " + filePath + " already exists")

% Write to file
fid = fopen(filePath, 'w');
assert(fid ~= -1, "Failed to create file " + filePath)
try
    fprintf(fid, '%s', clipText);
    fclose(fid);
catch ME
    fclose(fid);
    rethrow(ME)
end
end
