;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 2
;Calculating and Storing 26 Fibonaci Values
;6 / 7 / 2025


;Program Overview
;Create variables for array to store the values.Have varables in memeory to store the fibonaci values from previouse iterations.
;One variable in memory to store the fibonaci values for the next calculation.Then with indexing we use the eax and ecx array to traverse and store the prevouse values
; that we use to get new values.This all occures in a loop that cuts off when i is 25, where eax stores the last 2 sequence values and store the new value.
; Which is added to the array then we incrment ecx and i to do the process again.



.386    ;Start program
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data


arrayFib DWORD 26 DUP(? ) ; Empty array value set to 26 4 bit spaces


prev1 DWORD ? ; Empy prev1 and prev2 to store the fib values from prevouse iterations
prev2 DWORD ?


currentFib DWORD ? ;Store current fib value for array and future calculations


i DWORD 2 ; Create variable i for loop start at 2 since we know values for 0 and 1



.code ;Start program
main PROC


mov eax, 0 ;eax and ecx is 0
mov ecx, 0


mov[arrayFib + ecx * 4], eax ;At array first value is 0

mov prev1, eax ;Store 0 in prev1

inc ecx ;Increment ecx by 1


mov eax, 1 ; Now eax is 1

mov[arrayFib + ecx * 4], eax  ;Add 1 into the array

mov prev2, eax ;Store eax val into prev2

inc ecx ;incrment ecx by 1


loopFib :  ;Loop 
    
	cmp i, 25  ;Compare i with 25
	jg Done    ;End loop when reach 25

	   mov eax, prev1      ;Move eax to prev1
	   add eax, prev2      ;Add it with prev2
	   mov currentFib, eax ;Store new fib value from eax

	   mov[arrayFib + ecx * 4], eax    ;Store the fib value into the array

	  mov eax, prev2                   ; Update eax with prev2
	  mov prev1, eax                   ;Prev1 is eax

	  mov eax, currentFib             ; eax is currentFib
	  mov prev2, eax                  ; eax is prev2


	inc ecx                    ; incremnt ecx by 1
	inc i                      ; inrement i by 1
	jmp loopFib                ;jmp back to restart
Done :                         ;end loop


;End Program
INVOKE ExitProcess, 0  

main ENDP

END main
