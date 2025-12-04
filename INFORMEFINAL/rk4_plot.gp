# Script para Runge-Kutta 4
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'rk4_grafico.png'
set title 'Metodo de Runge-Kutta 4: y' = x - y'
set xlabel 'x'
set ylabel 'y(x)'
set grid
set key top left box
set xrange [0.000000:5.000000]
plot 'rk4_solucion.dat' w lp pt 7 ps 0.5 lc rgb '#0066CC' title 'Solucion RK4', \
     x - 1 + 2*exp(-x) w l lw 2 lc rgb '#FF3333' title 'Solucion exacta', \
     'rk4_error.dat' u 1:2 w l lw 1 lc rgb '#00AA00' axes x1y2 title 'Error'

# Configurar segundo eje Y para error
set y2tics
set y2label 'Error absoluto'
