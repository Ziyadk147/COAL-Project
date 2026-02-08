INCLUDE Irvine32.inc

.data
boxTop     BYTE "+---------+",0
boxMid     BYTE "|  ",0
boxMidEnd  BYTE "   |",0
boxBot     BYTE "+---------+",0

prompt     BYTE "1 = PUSH   2 = POP   3 = EXIT",0
newline    BYTE 13,10,0

stackCount DWORD 0

.code
main PROC
    call Clrscr

mainMenu:
    call Clrscr
    call DrawStack

    mov edx, OFFSET newline
    call WriteString

    mov edx, OFFSET prompt
    call WriteString
    call Crlf

    call ReadInt

    cmp eax, 1
    je doPush
    cmp eax, 2
    je doPop
    cmp eax, 3
    je exitProgram
    jmp mainMenu

doPush:
    mov eax, stackCount
    inc eax
    push eax            
    inc stackCount
    jmp mainMenu

doPop:
    cmp stackCount, 0
    je mainMenu

    pop eax             
    dec stackCount
    jmp mainMenu


DrawStack PROC
    pushad

    mov ecx, stackCount
    cmp ecx, 0
    je emptyStack

drawLoop:
    mov edx, OFFSET boxTop
    call WriteString
    call Crlf

    mov edx, OFFSET boxMid
    call WriteString

    mov eax, ecx
    call WriteDec

    mov edx, OFFSET boxMidEnd
    call WriteString
    call Crlf

    mov edx, OFFSET boxBot
    call WriteString
    call Crlf

    loop drawLoop
    jmp doneDraw

emptyStack:
    mov edx, OFFSET newline
    call WriteString
    mov edx, OFFSET newline
    call WriteString
    call WriteString

doneDraw:
    popad
    ret
DrawStack ENDP


exitProgram:
    exit
main ENDP

END main
