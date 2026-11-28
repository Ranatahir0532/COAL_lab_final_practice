include irvine32.inc
.data
arr WORD 10, 4, 7, 14, 299, 156, 3, 19, 29, 300, 20
key dword ?
msg1 byte "element found!!",0
msg2 byte "element not found!!",0
.code
main proc
call readint
mov key,eax
mov esi,offset arr
mov ecx,lengthof arr
l1:
  movzx eax,word ptr [esi]
  cmp key,eax
  je found
  add esi,2
  loop l1
  jmp not_found
found:
  mov edx,offset msg1
  call writestring
  jmp exit
not_found:
   mov edx,offset msg2
   call writestring 
   jmp exit
exit:
   exit
main endp
end main

