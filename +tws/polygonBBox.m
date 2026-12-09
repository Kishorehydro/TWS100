function bbox = polygonBBox(polygon, pad)
%POLYGONBBOX [lonMin lonMax latMin latMax] of POLYGON, padded by PAD degrees.
if nargin < 2, pad = 1; end
bbox = [min(polygon(:,1)) - pad, max(polygon(:,1)) + pad, ...
        min(polygon(:,2)) - pad, max(polygon(:,2)) + pad];
end
