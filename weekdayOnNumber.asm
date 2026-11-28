INCLUDE Irvine32.inc

.data
mon  BYTE "Monday",0
tues BYTE "Tuesday",0
wed  BYTE "Wednesday",0
thur BYTE "Thursday",0
fri  BYTE "Friday",0
sat  BYTE "Saturday",0
sun  BYTE "Sunday",0

msg BYTE "Invalid day number!",0

.code
main PROC

    call ReadInt

    cmp eax, 1
    je monday

    cmp eax, 2
    je tuesday

    cmp eax, 3
    je wednesday

    cmp eax, 4
    je thursday

    cmp eax, 5
    je friday

    cmp eax, 6
    je saturday

    cmp eax, 7
    je sunday

    jmp invalid

monday:
    mov edx, OFFSET mon
    call WriteString
    jmp finish

tuesday:
    mov edx, OFFSET tues
    call WriteString
    jmp finish

wednesday:
    mov edx, OFFSET wed
    call WriteString
    jmp finish

thursday:
    mov edx, OFFSET thur
    call WriteString
    jmp finish

friday:
    mov edx, OFFSET fri
    call WriteString
    jmp finish

saturday:
    mov edx, OFFSET sat
    call WriteString
    jmp finish

sunday:
    mov edx, OFFSET sun
    call WriteString
    jmp finish

invalid:
    mov edx, OFFSET msg
    call WriteString

finish:
    call Crlf
    exit

main ENDP
END main
