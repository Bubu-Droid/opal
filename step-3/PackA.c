#define alpha(i, j) A[(j) * ldA + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

void PackMicroPanelA_MRxKC(int m, int k, double* A, int ldA, double* Atilde) {
  if (m == MR) {
    for (int p = 0; p < k; p++) {
      for (int i = 0; i < MR; i++) {
        *Atilde++ = alpha(i, p);
      }
    }
  } else {
    for (int p = 0; p < k; p++) {
      for (int i = 0; i < m; i++) {
        *Atilde++ = alpha(i, p);
      }
      for (int i = m; i < MR; i++) {
        *Atilde++ = 0.0;
      }
    }
  }
}

void PackBlockA_MCxKC(int m, int k, double* A, int ldA, double* Atilde) {
  for (int i = 0; i < m; i += MR) {
    int ib = min(MR, m - i);

    PackMicroPanelA_MRxKC(ib, k, &alpha(i, 0), ldA, Atilde);
    Atilde += ib * k;
  }
}
