INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg1 BYTE "Enter first number: ",0
msg2 BYTE "Enter second number: ",0
msg3 BYTE "Sum: ",0

num1 DWORD ?
num2 DWORD ?
sum  DWORD ?

.code
main PROC
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov num1, eax

    mov edx, OFFSET msg2
    call WriteString
    call ReadInt
    mov num2, eax

    mov eax, num1
    add eax, num2
    mov sum, eax

    mov edx, OFFSET msg3
    call WriteString
    mov eax, sum
    call WriteInt
    call Crlf

    exit
main ENDP

END main
