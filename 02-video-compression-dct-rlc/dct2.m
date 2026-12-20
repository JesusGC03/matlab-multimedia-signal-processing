function b = dct2(a)
%DCT2 2-D discrete cosine transform.
%   B = DCT2(A) returns the discrete cosine transform of A.

[M, N] = size(a);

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

b = DM * double(a) * DN';
end

