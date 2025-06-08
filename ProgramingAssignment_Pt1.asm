
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 1
;Calculating With Variables
;6 / 7 / 2025

;Program Overview
;This program takes the given variables A and B are added and B and C are added.Then those sums are added togther
; Input the variables and given them values.Also create reuslt and set to 0.
; Use eax register to store and calculate values.So all addition is done by eax as well as storage.Then once A and B are added move to result
;Then use eax for add c and d and subtarct it it get current Result of 10




.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.data


Result DWORD 0  ;Declare variables for porgram all below and give unque values in memory

varA DWORD 20

varB DWORD 30

varC DWORD 20

varD DWORD 20


.code ;Start program below
main PROC


mov eax, varA  ;eax equals varA value

add eax, varB ;add current eax value with  varB value

mov Result, eax ;Move eax value to Result


mov eax, varC ;eax equals varC value

add eax, varD ;add current eax value with  varB value

sub Result, eax ;Subtract eax with Result to get result value


INVOKE ExitProcess, 0  ;End Pregram below

main ENDP

END main
