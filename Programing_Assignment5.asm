
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 4 Pt 2
;Compressing String Input and Letter Count
;6/28/2025


;Program Overview
;For this program have the data section filled with multiple strings just for prompting. And 4 vars to store integer values. I start the program with a prompt the take in integer input.
;If the input does not fit in the range of the unsigned int values it loops till valid input are in for each. Via a loop that compare if it fits in the range.After the input come in.
;I print out my prompts for the options. Based on the options we go to the corespoding loop.The add loop takes input 1 and adds it to input 2 and prints the sum. Subtraction take
; the input 1 into eax and sub tract it with 2 and print out the difference.For multiplication put input 1 in eac, input 2 in ecx and use mul to get the the product and print it.
;For divide input1 in eax and input2 in ecx use cdq to set edx to the extended signed ampunt eax is for remainder. Div eax with ecx and store edx val in storeremainder var then 
;print out quotient then print out remainder by moving the stored val from edx to eax and then print it. All loop follow replay which asks for 6 to restart the program. 5 to end it
;If neither choosen loops till done so.Once done is it tell the user it over and terminates.


INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib


.data

intialP BYTE "THIS IS A CALCULATOR PLEASE INPUT 2 16 BIT SIGNED INTEGERS THEN CHOOSE AN OPTION BELOW",0         ;Vars storing the intial prompt explaining the calculator
eqP BYTE "All calcualtions will follow this equation form: input1+input2 , input1-input2 , input1*input2 , input1/input2 ",0

addP BYTE "(1) Addition",0          ;Var to store the output for the options and replay
subP BYTE "(2) Subtraction",0
mulP BYTE "(3) Multiplication",0
divP BYTE "(4) Division",0
exitP BYTE "(5) Exit",0
restartP BYTE "PRESS (6) IF YOU WANT TO CONTINUE. IF YOU WANT TO QUIT ENTER (5) IF NEITHER OPTION IS CHOOSEN THIS PROMPT WILL CONTINUE TILL IT IS: ",0
getOp BYTE "Enter an option: ",0
optionerr BYTE "INVALID INPUT PLEASE ENTER AN OPTION ABOVE: ",0

inputP1 BYTE "Please enter an integer value up to 16 bits in size (SIGNED ONLY) INPUT 1 (IF THE VALUE IS OUT OF RANGE IT LOOPS TILL VALID): ",0     ;Vars that store prompts to get and validate input
inputP2 BYTE "Please enter an integer value up to 16 bits in size (SIGNED ONLY) INPUT 2 (IF THE VALUE IS OUT OF RNAGE LOOPS TILL VALID): ",0


sumP BYTE "The sum is: ",0                 ;Variables with the string for after the operation output
diffP BYTE "The difference is: ",0
prodP BYTE "The product is: ",0
quoP BYTE "The qoutient is: ",0
remP BYTE "The remainder is: ",0
div0 BYTE "You can not divide a number by 0",0

finalExit BYTE "YOU HAVE EXITED THE PROGRAM",0

optionInput DWORD ?        ;Variables to store input and the remainders of values
intInput1 SDWORD ?
intInput2 SDWORD ?
storeRemainder SDWORD ?


.code                                       ;Start Program
main PROC

      CalculatorStart:                      ;Loop to indicate the start of the Program

        call Crlf                           ;Puts gap in output

        mov edx,OFFSET intialP              ;Set edx to intialP
        call WriteString                    ;Output it out

        call Crlf                           ;Puts gap in output

        mov edx,OFFSET eqP                  ;Set edx to eqP
        call WriteString                    ;Print it out

        call Crlf
        call Crlf

        Input1:                                 ;Get the first input
        
            mov edx,OFFSET inputP1              ;Set edx to inputP     
            call WriteString                    ;Output it out
        
            call ReadInt                        ;Read input
            mov intInput1,eax                   ;Set input val into intInput1

            CheckInput1:                        ;Check if input 1 is in rnage of -32,768 to 32,768
                
                cmp intInput1,32767             ;Compare it to 32,768
                jg Input1                       ;If its greater get the input again

                cmp intInput1,-32768            ;Compare it to -32,768
                jl Input1                       ;If less get input again, if it passese both go to get second input
                
       Input2:                                  ;Get the second input
       
            mov edx,OFFSET inputP2              ;Set edx to inputP2
            call WriteString                    ;Write out string in edx
        
            call ReadInt                        ;Read input
            mov intInput2,eax                   ;Set input val into intInput2
                           
            CheckInput2:                        ;Check input 2                       
                
                  cmp intInput2,32767           ;Compare it to 32,768
                  jg Input2                     ;If its greater get the input again

                  cmp intInput2,-32768          ;Compare it to 32,768        
                  jl Input2                     ;If less get input again, if it passese both continue in program

        ;OUTPUT LINES FOR OPTIONS BELOW

        call Crlf                               ;Prints gap in output
         
        mov edx,OFFSET addP                     ;Set edx to addP
        call WriteString                        ;Print it out

        call Crlf                               ;Prints gap in output

        mov edx,OFFSET subP                     ;Set edx to subP
        call WriteString                        ;Print it out

        call Crlf                               ;Prints gap in output

        mov edx,OFFSET mulP                     ;Set edx,mulP
        call WriteString                        ;Print it out
  
        call Crlf                               ;Prints gap in output

        mov edx,OFFSET divP                     ;Set edx divP
        call WriteString                        ;Print it out

        call Crlf                               ;Prints gap in output
       
        mov edx,OFFSET exitP                    ;Set edx exitP
        call WriteString                        ;Print it out

        call Crlf                               ;Prints gap in output

        mov edx,OFFSET getOp                    ;Set edx getOp
        call WriteString                        ;Print it out
        call ReadInt                            ;Read option

         CheckInput:                            ;Loop check input
       
            mov optionInput,eax                 ;Mov optionInput with eax val

            cmp optionInput,1                   ;If 1
            je AddLoop                          ;If equal go to AddLoop

            cmp optionInput,2                   ;If 2
            je SubLoop                          ;If equal go to Subloop

            cmp optionInput,3                   ;If 3
            je MultLoop                         ;If equal go to MultLoop

            cmp optionInput,4                   ;If 3
            je DivLoop                          ;If equal go to DivLoop

            cmp optionInput,5                   ;If 5
            je Done                             ;If equal go to Done

            jmp InvalidO                        ;Jump to to InvalidO


              InvalidO:                         ;Loop for invalid output
                
                mov edx,OFFSET optionerr        ;Set edx to optionerr
                call WriteString                ;Write it out
                call ReadInt                    ;Read input again
                
                jmp CheckInput                  ;Check it again
              
              AddLoop:                          ;Loop for addition

                mov edx,OFFSET addP             ;Set edx to addP
                call WriteString                ;Write it out


                mov eax,intInput1               ;Set eax to intInput1 value
                add eax,intInput2               ;Add eax with intInput2 value

                call Crlf                       ;Print out gap in output
                mov edx,OFFSET sumP             ;Set edx to sumP
                call WriteString                ;Write out the string
                call WriteInt                   ;Write out the int

                mov eax,0                       ;Set eax to 0
                jmp Replay                      ;Jump to replay

              SubLoop:                          ;Loop to subtraction

                mov edx,OFFSET subP             ;Set edx, to subP
                call WriteString                ;Print it out

                call Crlf                       ;Prints out gap in input

                mov eax,intInput1               ;Set eax with intInput1             
                sub eax,intInput2               ;Sub eax with intInput2

                mov edx,OFFSET diffP            ;Set edx to diffP
                call WriteString                ;Print it out

                call WriteInt                   ;Print out the integer output

                mov eax,0                       ;Set eax to 0
                jmp Replay                      ;Jump to replay

              MultLoop:                         ;Loop for multiplication

                mov edx,OFFSET mulP             ;Set edx to mulP
                call WriteString                ;Print it out
                
                call Crlf                       ;Print out gap in output

                mov eax,intInput1               ;Set eax to intInput1
                mov ecx,intInput2               ;Set ecx to intInput2
                imul ecx                        ;Sign multiply ecx with eax

                mov edx,OFFSET prodP            ;Set edx to prodP
                call WriteString                ;Print it out
                call WriteInt                   ;Print out the product

                mov eax,0                       ;Set eax to 0
                mov ecx,0                       ;Set ecx to 0
                jmp Replay                      ;Jump to replay


                DivLoop:                        ;Divide Loop
                
                    cmp intInput2,0             ;Compare intInput2 with 0
                    je Zero                     ;Jump to zero loop if they equal


                    mov edx,OFFSET divP         ;Set edx to divP
                    call WriteString            ;Print it out
             
                    mov eax,intInput1           ;Move intInput1 to eax
                    mov ecx,intInput2           ;Move intInput2 to ecx
                    cdq                         ;This was needed for this whole secton to work. It sign extends to whatever eax is so it can store the remainder later
                    idiv ecx                    ;Sign divde eax with ecx

                    mov storeRemainder,edx      ;Store the remainder from edx

                    call Crlf                   ;Prints gap in output


                    mov edx,OFFSET quoP         ;Set edx to quoP
                    call WriteString            ;Print it out
                    call WriteInt               ;Print out the int value the quotient

                    call Crlf                   ;Prints gap in output

                    mov eax,storeRemainder      ;Take the stored remeainder and put in eax
                    mov edx,OFFSET remP         ;Set edx to remP
                    call WriteString            ;Print it out
                    call WriteInt               ;Print the remainder out

                    mov eax,0                   ;Set eax to 0
                    mov ecx,0                   ;Set ecx to 0
                    jmp Replay                  ;Jump to replay

                    Zero:                       ;Loop for dividing a number by 0
                        
                        mov edx,OFFSET div0     ;Set edx to div0
                        call WriteString        ;Print out
        
              Replay:                                   ;Replay loop
                
                 call Crlf                              ;Print out gap int output

                 mov edx,OFFSET restartP                ;Set edx to restartP
                 call WriteString                       ;Print it out
                 call ReadInt                           ;Get input and store in eax

                 mov optionInput,eax                    ;Save val in eax into optionInput

                 cmp optionInput,6                      ;If its 6
                 je CalculatorStart                     ;Jump to the begining

                 cmp optionInput,5                      ;If its 5
                 je Done                                ;Jump to Done

                 jmp Replay                             ;If its not a valid option the prompt contnues till it is

              Done:                                     ;Done Loop                       
              
                 call Crlf                              ;Print out gap in output
                 mov edx,OFFSET finalExit               ;Set edx to finalExit
                 call WriteString                       ;Write it out
           
    INVOKE ExitProcess,0                                ;End the program

main ENDP

END main

