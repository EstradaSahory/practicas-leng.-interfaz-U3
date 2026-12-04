; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Practica: 1 U3
; Programa: Llamada a procedimientos
; Descripción:
; Este programa demuestra el funcionamiento de las instrucciones CALL y RET mediante la ejecución de un procedimiento que muestra un mensaje en pantalla. También permite comprender el uso de la pila y el registro EIP durante las llamadas y los retornos de un procedimiento.


INCLUDE Irvine32.inc

.data
	mensajeInicio BYTE "inicio de programa",0
	mensajeProcedimiento BYTE "Estoy dentro del procedimiento",0
	mensajeFin BYTE "Fin del programa",0

.code
main PROC
	mov edx, OFFSET mensajeInicio
	call WriteString
	call Crlf

	;guardamos direccion de retorno en la pila y pasamos el control al procedimiento mensajeAviso
	
	call mensajeAviso

	;cuando regresa el procedimiento continua desde aqui el programa
	mov eax, 10

	;mismo procedimiento solo que EPI cambia a la direccion de mensajeAviso
	call mensajeAviso 
	mov eax, 20

	mov edx, OFFSET mensajeFin
	call WriteString
	call Crlf

	exit

	main ENDP

	mensajeAviso PROC

	;EDX recibe la direccion de memoria de la cadena para que WriteString acceda a ella
		mov edx, OFFSET mensajeProcedimiento
		call WriteString
		call Crlf

		;recuperamos la direccion de retorno de la pila y continua la instruccion sig. al call
		ret   
		mensajeAviso ENDP

	END main 