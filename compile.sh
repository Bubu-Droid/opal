#!/usr/bin/env bash

compile=true
plot=true
move=true

if $compile; then
  # compile source files for step-0
  make sum_JI
  make sum_IJ

  # compile source files for step-1
  make IJP
  make IPJ
  make JIP
  make JPI
  make PIJ
  make PJI

  # compile source files for step-2
  make JI_P_Ger
fi

if $plot; then
  # compile plots for step-0
  python3 benchmark/plot_sum.py results/sum_IJ.txt results/sum_JI.txt --labels "IJ" "JI" --logy -o results/step-0/sum.png

  # compile plots for step-1
  python3 benchmark/plot_gemm.py results/IJP.txt results/IPJ.txt results/JIP.txt results/JPI.txt results/PIJ.txt results/PJI.txt --labels IJP IPJ JIP JPI PIJ PJI -o results/step-1/orderings.png

  # compile plots for step-2
  python3 benchmark/plot_gemm.py results/JPI.txt results/PJI.txt results/JI_P_Ger.txt --labels JPI PJI JI_P_Ger -o results/step-2/ger.png
fi

if $move; then
  # move plots for step-0
  cp results/step-0/sum.png ~/writeups/post-2/static/

  # move plots for step-1
  cp results/step-1/orderings.png ~/writeups/post-2/static/

  # move plots for step-2
  cp results/step-2/ger.png ~/writeups/post-3/static/
fi
