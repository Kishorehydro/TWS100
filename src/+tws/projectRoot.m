function root = projectRoot()
%PROJECTROOT Folder that holds TWS100.mlapp, config/ and src/.
%   The package lives in <root>/src/+tws; older copies kept it in <root>/+tws.
pkgDir = fileparts(mfilename('fullpath'));
up = fileparts(pkgDir);
[~, name] = fileparts(up);
if strcmpi(name, 'src')
    root = fileparts(up);
else
    root = up;
end
end
