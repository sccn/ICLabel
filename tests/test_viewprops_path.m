function test_viewprops_path()
% The bundled viewprops must follow separately installed plugins.
vp_path = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'viewprops');
oldpath = path;
restore_path = onCleanup(@() path(oldpath));
if any(strcmp(strsplit(path, pathsep), vp_path))
    rmpath(vp_path);
end
fig = figure('visible', 'off');
close_fig = onCleanup(@() close(fig));
uimenu(fig, 'tag', 'tools');
eegplugin_iclabel(fig, struct('check_ica', ''), struct('store_and_hist', ''));
allpaths = strsplit(path, pathsep);
assert(strcmp(allpaths{end}, vp_path), 'viewprops is not last on the path');
assert(exist('pop_prop_extended', 'file') == 2);
assert(exist('pop_viewprops', 'file') == 2);
disp('test_viewprops_path: PASS');
end
