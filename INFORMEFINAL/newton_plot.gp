# Script Gnuplot para Newton-Raphson
set terminal pngcairo size 800,600 enhanced font 'Arial,10'
set output 'newton_grafico.png'
set title 'Metodo de Newton-Raphson: f(x) = x^3 - 2x - 5'
set xlabel 'x'
set ylabel 'f(x)'
set grid
set key top left box
set zeroaxis lt -1

plot 'funcion.dat' with lines lw 2 lc rgb 'blue' title 'f(x)', \
     0 with lines lc rgb 'black' notitle, \
     'iteraciones.dat' using 2:3 with points \
        pt 7 ps 1.5 lc rgb 'red' title 'Iteraciones', \
     2.094551, 0 with points pt 9 ps 2 lc rgb 'green' title 'Raiz: 2.094551'
