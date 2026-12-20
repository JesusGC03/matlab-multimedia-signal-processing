function a = idct2(b)
%IDCT2 2-D inverse discrete cosine transform.
%   A = IDCT2(B) returns the inverse discrete cosine transform of B.

[M, N] = size(b);

% 1D DCT along columns
kM = (0:M-1)';
nM = 0:M-1;
DM = sqrt(2/M) * cos(pi * (2*nM + 1) .* kM / (2*M));
DM(1, :) = 1 / sqrt(M);

% 1D DCT along rows
kN = (0:N-1)';
nN = 0:N-1;
DN = sqrt(2/N) * cos(pi * (2*nN + 1) .* kN / (2*N));
DN(1, :) = 1 / sqrt(N);

a = DM' * double(b) * DN;
end

