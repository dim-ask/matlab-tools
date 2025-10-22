function info()
% displays the readme

system("cat " + fullfile(fileparts(mfilename('fullpath')), 'README.md'));
% fprintf('\n')
end