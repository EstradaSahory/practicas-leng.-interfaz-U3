; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m.
; Practica: 5 U3
; Programa: Uso de macros para realizar operaciones
; Descripción:este programa utiliza macros para mostrar mensajes en pantalla y realizar la multiplicacion de dos numeros su objetivo es demostrar como reutilizar instrucciones mediante macros que reciben parametros

INCLUDE Irvine32.inc

;macro que recibe una cadena de texto como parametro
MostrarMensaje MACRO texto
    mov edx, OFFSET texto
    call WriteString
    call Crlf
ENDM

;macro que recibe dos factores y almacena su resultado
MULTIPLICAR MACRO factor1, factor2, resultado
    mov al, factor1
    mov bl, factor2


    mul bl   ;multiplica AL por BL y guarda el resultado en AX

    mov resultado, ax
ENDM

.data
    mensajeBienvenida BYTE "Bienvenido al programa", 0
    msgResultado      BYTE "El resultado de la multiplicacion es: ", 0
    MensajeFin        BYTE "Hasta luego", 0

    numA              BYTE 6
    numB              BYTE 7
    res               DW ?

.code
main PROC

    MostrarMensaje mensajeBienvenida

    ;se pasan las variables como parametros de la macro
    MULTIPLICAR numA, numB, res

    mov edx, OFFSET msgResultado
    call WriteString


    ;extiende el resultado a 32 bits para utilizar WriteDec
    movzx eax, res
    call WriteDec
    call Crlf

    MostrarMensaje MensajeFin

    exit                

main ENDP
END main