; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Practica: 4 U3
; Programa: Validacion de entrada de texto
; Descripcion: este programa solicita un texto al usuario y utiliza un procedimiento para verificar si la entrada está vacia mediante el registro EAX y saltos condicionales, determina que mensaje debe mostrar en pantalla.


INCLUDE Irvine32.inc

.data
    mensajeEntrada  BYTE "Ingrese un texto: ", 0
    entradaValida   BYTE "Entrada no vacia", 0
    entradaInvalida BYTE "Entrada vacia", 0
    buffer          BYTE 100 DUP(0)

.code 
main PROC
    mov edx, OFFSET mensajeEntrada
    call WriteString

    mov edx, OFFSET buffer
    mov ecx, SIZEOF buffer
    call ReadString

    ;transfiere la longitud del texto a ECX para validarla
    mov ecx, eax

    call ValidarNoVacia

    ;evalua el resultado del procedimiento sin cambiar EAX
    test eax, eax
    jz mostrarInvalida

    mov edx, OFFSET entradaValida
    call WriteString
    call Crlf
    jmp fin

mostrarInvalida:
    mov edx, OFFSET entradaInvalida
    call WriteString
    call Crlf

fin:
    exit
main ENDP


ValidarNoVacia PROC

    ;comprueba si la longitud del texto es cero
    cmp ecx, 0
    je esVacia

    mov eax, 1 ;retorna 1 si la entrada es valida
    ret

esVacia:
    mov eax, 0     ;retorna 0 si la entrada esta vacia
    ret

ValidarNoVacia ENDP

END main