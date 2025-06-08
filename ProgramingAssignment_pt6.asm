
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 1
;Swaping the values next to each other
;6 / 7 / 2025


;Program Overview
; Have memeory vals of swapArray to manipulate. And storeval with nothing for storage later.
;Use eax to find the length of the array  and subtract by 1 for loop ,ecx is also 0.
;Loop starts and compare ecx and eax and when eax is reached end loop. In the loop use ebx to find the one values to swap first and use storeVal to keep it.
;Then move to the next element in the array and store the ebx value. Then have the storeVal value in ebx and put it in the opposite spot.The increment ecx by 2. This coniues till the array is sorted and it end the program.


.386  ;Begin Program
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data

swapArray DWORD 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ;Array with given values

storeVal DWORD ? ;Used to help transfer values later

.code
main PROC

mov eax, LENGTHOF swapArray  ; Use eax to find length of array and subtract by 1 for loop
sub eax, 1

mov ecx, 0 ;Have ecx at 0 for loop


SwapLoop: ;Start the loop
    cmp ecx, eax ;Compare ecx and eax
    jg Done ; Once at eax val end loop

      mov ebx, swapArray[ecx * 4] ; ebx is the array value with ecx for indexing
      mov storeVal, ebx ; store ebx in storeVal

      mov ebx, swapArray[ecx * 4 + 4] ;Then move to next part of array next and store value in ebx
      mov swapArray[ecx * 4], ebx ; store the  new array value from ebx

      mov ebx, storeVal ;ebx is store val
      mov swapArray[ecx * 4 + 4], ebx ; now swap that value in the other spot



      add ecx, 2 ; add ecx with 2 


      jmp SwapLoop ; loop again
Done : ; End loop


INVOKE ExitProcess, 0 ; End Program

main ENDP

END main

