#include <stdio.h>
#include <stdlib.h>

#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#define min(x, y) ((x) < (y) ? x : y)

#ifdef SWEEP_MC_KC
int MC, KC;
#else
  #ifndef MC
    #define MC 144
  #endif
  #ifndef KC
    #define KC 144
  #endif
#endif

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

  for (int p = 0; p < k; p += KC) {
    int pb = min(KC, k - p);
    for (int i = 0; i < m; i += MC) {
      int ib = min(MC, m - i);
      Gemm_JI_MRxNRKernel(
          ib,
          n,
          pb,
          &alpha(i, p),
          ldA,
          &beta(p, 0),
          ldB,
          &gamma(i, 0),
          ldC
      );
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
