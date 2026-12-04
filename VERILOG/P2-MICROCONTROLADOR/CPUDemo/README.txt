Carpeta de ejemplos interactivos para la preparación de la segunda práctica evaluable de Estructura de Computadores. 

Contiene una traza ya elaborada para visualizar en gtkwave:
* cpu_tb.vcd: La traza para visualización en gtkwave ya elaborada para el ejemplo del enunciado
* cpu_tb.gtkw: Fichero de configuración para visualizar los elementos importantes de la traza en el gtkwave 

Se invoca desde línea de comandos como "gtkwave cpu_tb.vcd cpu_tb.gtkw"

Contiene dos ficheros con el contenido inicial de la memoria de programa (progfile.dat) y el banco de registros (regfile.dat).

Contiene también el "ejecutable" para simular el ejemplo codificado en el fichero progfile.dat:
* cpu_tb.vvp: compatible con linux en las salas del Centro de Cálculo (versión 12)

Se invoca desde línea de comandos como "vvp cpu_tb.vvp +n=14", donde n=14 es el número de ciclos que va a simular.