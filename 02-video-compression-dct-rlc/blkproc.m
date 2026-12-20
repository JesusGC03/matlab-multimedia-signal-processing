function b = blkproc(a, blk_size, fun, varargin)
%BLKPROC Implementación compatible de procesamiento por bloques de 2D.
%   B = BLKPROC(A, [M N], FUN, ...) aplica la función FUN a cada bloque
%   de tamaño M x N de la matriz A.

m = blk_size(1);
n = blk_size(2);
[rows, cols] = size(a);

if rows == 0 || cols == 0
    b = [];
    return;
end

% Evaluar primer bloque para determinar dimensiones del bloque de salida
first_blk = a(1:min(m, rows), 1:min(n, cols));
res1 = fun(first_blk, varargin{:});
[bm, bn] = size(res1);

out_rows = (rows / m) * bm;
out_cols = (cols / n) * bn;
b = zeros(out_rows, out_cols);

for r = 1:m:rows
    for c = 1:n:cols
        blk = a(r:min(r+m-1, rows), c:min(c+n-1, cols));
        res = fun(blk, varargin{:});
        br = ((r-1)/m)*bm + 1;
        bc = ((c-1)/n)*bn + 1;
        b(br:br+bm-1, bc:bc+bn-1) = res;
    end
end
end

