function startupdir()
% just prints the startup dir of matlab
disp(fileparts(fileparts(mfilename('fullpath'))))
end