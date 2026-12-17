#define gamma(i, j) C[(j) * ldC + (i)]

#include <immintrin.h>

void Gemm_MRxNRKernel_Packed(
    int k,
    double* MP_A,
    double* MP_B,
    double* C,
    int ldC
) {
  __m256d gamma_0123_0 = _mm256_loadu_pd(&gamma(0, 0));
  __m256d gamma_4567_0 = _mm256_loadu_pd(&gamma(4, 0));
  __m256d gamma_89AB_0 = _mm256_loadu_pd(&gamma(8, 0));
  __m256d gamma_0123_1 = _mm256_loadu_pd(&gamma(0, 1));
  __m256d gamma_4567_1 = _mm256_loadu_pd(&gamma(4, 1));
  __m256d gamma_89AB_1 = _mm256_loadu_pd(&gamma(8, 1));

  __m256d beta_p_j;

  for (int p = 0; p < k; p++) {
    __m256d alpha_0123_p = _mm256_loadu_pd(MP_A);
    __m256d alpha_4567_p = _mm256_loadu_pd(MP_A + 4);
    __m256d alpha_89AB_p = _mm256_loadu_pd(MP_A + 8);

    beta_p_j = _mm256_broadcast_sd(MP_B);
    gamma_0123_0 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_0);
    gamma_4567_0 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_0);
    gamma_89AB_0 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_0);

    beta_p_j = _mm256_broadcast_sd(MP_B + 1);
    gamma_0123_1 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_1);
    gamma_4567_1 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_1);
    gamma_89AB_1 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_1);

    MP_A += 12;
    MP_B += 2;
  }

  _mm256_storeu_pd(&gamma(0, 0), gamma_0123_0);
  _mm256_storeu_pd(&gamma(4, 0), gamma_4567_0);
  _mm256_storeu_pd(&gamma(8, 0), gamma_89AB_0);
  _mm256_storeu_pd(&gamma(0, 1), gamma_0123_1);
  _mm256_storeu_pd(&gamma(4, 1), gamma_4567_1);
  _mm256_storeu_pd(&gamma(8, 1), gamma_89AB_1);
}
