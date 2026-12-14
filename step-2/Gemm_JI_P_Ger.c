#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

#define MR 4
#define NR 4
#define KR 4

void Gemm_P_Ger(int, int, int, double*, int, double*, int, double*, int);
void Ger(int, int, double*, int, double*, int, double*, int);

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
      Gemm_P_Ger(
          ib,
          jb,
          k,
          &alpha(i, 0),
          ldA,
          &beta(0, j),
          ldB,
          &gamma(i, j),
          ldC
      );
    }
  }
}

void Gemm_P_Ger(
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
  for (int p = 0; p < k; p++)
    Ger(m, n, &alpha(0, p), 1, &beta(p, 0), ldB, C, ldC);
}
