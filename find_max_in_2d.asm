INCLUDE Irvine32.inc

.data
arr DWORD 10,20,30,
          40,90,60,
          70,80,50

.code
main PROC

    mov esi, 0
    mov ebx, arr[0]

L1:
    mov edi, 0

L2:
    mov eax, esi
    imul eax, 3
    add eax, edi
    imul eax, 4

    mov eax, arr[eax]

    cmp eax, ebx
    jle SKIP

    mov ebx, eax

SKIP:
    inc edi
    cmp edi, 3
    jl L2

    inc esi
    cmp esi, 3
    jl L1

    mov eax, ebx
    call WriteInt

    exit
main ENDP
END main
