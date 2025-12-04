# Script para sistema de ecuaciones
set terminal pngcairo size 900,700 enhanced font 'Arial,10'
set output 'sistema_grafico.png'
set title 'Sistema: x^2+y^2=4 y e^x+y=1'
set xlabel 'x'
set ylabel 'y'
set grid
set size ratio -1
set xrange [-3.000000:3.000000]
set yrange [-3.000000:3.000000]
set key box opaque

plot 'sistema_curvas.dat' index 0 w l lw 2 lc rgb '#0066CC' title 'x^2 + y^2 = 4', \
     'sistema_curvas.dat' index 1 w l lw 2 lc rgb '#CC0066' title 'e^x + y = 1', \
     'sistema_trayectoria.dat' w l lw 1.5 lc rgb '#00AA00' title 'Trayectoria Newton', \
     'sistema_trayectoria.dat' w p pt 7 ps 1 lc rgb '#00AA00' notitle, \
     -1.816264, 0.837368 w p pt 9 ps 2 lc rgb '#000000' title 'Solucion: (-1.8163, 0.8374)'
