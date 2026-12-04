; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Practica: 4 U3
; Programa: Paso de parametros mediante la pila
; Descripcion: este programa demuestra como pasar parámetros a un procedimiento mediante la pila utilizando EBP como punto de referencia para acceder a los valores y multiplicarlos tambien muestra como preservar registros y limpiar la pila

INCLUDE Irvine32.inc

.data

.code
main PROC 

    mov ebx, 10

    ;se envian los parametros al procedimiento mediante la pila
    push 1
    push 2
    call sumarPila

    nop
    exit

main ENDP

sumarPila PROC


    ;establece un punto de referencia dentro de la pila
    push ebp
    mov ebp, esp

    push ebx  ;respalda el valor original de EBX


    ;accede a los parametros enviados desde main y los multiplica

    mov eax, [ebp+8]  ;obtiene el valor 2

    mov ebx, [ebp+12]   ;obtiene el valor 1


    imul eax, ebx   ;multiplica y almacena el resultado en EAX


    ;restaura los valores originales de los registros
    pop ebx
    pop ebp

    ret 8      ;regresa y elimina los 8 bytes de los parametros

sumarPila ENDP

END main