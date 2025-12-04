# Script para plano de fase
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'sistema_fase.png'
set title 'Plano de fase: x vs y'
set xlabel 'x(t)'
set ylabel 'y(t)'
set grid
set key off
set size ratio -1
set xrange [-1.2:1.2]
set yrange [-1.2:1.2]
plot 'sistema_fase.dat' w l lw 1.5 lc rgb '#00AA00' title 'Trayectoria', \
     cos(t), sin(t) w l lw 1 lc rgb '#000000' dt 2 title 'Circulo exacto'
