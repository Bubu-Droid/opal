#define alpha(i, j) A[(j) * ldA + (i)]

double Sum(int m, int n, double* A, int ldA) {
  double sum = 0.0;
  for (int j = 0; j < n; j++) {
    for (int i = 0; i < m; i++) {
      sum += alpha(i, j);
    }
  }
  return sum;
}
