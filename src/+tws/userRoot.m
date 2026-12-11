function root = userRoot()
%USERROOT Writable folder for results, logs and config/user_datasets.json.
%   In MATLAB this is the project folder (tws.projectRoot). The standalone
%   application unpacks its files to a temporary cache, so there it is
%   Documents\TWS100 in the user's home folder, or the folder in the
%   environment variable TWS100_HOME when that is set.
if ~isdeployed
    root = tws.projectRoot();
    return;
end
root = strtrim(getenv('TWS100_HOME'));
if isempty(root)
    home = getenv('USERPROFILE');
    if isempty(home)
        home = getenv('HOME');
    end
    root = fullfile(home, 'Documents', 'TWS100');
end
if ~isfolder(root)
    mkdir(root);
end
end
