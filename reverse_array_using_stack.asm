include irvine32.inc
reverse_Arr proto,arr:PTR dword,size:dword
.data
arr dword 12, 8, 15, 5, 20, 10
.code
main proc
invoke reverse_Arr,ADDR arr,lengthof arr
mov esi,offset arr
mov ecx,lengthof arr
l1:
   mov eax,[esi]
   call writeint
   add esi,4
   loop l1

exit
main endp
reverse_Arr proc arr:PTR dword,size:dword
mov esi,arr
mov ecx,size
l2:
   push dword ptr [esi]
   add esi,4
   loop l2
mov esi,arr
mov ecx,size
l3:
   pop dword ptr [esi]
   add esi,4
   loop l3
ret
reverse_Arr endp

end main

