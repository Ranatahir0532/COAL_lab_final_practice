include irvine32.inc
.data
intArr SWORD 0, 0, 0, 150, 120, 35, -12, 66, 4, 0
.code
main proc
mov esi,offset intArr
mov ecx,lengthof intArr
l1:
  cmp word ptr[esi],0
  jne found
  add esi,2
  loop l1
 movsx eax,word ptr[esi]
 call writedec


exit
main endp


end main

