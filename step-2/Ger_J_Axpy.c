#define gamma(i, j) C[(j) * ldC + (i)]
#define chi(i) x[(i) * incx]
#define psi(i) y[(i) * incy]

void Axpy(int, double, double*, int, double*, int);

void Ger(
    int m,
    int n,
    double* x,
    int incx,
    double* y,
    int incy,
    double* C,
    int ldC
) {
  for (int j = 0; j < n; j++)
    Axpy(m, psi(j), x, incx, &gamma(0, j), 1);
}
