#define beta(i, j) B[(j) * ldB + (i)]

#define min(x, y) ((x) < (y) ? (x) : (y))

void PackMicroPanelB_KCxNR(int k, int n, double* B, int ldB, double* Btilde) {
  if (n == NR) {
    for (int p = 0; p < k; p++) {
      for (int j = 0; j < NR; j++) {
        *Btilde++ = beta(p, j);
      }
    }
  } else {
    for (int p = 0; p < k; p++) {
      for (int j = 0; j < n; j++) {
        *Btilde++ = beta(p, j);
      }
      for (int j = n; j < NR; j++) {
        *Btilde++ = 0.0;
      }
    }
  }
}

void PackPanelB_KCxNC(int k, int n, double* B, int ldB, double* Btilde) {
  for (int j = 0; j < n; j += NR) {
    int jb = min(NR, n - j);

    PackMicroPanelB_KCxNR(k, jb, &beta(0, j), ldB, Btilde);
    Btilde += k * jb;
  }
}
