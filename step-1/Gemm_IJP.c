#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

void MyGemm(
    int m,
    int n,
    int k,
    double* A,
    int ldA,
    double* B,
    int ldB,
    double* C,
    int ldC
) {
  for (int i = 0; i < m; i++) {
    for (int j = 0; j < n; j++) {
      for (int p = 0; p < k; p++) {
        gamma(i, j) += alpha(i, p) * beta(p, j);
      }
    }
  }
}
