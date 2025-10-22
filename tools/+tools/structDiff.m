function diffResult = structDiff(struct1, struct2, opts)
%STRUCTDIFF Compare two structures and return their differences
%   diffResult = STRUCTDIFF(struct1, struct2) returns a structure containing
%   the differences between struct1 and struct2
%   
%   The function compares field names, values, and handles nested structures.
%   Returns a structure with fields:
%   - missingInFirst: fields present in struct2 but not in struct1
%   - missingInSecond: fields present in struct1 but not in struct2
%   - differentValues: fields present in both but with different values
%
%   Example:
%       s1 = struct('a', 1, 'b', 'test');
%       s2 = struct('a', 2, 'c', 'new');
%       diff = structDiff(s1, s2)

arguments
    struct1 struct
    struct2 struct
    opts.verbose (1,1) logical = false
    opts.tolerance (1,1) double = eps % For numerical comparisons
    opts.ignoreOrder (1,1) logical = true % For array comparisons
end

% Initialize output structure
diffResult = struct();
diffResult.missingInFirst = {};
diffResult.missingInSecond = {};
diffResult.differentValues = struct();

% Get field names
fields1 = string(fieldnames(struct1));
fields2 = string(fieldnames(struct2));

% Find missing fields in each structure
diffResult.missingInFirst = setdiff(fields2, fields1);
diffResult.missingInSecond = setdiff(fields1, fields2);

% Compare common fields
commonFields = intersect(fields1, fields2);

if opts.verbose
    fprintf('Comparing %d common fields\n', numel(commonFields));
end

for iField = 1:numel(commonFields)
    fieldName = commonFields(iField);
    val1 = struct1.(fieldName);
    val2 = struct2.(fieldName);

    if opts.verbose
        fprintf('Comparing field: %s\n', fieldName);
    end

    % Check if values are different
    isDifferent = false;

    if isstruct(val1) && isstruct(val2)
        % Recursive comparison for nested structures
        opts_ = namedargs2cell(opts);
        nestedDiff = tools.structDiff(val1, val2, opts_{:});
        if ~isempty(nestedDiff.missingInFirst) || ...
           ~isempty(nestedDiff.missingInSecond) || ...
           ~isempty(fieldnames(nestedDiff.differentValues))
            diffResult.differentValues.(fieldName) = nestedDiff;
        end
    elseif isnumeric(val1) && isnumeric(val2)
        % Compare numeric arrays
        if ~isequal(size(val1), size(val2))
            isDifferent = true;
        elseif opts.ignoreOrder && ismatrix(val1) && numel(val1) == numel(val2)
            isDifferent = ~all(sort(val1(:)) - sort(val2(:)) < opts.tolerance);
        else
            isDifferent = ~all(abs(val1(:) - val2(:)) < opts.tolerance);
        end
    else
        % Direct comparison for other types
        isDifferent = ~isequal(val1, val2);
    end

    if isDifferent
        diffResult.differentValues.(fieldName) = struct('first', val1, 'second', val2);
    end
end

end
