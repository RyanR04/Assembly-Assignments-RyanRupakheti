;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 3
;Calculating Array Gaps
;6 / 7 / 2025


;Program Overview
;In this program we create a variable that is array with values in memory.Create a sum var to later store the sum of the gaps in memory.
;Create var i.j, k for loop and array indexing.We use a loop with i to count to 8. Each iteration with the help of j and k and register eax and edx to calcate the difference
; between the gap and then add that vlaue to the sum till the array is looped. Increming i by 1 and j and k by in the process.







.386 ;Begin Porgram
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data


array1 DWORD 0, 2, 5, 9, 10, 15, 17, 23, 25, 25  ;Create array in memory with array


sum DWORD 0 ;Create sum in memeroy to store its value


i DWORD 0 ;Create variables for the loop and indexing in the loop to find values to add into the array
j DWORD 4
k DWORD 0


.code
main PROC

;Start loop
LoopArray1 :
		cmp i, 8		;Compare i to 8
		jg done			; If at 8 end loop

			mov eax, j		;eax is j value
			mov ebx, k		; ebx is k value

			mov edx, array1[eax]	;edx is the current array value at index
			sub edx, array1[ebx]	;subtract edx with the next part of the array value

			add sum, edx		;Now the edx value is added to sum

			add j, 4		;Add j by 4
			add k, 4		; Add k by 4

			inc i	;increment i by 1
			jmp LoopArray1	;jmp back to restart loop
done :	;end loop



INVOKE ExitProcess, 0 ;End Program

main ENDP

END main
