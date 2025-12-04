# Script para serie de Fourier
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'fourier_grafico.png'
set title 'Serie de Fourier (N = 10 terminos)'
set xlabel 'x'
set ylabel 'f(x)'
set grid
set key top left box
set xrange [0.000000:6.283185]
set yrange [-0.5:4.5]

plot 'fourier_original.dat' w l lw 3 lc rgb '#0066CC' title 'Funcion original', \
     'fourier_serie.dat' w l lw 2 lc rgb '#FF3333' dt 2 title 'Aproximacion Fourier'
