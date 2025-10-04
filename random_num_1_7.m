%% Script números aleatorios ART
% Autor: Ángel Fernández Pérez

function y = random_num_1_7()

% Para generar numeros aleatorios enteros usamos la función randi(). Donde
% rand(k) genera 1 numero aleatorio entero entre 1 y k.

% El rango que queremos cubrir es [1,7], sin embargo solo podemos cubrir el
% rango [1,5] con la funcion que tenemos. 
% Debemos de conservar que la generación de números aleatorios siga siendo
% uniforme.
% Para conseguir el rango que queremos debemos de combinar dos variables
% que generen numeros aleatorios en el rango [1,5], esto nos proporciona un
% total de 25 valores (5x5).
    while true
        q = randi(5); 
        p = randi(5);
    
% Para conseguir que el valor de x pueda tomar los numeros del 1 al 25,
% tenemos que pensar en una matriz 5x5 y pensar una formula para acceder a
% cada uno de los espacios de esa matriz.
% De esta forma, conseguimos combinar las dos variables aleatorias y
% conservamos la uniformidad.
        x = (q - 1)*5 + p;

% Ahora tenemos números del 1 al 25, de esos queremos los número del 1 al 7
% unicamente, sin embargo, podemos utilizar los números del 1 al 21, ya que
% el 21 es el multiplo de 7 más alto del rango obtenido. De esta manera,
% cada valor del rango del 1 al 7, podrá salir 3 veces.

% En un primer momento he pensado en usar el cociente de las operaciones
% x/3 o x/7, pero no tiene sentido hacerlo. He optado por mirar el resto de
% esas operaciones y en x/3 se repite la secuencia en los restos de 1-2-0,
% por otra parte en la operación de x/7 se produce la secuencia de
% 1-2-3-4-5-6-0, por lo que esta secuencia nos puede ser muy útil.
% Para quedarnos con el resto de la división usaremos la función
% mod(dividendo, divisor), y para ajustarlo para que la secuencia que nos
% devuelva sea 1-2-3-4-5-6-7 debemos usar la siguiente formula: 
% y = mod(dividendo - 1, 7) + 1
% Además, a esta orden solo deberá acceder cuando el valor de x sea menor o
% igual a 21.

        if x <= 21
            y = mod(x - 1, 7) + 1;
            return % para que cuando entre en el if pare
        end
    end
end