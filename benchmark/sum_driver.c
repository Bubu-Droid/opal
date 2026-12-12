#include <stdio.h>
#include <stdlib.h>

double FLA_Clock();
void RandomMatrix(int, int, double*, int);
double Sum(int, int, double*, int);

int main(int argc, char* argv[]) {
  int m, n, ldA, size, first, last, inc, irep, nrepeats;

  double dtime, dtime_best, gbytes, sum;

  double* A;

  printf("%% number of repeats:");
  scanf("%d", &nrepeats);
  printf("%% %d\n", nrepeats);

  printf("%% enter first, last, inc:");
  scanf("%d%d%d", &first, &last, &inc);

  last = (last / inc) * inc;
  first = (first / inc) * inc;
  first = (first == 0 ? inc : first);

  printf("%% %d %d %d \n", first, last, inc);

  printf("data = [\n");
  printf("%%  n       time       GB/s          sum\n");
  for (size = last; size >= first; size -= inc) {
    m = n = size;
    ldA = size;

    gbytes = 8.0 * m * n * 1e-09;

    A = (double*)malloc(ldA * n * sizeof(double));

    RandomMatrix(m, n, A, ldA);

    for (irep = 0; irep < nrepeats; irep++) {
      dtime = FLA_Clock();

      sum = Sum(m, n, A, ldA);

      dtime = FLA_Clock() - dtime;

      if (irep == 0)
        dtime_best = dtime;
      else
        dtime_best = (dtime < dtime_best ? dtime : dtime_best);
    }

    printf(
        " %5d %8.4le %8.4le %.12le\n",
        n,
        dtime_best,
        gbytes / dtime_best,
        sum
    );
    fflush(stdout);

    free(A);
  }
  printf("];\n");

  exit(0);
}
