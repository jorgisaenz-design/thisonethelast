# Script para ecuacion y'' + y = 0
set terminal pngcairo size 800,1000 enhanced font 'Arial,10'
set output 'ypp_grafico.png'

# Configurar multiples graficos
set multiplot layout 2,1
set lmargin 10
set rmargin 5

# Grafico 1: Solucion y(x)
set title 'Solucion: y'' + y = 0'
set xlabel 'x'
set ylabel 'y(x)'
set grid
set key top left box
plot 'ypp_solucion.dat' w l lw 2 lc rgb '#0066CC' title 'Solucion RK4', \
     sin(x) w l lw 2 lc rgb '#FF3333' dt 2 title 'sin(x) (exacta)'

# Grafico 2: Plano de fase
set title 'Plano de fase: y vs y''
set xlabel 'y(x)'
set ylabel 'y'(x)'
set grid
set key off
set size ratio -1
plot 'ypp_fase.dat' w l lw 1.5 lc rgb '#00AA00' title 'Trayectoria'

unset multiplot
