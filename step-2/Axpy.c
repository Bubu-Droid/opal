#define chi(i) x[(i) * incx]
#define psi(i) y[(i) * incy]

void Axpy(int n, double alpha, double* x, int incx, double* y, int incy) {
  for (int i = 0; i < n; i++)
    psi(i) += alpha * chi(i);
}
