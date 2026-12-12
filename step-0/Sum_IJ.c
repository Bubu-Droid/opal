#define alpha(i, j) A[(j) * ldA + (i)]

double Sum(int m, int n, double* A, int ldA) {
  double sum = 0.0;
  for (int i = 0; i < m; i++) {
    for (int j = 0; j < n; j++) {
      sum += alpha(i, j);
    }
  }
  return sum;
}
