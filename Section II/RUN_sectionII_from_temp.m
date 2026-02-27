% Run Section II from a local temp folder to avoid "Access is denied" when
% the project is under OneDrive. Copies needed files to temp, runs Dynare
% there, then copies results back.
%
% Run this from the Section II folder (same as RUN_sectionII.m).

close all; clear; clc;

section2_orig = pwd;
tmpbase = fullfile(tempdir(), 'Drechsel_SectionII');
if ~exist(tmpbase, 'dir')
    mkdir(tmpbase);
end
% Use a unique subfolder so we don't conflict with a previous run
tmpdir = fullfile(tmpbase, sprintf('run_%s', datestr(now, 'yyyymmdd_HHMMSS')));
mkdir(tmpdir);

% Copy all files needed to run (m, mod, mat if any)
ext = {'.m', '.mod'};
for e = 1:length(ext)
    d = dir(fullfile(section2_orig, ['*' ext{e}]));
    for i = 1:length(d)
        copyfile(fullfile(d(i).folder, d(i).name), fullfile(tmpdir, d(i).name));
    end
end

% Run from temp folder
cd(tmpdir);
try
    RUN_sectionII;
    ok = true;
catch err
    ok = false;
    warning('RUN_sectionII failed: %s', err.message);
end
cd(section2_orig);

% Copy results back to original Section II
if ok
    if exist(fullfile(tmpdir, 'oo_box'), 'dir')
        oo_dest = fullfile(section2_orig, 'oo_box');
        if ~exist(oo_dest, 'dir'), mkdir(oo_dest); end
        copyfile(fullfile(tmpdir, 'oo_box', '*.mat'), oo_dest);
    end
    for f = {'fig2_a.eps', 'fig2_b.eps', 'fig3.eps'}
        src = fullfile(tmpdir, f{1});
        if isfile(src)
            copyfile(src, fullfile(section2_orig, f{1}));
        end
    end
    fprintf('Done. Results copied back to:\n  %s\n', section2_orig);
end

% Optional: remove temp folder to free space (comment out to keep for debugging)
try
    rmdir(tmpdir, 's');
catch
end
