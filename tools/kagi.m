function kagi(varargin)
arguments (Repeating)
    varargin (1,:) string
end
query = sprintf("%s ",cat(2,varargin{:}));
web("https://kagi.com/search?q=" + query)
end