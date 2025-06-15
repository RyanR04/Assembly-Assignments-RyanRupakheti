
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 3 Pt 2
;Random number generator game
;6 / 14  / 2025


;Program Overview
;The program has a bunch of promts stored in data and the range and attempt var with their needed values. Aswell as two unknow vals in ranNum and guess.
;The main program starts with calling Randomize the go to start game loop which creates a new number.Go to guess loop whihc takes in input after a prompt
; aswell as increments attempt each time its passed.The CheckNum loop which comapre attempts to 9 to see if 10 attempts are made if so jump to Fail loop. If not 
;Go to input range which cheks if it a number 1-50 in eax,If not tell user and go back to guess.If it is valid go to comp loop.This loop checks if the number in eax is ranNum
; using eax and ebx to comapre and jump to sucess if they equal, jump to to high and tell user so and go back to guess, jumpt to to low and tell user and go back to guess.
;Fail loop triggers when 10 attempts are made. Success and Fail go to Play Again which tells user if they want to play again and reads input into al. If al is Y,y,
; go back to main to replay. If it is N,n then end game and tell user so.



INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib


.data

gPrompt BYTE "Enter a number between 1-50: ",0                                  ;Initial Prompt to guess the number
sPrompt BYTE "You guessed the number congrats!The number was: ",0               ;Prompt for when number is guessed correctly
hPrompt BYTE "TOO HIGH: ",0                                                     ;Prompt when guess is too high
lPrompt BYTE "TO LOW: ",0                                                       ;Prompt when guess is too Low
fPrompt BYTE "You failed to guess the number in 10 trys the number was: ",0     ;Prompt when not guessing the number in 10 tries
pPrompt BYTE "Do you want to play again (Y/n): ",0                              ;Prompt to ask the play to play again
ePrompt BYTE "THE GAME IS OVER",0                                               ;Prompt to tell user game is over

iInput BYTE "THE INPUT IS NOT IN RANGE OF 1-50 OR IT IS NOT A NUMERIC VALUE",0      ;Invalid input prompt when it not in rnage of 1-50 or a numeric value

range DWORD 50          ;The range of the values to randomize
attempts DWORD 0        ;Attempt set to 0 for tries

ranNum DWORD ?          ;Empty variable to store random number
guess DWORD ?           ;Empty var for guess to store user guess


;Start Program

.code
main PROC 

    call Randomize          ;Call randomize function

    
    StartGame:              ;Start the ranodm game loop mainly get the number we want
        


        mov eax,range       ;Set eax value to range
        call RandomRange    ;Call random range whihc takes the eax value and randomizes a number from 0-50
        inc eax             ;Increase eax by 1 so range of value go to 1-50

        mov ranNum,eax      ;Store the random number from eax


        call Crlf           ;Adds gap to output


        GuessA:             ;Loop that just takes in input

            call Crlf                   ;Adds gap to output
            mov edx,OFFSET gPrompt      ;Set edx to gPrompt
            call WriteString            ;Print out gPrompt
            call ReadInt                ;Reads input for int and put in eax
            inc attempts

       CheckNum:                        ;Check Num Loop that checks the input and number
          cmp attempts,9                ;Check attempts to see if it is 9
          jg Fail                       ; When attempts is greater than 9 go to fail loop            


        InputRange:                     ;Loop to check if the input is in range and valid

            mov guess,eax               ;Move guess to eax value from ReadInt
    
             cmp guess,1                ;If it is 1
             jl Invalid                 ;Jump to invalid loop

            cmp guess,50                ;If it is 50
            jg Invalid                  ;Jump to invalid loop

            mov eax,guess               ;Move guess val to eax since we know its valid here
            jmp Comp                    ;Jump to Comp loop

        Invalid:                        ;Invalid loop
            mov edx,OFFSET iInput       ;Set edx to iInput 
            call WriteString            ;Print it out
            jmp GuessA                  ;Go back to guess again

       
        Comp:                               ;Comp loop to check if the number high of low
            
       
            mov ebx,eax                     ;Mov eax val to ebx
            cmp ebx,ranNum                  ;Comapre ebx to ranNum
            je Success                      ; If equal go to Success loop
            jg ToHigh                       ; If equal go to ToHigh loop
            jl ToLow                        ; If equal go to ToLow loop

            Success:                        ;Success loop
                
                mov edx,OFFSET sPrompt      ;Move edx to sPrompt
                call WriteString            ;Print it out
                call WriteDec               ;Write out the number that was random

                jmp PlayAgain               ;Jump to PlayAgain

        

            ToHigh:                         ;To high loop 

                mov edx,OFFSET hPrompt      ;Move edx to hPrompt
                call WriteString            ;Print it out
              

                jmp GuessA                  ;Jump to Guess

            ToLow:                          ;To low loop
                
                mov edx,OFFSET lPrompt      ;Move edx to lPrompt
                call WriteString            ;Print it out
                

                jmp GuessA                  ;Jump to guess


        Fail:                               ;Fail loop

            call Crlf                       ;Print out gap in output

            mov edx,OFFSET fPrompt          ;Move edx to fPrompt
            call WriteString                ;Print it out
            mov eax,ranNum                  ;Move ranNum val in eax
            call WriteDec                   ;Print it out
            jmp PlayAgain                   ;jump to play again

        PlayAgain:                          ;Play again loop

            mov attempts,0                  ;Reset attempts to 0
            
            call Crlf                       ;Prints out gap in output

            mov edx,OFFSET pPrompt          ;Move edx to pPrompt
            call WriteString                ;Print it out
            call ReadChar                   ;Read char, stored in al

            cmp al,'Y'                      ;If Y
            je main                         ;jump to main

            cmp al,'y'                      ;If y
            je main                         ;jump to main

            cmp al,'N'                      ;If N
            je Done                         ;jump to done
            
            cmp al,'n'                      ;If n
            je Done                         ; jump to done

                 
    Done:                                   ;Done loop
        call Crlf                           ;Prints out gap in output

        mov edx,OFFSET ePrompt              ;Move edx to ePrompt
        call WriteString                    ;Print it out

       
 ;End program
    
    INVOKE ExitProcess,0

main ENDP

END main



