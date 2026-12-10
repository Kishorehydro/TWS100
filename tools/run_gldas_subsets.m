addpath(fullfile(pwd,'src'), fullfile(pwd,'tools'));
D = fullfile(pwd,'Data','GLDAS');
L = {'GLDAS_CLSM','GLDAS_CLSM_1948_2014_monthly'; 'GLDAS_CLSM','GLDAS_CLSM_2000_2024_monthly'; ...
     'GLDAS_VIC_LSM','GLDAS_VIC_LSM_1948_2014_monthly'; 'GLDAS_VIC_LSM','GLDAS_VIC_2000_2024_monthly'; ...
     'GLDAS_NOAH','GLDAS_NOAH_2000_2024_monthly'; 'GLDAS_NOAH','GLDAS_NOAH_1948_2014_monthly'};
rows = {};
for k = 1:size(L,1)
  src = fullfile(D, L{k,1}, [L{k,2} '.nc']); dst = fullfile(D, L{k,1}, [L{k,2} '_TWS100vars.nc']);
  if isfile(dst), fprintf('exists, skipped: %s\n', dst); continue; end
  R = make_gldas_subset(src, dst);
  rows(end+1,:) = {L{k,2}, R.srcMB, R.dstMB, numel(R.kept), numel(R.dropped), R.identical, strjoin(R.kept,' '), strjoin(R.dropped,' ')}; %#ok<AGROW>
  T = cell2table(rows, 'VariableNames', {'File','SourceMB','SubsetMB','NKept','NDropped','Identical','Kept','Dropped'});
  writetable(T, fullfile(pwd,'documentation','audit','gldas_subset_report.csv'));
end
disp('GLDAS SUBSETS DONE')
