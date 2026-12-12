#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

#define MR 4
#define NR 4
#define KR 4

void Gemm_PJI(int, int, int, double*, int, double*, int, double*, int);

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
  for (int j = 0; j < n; j += NR) {
    int jb = min(n - j, NR);
    for (int i = 0; i < m; i += MR) {
      int ib = min(m - i, MR);
      for (int p = 0; p < k; p += KR) {
        int pb = min(k - p, KR);
        Gemm_PJI(
            ib,
            jb,
            pb,
            &alpha(i, p),
            ldA,
            &beta(p, j),
            ldB,
            &gamma(i, j),
            ldC
        );
      }
    }
  }
}

void Gemm_PJI(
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
  for (int p = 0; p < k; p++) {
    for (int j = 0; j < n; j++) {
      for (int i = 0; i < m; i++) {
        gamma(i, j) += alpha(i, p) * beta(p, j);
      }
    }
  }
}
