function startup
addpath(fullfile(fileparts(mfilename('fullpath')), "tools", "tools_private"));

% Call Psychtoolbox-3 specific startup function:
if exist('PsychStartup.m','file'), PsychStartup; end

%% this block applies only to dim for older matlab versions
if ismac && strcmp(getenv('USER'), 'dim-ask') && feval(@(x)str2double(x(1:4)) < 2025, version('-release'))
    % some macs have a problem when closing figure using the "x" button. This seems to fix that
    set(groot, 'defaultFigureCloseRequestFcn', 'close(gcf)');
    warning off MATLAB:Figure:RecursionOnClose;
    % I want to have full details in order to catch that stupid worker aborting issue next time it happens
    warning('on','verbose')     
end