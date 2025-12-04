# Script para derivadas numericas
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'derivadas_grafico.png'
set title 'Derivadas de f(x) = sin(x) + x²'
set xlabel 'x'
set ylabel 'Valor de derivada'
set grid
set key top left box
set xrange [-1.000000:3.000000]
plot 'derivadas.dat' u 1:2 w l lw 2 lc rgb '#0066CC' title 'Primera derivada f''(x)', \
     '' u 1:3 w l lw 2 lc rgb '#FF3333' dt 2 title 'Segunda derivada f''''(x)', \
     1.000000, 2.540302 w p pt 7 ps 2 lc rgb '#00AA00' title 'Punto (x0, 2.540)'
