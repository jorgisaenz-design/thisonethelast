# Script para evolucion temporal
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'sistema_temporal.png'
set title 'Evolucion temporal: dx/dt = y, dy/dt = -x'
set xlabel 'Tiempo t'
set ylabel 'x(t), y(t)'
set grid
set key top right box
set xrange [0.000000:10.000000]
plot 'sistema_x.dat' w l lw 2 lc rgb '#0066CC' title 'x(t)', \
     'sistema_y.dat' w l lw 2 lc rgb '#FF3333' title 'y(t)', \
     cos(x) w l lw 1 lc rgb '#0066CC' dt 2 title 'cos(t) (exacta)', \
     -sin(x) w l lw 1 lc rgb '#FF3333' dt 2 title '-sin(t) (exacta)'
