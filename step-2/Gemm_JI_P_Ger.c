#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

#define MB 4
#define NB 4
#define KB 4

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
  for (int j = 0; j < n; j += NB) {
    int jb = min(n - j, NB);
    for (int i = 0; i < m; i += MB) {
      int ib = min(m - i, MB);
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
