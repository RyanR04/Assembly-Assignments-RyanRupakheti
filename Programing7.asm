
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 7
;Precision Converter
;7 / 19 / 2025


;Program Overview
;Prompts user for input as long as you put a dot.SO if you write 12.34 you get values bigger than 1. If not like 123 then the decimal becomes 1.23 and if it does not have 5 bits at the least they are filled with zeros.
;Now print that value out to the console in scientific notation. After that prompt user for precision val.If not 1-4 repeat till done so.
;Then use that val and multiply 1 by powers of 10 for later conversions.Then take the pricesionMult and FIMUL it to the input. The FISTP to convert it to an int.Use FILD to make it and float again
;Then FIDIV precisionMult to get the final output in ST(0) via division and print it out.Then eneter a replay loop if Y/y reapeat N/n stop and if these are not choosen the program stays idle to it is




INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib

.data

intialP BYTE "THIS ROUNDS DECIMAL NUMBERS.PLEASE ENTER A DEICMAL WITH AT LEAST 5 DECIMAL PLACES.THEN ENTER A PRECISION VALUE BETWENN 1 AND 4",0     ;This is the prompt that expalins how the program works
intialP2 BYTE "IF YOU DONT NOT ENTER 5 DECIMAL PLACE VALUES THE REST WILL BE SET WITH ZEROS.aLSO ANY NUMBER GREATER THAN 10 MUST HAVE INPUT LIKE 10.23 NOT 1023 AS THIS WILL BE 1.023",0    ;Explains how input works.


getDec BYTE "Enter a decimal value: ",0                 ;This is prompt to get deicmal input
printDec BYTE "The value you entered is: ",0            ;This is the prompt to repeat what was entered
     
getPrec BYTE "Enter a precision value between 1 and 4: ",0      ;This promp is to get precision value input
prc BYTE "You chose a precision val of: ",0                            ;Tells user which Precison they used 1-4
getPrecERR BYTE "INVALID INPUT. Please choose a value between 1 and 4: ",0    ;Prompt to tell user they put in the wrong value and need to redo it

printPrecDec BYTE "This is the decimal rounded with the precision value: ",0    ;This prompt is used when the precison value is calculated

replayP BYTE "Please choose (Y/y) to replay and (N/n) to stop.IF YOU DO NOT CHOOSE THESE OPTION THIS WILL REPEAT TILL DONE SO: ",0    ;This is the replay Prompt to restart the program


endPro BYTE "YOU HAVE EXITED THE PROGRAM",0     ;This prompt is used when the program ends 


preciVal DWORD ?            ;Store precisionval for loop to get preciMult 
preciMult DWORD ?           ;Store value we multiply int to get precision
convertedInt DWORD ?        ;This sotres the convertedInt value that will become a float again



.code                                           
main PROC                                        ;Start Program
        

    StartPrecCal:                               ;Loop that holds the entire program,used to loop back for replay
        

        ;Explains the rules and get the float val and prints it out


        call Crlf                               ;Print gap output
        call Crlf                               ;Print gap output
        
        mov edx,OFFSET intialP                  ;Set edx to intialP
        call WriteString                        ;Print it out


        call Crlf                               ;Print gap in output

        mov edx,OFFSET intialP2                 ;Set edx to intialP2
        call WriteString                        ;Print it out


        call Crlf                               ;Print gap output
        call Crlf                               ;Print gap output

        mov edx,OFFSET getDec                   ;Set edx to getDec
        call WriteString                        ;Print it out

        call ReadFloat                          ;This reads the float value and sotres it in FPU Stack

        
        mov edx,OFFSET printDec                 ;Set edx to printDec
        call WriteString                        ;Print it out
        call WriteFloat                         ;Print out float value from input

        call Crlf                               ;Print gap output
        call Crlf                               ;Print gap output




        ;This part reads and validates input and tells user what rpecison they chose

        mov edx,OFFSET getPrec                  ;Set edx to getPrec
        call WriteString                        ;Print it out
        call ReadInt                            ;Take in int input and reads and stores it in eax


        CheckPInput:                             ;CheckPInput loop 
            
            cmp eax,1                            ;Compare eax with 1
            je ValidInput                        ;If equal go to ValidInput

            cmp eax,2                            ;Compare eax with 2
            je ValidInput                        ;If equal go to ValidInput

            cmp eax,3                            ;Compare eax with 3
            je ValidInput                        ;If equal go to ValidInput

            cmp eax,4                            ;Compare eax with 4
            je ValidInput                        ;If equal go to ValidInput

            ;By now if it has not jumped to ValidInput it falls into InvalidInput

            InvalidInput:                         ;InvalidInput loop
                
                mov edx,OFFSET getPrecERR         ;Set edx to getPrecERR
                call WriteString                  ;Print it out
                call ReadInt                      ;Take in int input ad store in eax

                jmp CheckPInput                   ;Jump back to CheckPInput
            
        ValidInput:                               ;This will lead to end of CheckPInput

        mov edx,OFFSET prc                        ;Set edx to prc
        call WriteString                          ;Print it out
        call WriteInt                             ;Print out eax which holds the precision val

        
        ;Below will calculate the values with precision
         

        mov preciVal,eax                            ;Mov eax val which is precision val to preciVal
        mov ebx,10                                  ;Mov 10 into ebx
        mov eax,1                                   ;Set eax to 1
        

        mov ecx,0                                   ;Set ecx to 0
        GetPrecisionMult:                           ;GetPrecisionMult loop

            cmp ecx,preciVal                        ;Compare ecx with preciVal
            je GotPrecisionMult                     ;If equal jump to GotPresicionMult

            mul ebx                                 ;Multiply eax with ebx

            inc ecx                                 ;Increment ecx

            jmp GetPrecisionMult                    ;Jump back to GetPrescionMult
          
        GotPrecisionMult:                           ;GotPrecisionMult loop
        mov ecx,0                                   ;Set ecx to 0

        mov preciMult,eax                           ;Mov eax to preciMult
        fimul preciMult                             ;FIMUL used to convert preciMult to float and multiply it with input

        mov eax,0                                   ;Set eax to 0 for later

        fistp convertedInt                          ;FISTP is used to take the value in ST(0) and converting it to an int and sotring it into convertedInt

        fild convertedInt                           ;Now use FILD which takes the recently converted  int to a flot and put is on ST(0)

        fidiv preciMult                             ;Now use FIDIV with preciMult to divide the float to it on pushes to ST(0)


        call Crlf                                   ;Print gap in output


        mov edx,OFFSET printPrecDec                 ;Set edx to printPrecDec
        call WriteString                            ;Print it out
        call WriteFloat                             ;Print it out the new value to precision
 
  
        ;Loop below is for replay functionality

        ReplayLoop:                             ;ReplayLoop
            
            call Crlf                           ;Prints gap in output

            mov edx,OFFSET replayP              ;Set edx to replayP
            call WriteString                    ;Print it out
            call ReadChar                       ;Read char input and store in al

            cmp al,'Y'                          ;Compare al with Y
            je  StartPrecCal                    ;Jump to StartPrecCal

            cmp al,'y'                          ;Compare al with y
            je  StartPrecCal                    ;Jump to StartPrecCal

            cmp al,'N'                          ;Compare al with N
            je EndProgram                       ;Jump to EndProgram

            cmp al,'n'                          ;Compare al with n
            je EndProgram                       ;Jump to EndProgram

            jmp ReplayLoop                      ;If not Y/y or N/n continue till done so

        EndProgram:                             ;EndProgram loop
            
            call Crlf                           ;Print gap in output

            mov edx,OFFSET endPro               ;Set edx to endPro
            call WriteString                    ;Print out the string
                           
    INVOKE ExitProcess,0                         ;End the program
  
main ENDP

END main          
