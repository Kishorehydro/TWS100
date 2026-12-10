function w = wellSource(id)
%WELLSOURCE Registry entry of the in-situ well file in use.
%   w = tws.wellSource() returns the entry chosen with
%   tws.wellSource('CGWB_GODAVARI_PAPER') (stored as a MATLAB preference),
%   or the default entry of config/datasets.json.
R = tws.registry();
ids = {R.wells.id};
if nargin == 1
    if ~any(strcmp(ids, id))
        error('tws:wells', 'Unknown well source "%s". Known: %s', id, strjoin(ids, ', '));
    end
    setpref('TWS100', 'Wells', char(id));
end
w = [];
if isempty(R.wells)
    return;
end
k = [];
if ispref('TWS100', 'Wells')
    k = find(strcmp(ids, getpref('TWS100', 'Wells')), 1);
end
if isempty(k)
    k = find([R.wells.default], 1);
end
if isempty(k)
    k = 1;
end
w = R.wells(k);
end
