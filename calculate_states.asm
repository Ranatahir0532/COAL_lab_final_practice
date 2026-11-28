include irvine32.inc
calculate_states proto,arr:PTR dword,size:dword
.data
arr dword 12, 8, 15, 5, 20, 10
msg1 byte "sum is:",0
msg2 byte "avg is:",0
.code
invoke calculate-states,ADDR arr,lengthof arr
mov edx,offset msg1
call writestring
call writeint
call crlf
mov edx,offset msg2
call writestring
mov eax,ebx
call writeint


exit
main endp
calculate_state proc arr:PTR dword,size:dword
mov esi,arr
mov ecx,size
l1:
   add eax,[esi]
   add esi,4
   loop l1
mov ebx,size
div ebx
ret 
calculate_state endp
end main

