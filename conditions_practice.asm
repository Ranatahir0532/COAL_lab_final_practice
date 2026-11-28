include irvine32.inc
.data

.code
main proc
mov ax,45
mov bx,20
cmp ax,bx
je equals_case
jg greater_case
jl less_case
equals_case:
   mov dx,0
   mov cx,2
   div cx
   mov bx,ax
   jmp exit
greater_case:
     sub ax,bx
     jmp exit
less_case:
   add ax,bx
   jmp exit
exit:
    call writeint
    mov bx,ax
    call crlf
    call writeint


exit
main endp


end main

