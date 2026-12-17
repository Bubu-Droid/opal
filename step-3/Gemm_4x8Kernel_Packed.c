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
  __m256d gamma_0123_1 = _mm256_loadu_pd(&gamma(0, 1));
  __m256d gamma_0123_2 = _mm256_loadu_pd(&gamma(0, 2));
  __m256d gamma_0123_3 = _mm256_loadu_pd(&gamma(0, 3));
  __m256d gamma_0123_4 = _mm256_loadu_pd(&gamma(0, 4));
  __m256d gamma_0123_5 = _mm256_loadu_pd(&gamma(0, 5));
  __m256d gamma_0123_6 = _mm256_loadu_pd(&gamma(0, 6));
  __m256d gamma_0123_7 = _mm256_loadu_pd(&gamma(0, 7));

  __m256d beta_p_j;

  for (int p = 0; p < k; p++) {
    __m256d alpha_0123_p = _mm256_loadu_pd(MP_A);

    beta_p_j = _mm256_broadcast_sd(MP_B);
    gamma_0123_0 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_0);

    beta_p_j = _mm256_broadcast_sd(MP_B + 1);
    gamma_0123_1 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_1);

    beta_p_j = _mm256_broadcast_sd(MP_B + 2);
    gamma_0123_2 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_2);

    beta_p_j = _mm256_broadcast_sd(MP_B + 3);
    gamma_0123_3 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_3);

    beta_p_j = _mm256_broadcast_sd(MP_B + 4);
    gamma_0123_4 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_4);

    beta_p_j = _mm256_broadcast_sd(MP_B + 5);
    gamma_0123_5 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_5);

    beta_p_j = _mm256_broadcast_sd(MP_B + 6);
    gamma_0123_6 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_6);

    beta_p_j = _mm256_broadcast_sd(MP_B + 7);
    gamma_0123_7 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_7);

    MP_A += 4;
    MP_B += 8;
  }

  _mm256_storeu_pd(&gamma(0, 0), gamma_0123_0);
  _mm256_storeu_pd(&gamma(0, 1), gamma_0123_1);
  _mm256_storeu_pd(&gamma(0, 2), gamma_0123_2);
  _mm256_storeu_pd(&gamma(0, 3), gamma_0123_3);
  _mm256_storeu_pd(&gamma(0, 4), gamma_0123_4);
  _mm256_storeu_pd(&gamma(0, 5), gamma_0123_5);
  _mm256_storeu_pd(&gamma(0, 6), gamma_0123_6);
  _mm256_storeu_pd(&gamma(0, 7), gamma_0123_7);
}
