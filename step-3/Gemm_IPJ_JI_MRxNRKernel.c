#include <stdio.h>
#include <stdlib.h>

#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

void Gemm_MRxNRKernel(int, double*, int, double*, int, double*, int);

void Gemm_JI_MRxNRKernel(
    int,
    int,
    int,
    double*,
    int,
    double*,
    int,
    double*,
    int
);

#ifndef MC
  #define MC 144
#endif
#ifndef NC
  #define NC 144
#endif
#ifndef KC
  #define KC 144
#endif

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
  if (m % MR != 0 || MC % MR != 0) {
    printf("m and MC must be multiples of MR\n");
    exit(0);
  }
  if (n % NR != 0 || NC % NR != 0) {
    printf("n and NC must be multiples of NR\n");
    exit(0);
  }

  for (int i = 0; i < m; i += MC) {
    int ib = min(MC, m - i);
    for (int p = 0; p < k; p += KC) {
      int pb = min(KC, k - p);
      for (int j = 0; j < n; j += NC) {
        int jb = min(NC, n - j);
        Gemm_JI_MRxNRKernel(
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

void Gemm_JI_MRxNRKernel(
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
  for (int j = 0; j < n; j += NR)
    for (int i = 0; i < m; i += MR)
      Gemm_MRxNRKernel(
          k,
          &alpha(i, 0),
          ldA,
          &beta(0, j),
          ldB,
          &gamma(i, j),
          ldC
      );
}
