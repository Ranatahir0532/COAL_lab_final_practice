include irvine32.inc
factor_three proto,arr:PTR dword,arr2:PTR dword,size:dword
.data
arr dword 2,4,6,8,10,12
arr2 dword lengthof arr dup (0)
msg1 byte "original array:",0
msg2 byte "factor by three:",0
.code
main proc
invoke factor_three,ADDR arr,ADDR arr2,lengthof arr
mov esi,offset arr
mov edx,offset msg1
call writestring
mov ecx,lengthof arr
l2:
    mov eax,[esi]
    call writeint
    add esi,4
    loop l2
call crlf
mov edx,offset msg2
call writestring
mov esi,offset arr2
mov ecx,lengthof arr2
l1:
   mov eax,[esi]
   call writeint
   add esi,4
   loop l1
exit
main endp
factor_three proc arr1:PTR dword,arr2:PTR dword,size:dword
mov esi,arr1
mov edi,arr2
mov ecx,lengthof arr1
l3:
  mov eax,3
  mov ebx,[esi]
  mul ebx
  mov [edi],eax
  add esi,4
  add edi,4
  loop l3
ret
factor_three endp

end main

