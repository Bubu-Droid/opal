#!/usr/bin/env bash

make sum_JI
make sum_IJ
python3 benchmark/plot_sum.py results/sum_IJ.txt results/sum_JI.txt --labels "IJ" "JI" --logy -o results/step-0/sum.png
cp results/step-0/sum.png ~/writeups/post-2/static/

make IJP
make IPJ
make JIP
make JPI
make PIJ
make PJI
python3 benchmark/plot_gemm.py results/IJP.txt results/IPJ.txt results/JIP.txt results/JPI.txt results/PIJ.txt results/PJI.txt --labels IJP IPJ JIP JPI PIJ PJI -o results/step-1/orderings.png
cp results/step-1/orderings.png ~/writeups/post-2/static/
