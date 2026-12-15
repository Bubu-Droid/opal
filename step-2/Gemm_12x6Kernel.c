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
  __m256d gamma_4567_0 = _mm256_loadu_pd(&gamma(4, 0));
  __m256d gamma_89AB_0 = _mm256_loadu_pd(&gamma(8, 0));
  __m256d gamma_0123_1 = _mm256_loadu_pd(&gamma(0, 1));
  __m256d gamma_4567_1 = _mm256_loadu_pd(&gamma(4, 1));
  __m256d gamma_89AB_1 = _mm256_loadu_pd(&gamma(8, 1));
  __m256d gamma_0123_2 = _mm256_loadu_pd(&gamma(0, 2));
  __m256d gamma_4567_2 = _mm256_loadu_pd(&gamma(4, 2));
  __m256d gamma_89AB_2 = _mm256_loadu_pd(&gamma(8, 2));
  __m256d gamma_0123_3 = _mm256_loadu_pd(&gamma(0, 3));
  __m256d gamma_4567_3 = _mm256_loadu_pd(&gamma(4, 3));
  __m256d gamma_89AB_3 = _mm256_loadu_pd(&gamma(8, 3));
  __m256d gamma_0123_4 = _mm256_loadu_pd(&gamma(0, 4));
  __m256d gamma_4567_4 = _mm256_loadu_pd(&gamma(4, 4));
  __m256d gamma_89AB_4 = _mm256_loadu_pd(&gamma(8, 4));
  __m256d gamma_0123_5 = _mm256_loadu_pd(&gamma(0, 5));
  __m256d gamma_4567_5 = _mm256_loadu_pd(&gamma(4, 5));
  __m256d gamma_89AB_5 = _mm256_loadu_pd(&gamma(8, 5));

  for (int p = 0; p < k; p++) {
    __m256d beta_p_j;

    __m256d alpha_0123_p = _mm256_loadu_pd(&alpha(0, p));
    __m256d alpha_4567_p = _mm256_loadu_pd(&alpha(4, p));
    __m256d alpha_89AB_p = _mm256_loadu_pd(&alpha(8, p));

    beta_p_j = _mm256_broadcast_sd(&beta(p, 0));
    gamma_0123_0 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_0);
    gamma_4567_0 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_0);
    gamma_89AB_0 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_0);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 1));
    gamma_0123_1 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_1);
    gamma_4567_1 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_1);
    gamma_89AB_1 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_1);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 2));
    gamma_0123_2 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_2);
    gamma_4567_2 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_2);
    gamma_89AB_2 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_2);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 3));
    gamma_0123_3 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_3);
    gamma_4567_3 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_3);
    gamma_89AB_3 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_3);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 4));
    gamma_0123_4 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_4);
    gamma_4567_4 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_4);
    gamma_89AB_4 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_4);

    beta_p_j = _mm256_broadcast_sd(&beta(p, 5));
    gamma_0123_5 = _mm256_fmadd_pd(alpha_0123_p, beta_p_j, gamma_0123_5);
    gamma_4567_5 = _mm256_fmadd_pd(alpha_4567_p, beta_p_j, gamma_4567_5);
    gamma_89AB_5 = _mm256_fmadd_pd(alpha_89AB_p, beta_p_j, gamma_89AB_5);
  }

  _mm256_storeu_pd(&gamma(0, 0), gamma_0123_0);
  _mm256_storeu_pd(&gamma(4, 0), gamma_4567_0);
  _mm256_storeu_pd(&gamma(8, 0), gamma_89AB_0);
  _mm256_storeu_pd(&gamma(0, 1), gamma_0123_1);
  _mm256_storeu_pd(&gamma(4, 1), gamma_4567_1);
  _mm256_storeu_pd(&gamma(8, 1), gamma_89AB_1);
  _mm256_storeu_pd(&gamma(0, 2), gamma_0123_2);
  _mm256_storeu_pd(&gamma(4, 2), gamma_4567_2);
  _mm256_storeu_pd(&gamma(8, 2), gamma_89AB_2);
  _mm256_storeu_pd(&gamma(0, 3), gamma_0123_3);
  _mm256_storeu_pd(&gamma(4, 3), gamma_4567_3);
  _mm256_storeu_pd(&gamma(8, 3), gamma_89AB_3);
  _mm256_storeu_pd(&gamma(0, 4), gamma_0123_4);
  _mm256_storeu_pd(&gamma(4, 4), gamma_4567_4);
  _mm256_storeu_pd(&gamma(8, 4), gamma_89AB_4);
  _mm256_storeu_pd(&gamma(0, 5), gamma_0123_5);
  _mm256_storeu_pd(&gamma(4, 5), gamma_4567_5);
  _mm256_storeu_pd(&gamma(8, 5), gamma_89AB_5);
}
