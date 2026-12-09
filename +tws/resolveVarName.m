function name = resolveVarName(allVars, preferred, fallbacks)
%RESOLVEVARNAME First of PREFERRED, FALLBACKS present in ALLVARS (case-insensitive).
if nargin < 3, fallbacks = {}; end
name = '';
cands = [{char(preferred)}, cellstr(fallbacks)];
for k = 1:numel(cands)
    hit = find(strcmpi(allVars, cands{k}), 1);
    if ~isempty(hit)
        name = allVars{hit};
        return;
    end
end
end
