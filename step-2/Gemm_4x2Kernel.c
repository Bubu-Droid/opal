#define alpha(i, j) A[(j) * ldA + (i)]
#define beta(i, j) B[(j) * ldB + (i)]
#define gamma(i, j) C[(j) * ldC + (i)]

#include <immintrin.h>

void Gemm_MRxNRKernel(
    int k,
    double* A,
    int ldA,
    double* B,
    int ldB,
    double* C,
    int ldC
) {
  __m256d gamma_0123_0 = _mm256_loadu_pd(&gamma(0, 0));
  __m256d gamma_0123_1 = _mm256_loadu_pd(&gamma(0, 1));

  for (int p = 0; p < k; p++) {
    __m256d beta_p_j;

    __m256d alpha_0123_p = _mm256_loadu_pd(&alpha(0, p));

    beta_p_j = _mm256_broadcast_sd(&beta(p, 0));
    gamma_0123_0 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_0);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 1));
    gamma_0123_1 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_1);
  }

  _mm256_storeu_pd(&gamma(0, 0), gamma_0123_0);
  _mm256_storeu_pd(&gamma(0, 1), gamma_0123_1);
}
