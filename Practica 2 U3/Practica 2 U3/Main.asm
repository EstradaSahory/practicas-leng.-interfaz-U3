; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Practica: 2 U3
; Programa: Llamadas anidadas a procedimientos
; Descripcion: Este programa muestra cmo un procedimiento puede llamar a otro mediante CALL y regresar mediante RET, utilizando la pila para mantener el orden de ejecucion del programa


INCLUDE Irvine32.inc

.data
    msgMain    BYTE " 1. Estamos en MAIN. Llamando a MetodoPadre", 0
    msgPadre1  BYTE " 2. Entrando a MetodoPadre. Llamando a MetodoHijo", 0
    msgHijo    BYTE " 3. Estamos dentro de MetodoHijo. Ejecutando codigo", 0
    msgPadre2  BYTE " 4. Regresamos a MetodoPadre. Terminando este metodo", 0
    msgFin     BYTE " 5. De vuelta en MAIN. Fin del programa.", 0

.code
main PROC

    mov edx, OFFSET msgMain
    call WriteString
    call Crlf

    ;guarda la dirección de retorno y llama al metodo padre
    call MetodoPadre  

    mov edx, OFFSET msgFin
    call WriteString
    call Crlf

    exit
main ENDP


MetodoPadre PROC


    mov edx, OFFSET msgPadre1
    call WriteString
    call Crlf

    ;llamada anidada es la que agrega otra direccion de retorno a la pila
    call MetodoHijo   

    ;continua la ejecucion despues de finalizar el metodo hijo
    mov edx, OFFSET msgPadre2
    call WriteString
    call Crlf

    ret ;regresa a main

MetodoPadre ENDP


MetodoHijo PROC

    mov edx, OFFSET msgHijo
    call WriteString
    call Crlf

    ret   ;regresa a metodoPadre

MetodoHijo ENDP

END main