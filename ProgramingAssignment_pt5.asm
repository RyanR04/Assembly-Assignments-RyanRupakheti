
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 5
;Calculating With Variables
;6 / 7 / 2025


;Program Overview
;This prgram has 3 memory variable with the source string we need to copy, target empty string, and i with the value of 0.
;Set esi to beining of source and edi with the target. Use eax for LENGTHOF fo find source and subtract by 1.
;Store the eax val in ecx and start the loop compare i with ecx as long as i is less than ecx keep looping. Use al register and refernce esi and add ecx to find the values needed.
;Then edi and ecx to store it at the end of the string. dsecrease ecx by 1 and loop till done.





.386    ;Begin Program
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data

source BYTE "This is the source string", 0  ;Memory for the source string
target BYTE SIZEOF source DUP('#')    ;Target string with copied string in reverse
i DWORD 0 ; I value with 0



.code
main PROC


mov esi, OFFSET source  ;Use esi register and start at begining
mov edi,OFFSET target  ;Use edi register and start at begining


mov eax,LENGTHOF source ; Use eax to find source length and subtract by 1
sub eax,1

mov ecx,eax  ;Store eax value in ecx


CopyStringRev: ;Start loop
	cmp i,ecx ;Compare i with ecx
	jg Done ;Once we reach ecx value stop


		mov al,[esi + ecx] ; with al register find the end of ecx 
		mov [edi + ecx],al ;Move that to the end of edi

	dec ecx ;Decrease ecx by 1
	jmp CopyStringREv ;Loop again 
Done: ;ENd loop






INVOKE ExitProcess, 0 ;End Program

main ENDP

END main
