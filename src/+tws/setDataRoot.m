function setDataRoot(folder)
%SETDATAROOT Remember the folder that holds the TWS100 data (all sessions).
%   tws.setDataRoot('D:\TWS100_data') stores the folder as the MATLAB
%   preference TWS100/DataRoot. tws.setDataRoot('') forgets it.
folder = char(string(folder));
if isempty(folder)
    if ispref('TWS100', 'DataRoot')
        rmpref('TWS100', 'DataRoot');
    end
    return;
end
if ~isfolder(folder)
    error('tws:noFolder', 'Folder not found: %s', folder);
end
setpref('TWS100', 'DataRoot', folder);
end
