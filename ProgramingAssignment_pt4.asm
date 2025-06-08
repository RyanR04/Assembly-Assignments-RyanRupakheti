
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 4
;Calculating With Variables
;6 / 7 / 2025

;Program Overview 
; The program will have 4 memeory vairables. An array with an even amount of values.
; An i var that is 0, an incrIndex var with no value and a transferVal with no value.
;Use LENGTHOF and eax while subtarcing by i for the loop indexing. ebx has the SIZEOF array for loop.Use TYPE to get the incrment value.
;Find the array values staring from the front and back with the use of eax to help with indexing. Storing one value for transfer val and using ecx to move to the next elements in the array on the other side. Basically swapinh the values across
; the array and then stoping when done.





.386 ;Being Program
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data


revArray DWORD 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ;Create array in memeroy and fill it in with values


i DWORD 0   ;Create i variable with 0


incrIndex DWORD ?  ;This is the var for the increment in loop


transferVal DWORD ? ;This is the var in memeory to store the transfer val



.code
main PROC


mov eax, LENGTHOF revArray ; Use eax and LENGTHOF to get the length of the aray and subtract it by 1 for loop
sub eax, 1


mov ebx, SIZEOF revArray ;in ebx store the size of the array

mov ecx, TYPE revArray  ;ecx get the type of the array and move that value into incrIndex
mov incrIndex, ecx

mov ecx, 0  ;Now ecx is 0




Reverse: ;Start loop
    cmp i, ebx ;Compare i with ebx
    je Done ; when i and ebx is equal end loop


      mov edx, revArray[eax * 4] ;put array val into the edx register
      mov transferVal, edx ;Store the value into memeory for later

      mov edx, revArray[ecx]  ;Move array other value at end into edx
	    mov revArray[eax * 4], edx ;Store that value into the oppoite side of the array

		  mov edx, transferVal ; Move the transferval into the edx
		  mov revArray[ecx], edx ;Now add this edx value to the other part of the array accessed

		  sub eax, 1  ;Subtract eax by 1
		  add ecx, incrIndex ; add ecx by incrIndex

		  add i, 4 ; increment i by 4
		  sub ebx, incrIndex ; subtract ebx with the value in incrIndex
		  jmp Reverse ; Loop again
Done : ; End Loop





INVOKE ExitProcess, 0 ;End Program

main ENDP

END main
