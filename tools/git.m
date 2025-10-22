function git(varargin)
chararray = sprintf(' %s', varargin{:});
system(sprintf('git%s',chararray));
end