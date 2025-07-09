
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 6
;Binary.Decimal,and HexaDecimcal Calculator (Signed/Unsigned)
;7/8/2025



INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

initialP BYTE "PLEASE ENTER ONE OF THE OPTION BELOW",0                      ;All these vars below store strings for output throughpout the program. I have organized all strings here in the order of when they may enter the program
decP BYTE "(1) Decimal",0
hexP BYTE "(2) Hexadecimal",0
binP BYTE "(3) Binary",0
exitP BYTE "(4) Exit",0
inputMenuP BYTE "Please an option above: ",0
inputMenuerrP BYTE "INVALID INPUT. PLEASE CHOOSE AN OPTION ABOVE: ",0



inputP BYTE "Please enter a Negative/Positive Decimal, Negative/Positive Hexadecimal, Negative/Positive Binary Value: ",0
inputerrP BYTE "INVALID INPUT.Please enter a Negative/Positive Decimal, Negative/Positive Hexadecimal, Negative/Positive Binary Value:  ",0


endPro BYTE "YOU HAVE EXITED THE PROGRAM",0                                ;All these vars above store strings for output throughpout the program. I have organized all strings here in the order of when they may enter the program





.code                                           ;Start Program
main PROC

   Start:                                       ;Loop for begining of thw program

        call Crlf                               ;Print gap in ouput

        mov edx,OFFSET initialP                 ;Set edx to initialP
        call WriteString                        ;Print it out

        call Crlf                               ;Print Gap in ouput

        mov edx,OFFSET decP                     ;Set edx to initialP
        call WriteString                        ;Print it out

        call Crlf                               ;Print Gap in ouput

        mov edx,OFFSET hexP                     ;Set edx to initialP
        call WriteString                        ;Print it out

        call Crlf                               ;Print Gap in ouput

        mov edx,OFFSET binP                     ;Set edx to initialP
        call WriteString                        ;Print it out

        call Crlf                               ;Print Gap in ouput

        mov edx,OFFSET exitP                    ;Set edx to initialP
        call WriteString                        ;Print it out

        call Crlf                               ;Print Gap in ouput


        GetMenuInput:                            ;Loop to get input
        
            mov edx,OFFSET inputMenuP            ;Set edx to inputP
            call WriteString                     ;Print it out
            call ReadInt                         ;Read in int input and store in eax

            CheckMenuValid:                      ;CheckMenuValid loop

                cmp eax,1                        ;Compare with eax
                jl InvalidMenuInput              ;If less jump to InvalidMenuInput loop
                je Decimal                       ;If equal go to Decimal Loop

                cmp eax,2                        ;Compare with eax                    
                je Hexadecimal                   ;If equal jump tp Hexadecimal

                cmp eax,3                        ;Compare with eax
                je Binary                        ;If eqial jump to Binary

                cmp eax,4                        ;Compare with eax
                jg InvalidMenuInput              ;If greater than jump to InvalidMenuInput
                je Done                          ;If equal go to Done

            InvalidMenuInput:                    ;InvalidMenuInput
            
                mov edx,OFFSET inputMenuerrP     ;Set edx to inputMenuerrP
                call WriteString                 ;Print it out
                call ReadInt                     ;Take in int input and store in eax

                jmp CheckMenuValid               ;Jump back to CheckMenuValid

      Decimal:                                   ;Decimal loop

        call Crlf                                ;Print Gap in output
        
        mov edx,OFFSET decP                      ;Set edx to initialP
        call WriteString                         ;Print it out

        call Crlf                                ;Print Gap in output

        jmp Start                                ;Jump to the start
        
        
     Hexadecimal:                                ;Hexadecimal loop

         call Crlf                                ;Print Gap in output
        
         mov edx,OFFSET hexP                     ;Set edx to initialP
         call WriteString                        ;Print it out

         call Crlf                               ;Print Gap in ouyput

         jmp Start                               ;Jump to the start

     
     Binary:                                     ;Binary loop

            call Crlf                             ;Print Gap in output
        
            mov edx,OFFSET binP                  ;Set edx to initialP
            call WriteString                     ;Print it out

            call Crlf                            ;Print Gap in ouput

            jmp Start                            ;Jump to the start

    Done:                                        ;Done flag

        call Crlf                                ;Print Gap in output

        mov edx,OFFSET endPro                    ;Set edx to endPro
        call WriteString                         ;Print it out

        call Crlf                                ;Print Gap in ouput


          
                             
    INVOKE ExitProcess,0                         ;End the program

main ENDP

END main
