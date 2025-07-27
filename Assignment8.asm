;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 7
;HangMan Game
;7 / 26 / 2025


;Program Overview
;In the data section we have 10 string bigger than 6 letters and 10 strings with '_' that are the same size.Then we have other data vars for string for output like input and the hangman
;All the other vars are used to store data.The we enter main where the strings to explain the rules are printed out. Then we have a fucntion that gets a random number.
;Then we compare that value to 1-10 based on that it will go to a certain loop. The with the help of functions they get input validate and enter it inot the string.Then check it then rturn bodycount to see if
; invalid vals where enetered or valid and based on whter 6 incorrect lose, correct guess win, and if not solved retry till done so. This is repeated in each loop. The once done we go to Replay
;In replay it clears the guess and wrong letter list. Asks the user for Y/y to replay and N/n to quit





INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

word1 BYTE "WELCOME"                        ;All these data values store the the random strings for the game
word2 BYTE "PYTHON"
word3 BYTE "GALAXY"
word4 BYTE "TYRANNOSAURUS"
word5 BYTE "PARACHUTE"
word6 BYTE "ASTEROID"
word7 BYTE "IGUANA"
word8 BYTE "PHARAOH"
word9 BYTE "HOLOGRAM"
word10 BYTE "OBSIDIAN"


Eword1 BYTE SIZEOF word1 DUP('_'),0      ;These will be the empty guess string for the user thta is the same size as the corresponding word
Eword2 BYTE SIZEOF word2 DUP('_'),0
Eword3 BYTE SIZEOF word3 DUP('_'),0
Eword4 BYTE SIZEOF word4 DUP('_'),0
Eword5 BYTE SIZEOF word5 DUP('_'),0
Eword6 BYTE SIZEOF word6 DUP('_'),0
Eword7 BYTE SIZEOF word7 DUP('_'),0
Eword8 BYTE SIZEOF word8 DUP('_'),0
Eword9 BYTE SIZEOF word9 DUP('_'),0
Eword10 BYTE SIZEOF word10 DUP('_'),0


HeadP BYTE "Head",0                     ;These string are used for the body parts for the man
BodyP BYTE "Body",0
RArm BYTE "Right Arm",0
LArm BYTE "Left Arm",0
RLeg BYTE "Right leg",0
LLeg BYTE "Left leg",0


initialP0 BYTE "THIS IS HANGMAN A RANDOM WORD IS CHOOSEN AND YOU MUST GUESS THE THE LETTERS ONE BY ONE",0                           ;These strings are the series of prompts to explain the the game rules
initialP1 BYTE "IF YOU GUESS THE WRONG LETTER A BODY PART IS WRITTEN IF THE ENTIRE BODY IS WRITTEN THE GAME IS OVER",0
initialP2 BYTE "IF YOU GUESS THE WORD BEFORE THE ENTIRE BODY YOU WIN. ALL WORDS THAT ARE INCORRECT WILL BE DISPLAYED",0


inputP BYTE "Please enter a letter CAPITAL or LOWERCASE: ",0                                                                          ;This string is an input prompt
inputEP BYTE "INVALID INPUT",0                                                                   ;This string is for getting input if prev was invalid



EWordP BYTE "The random word is: ",0                                                                                                  ;String prompt to show the empty guess string
WListP BYTE "The incorrect letters: ",0                                                                                               ;String prompt for incorrect letters list
BListP BYTE "The hangman so far: ",0                                                                                                  ;String prompt for hangman 


CWordP BYTE "CONGRATS YOU GUESS THE WORD: ",0
FWordP BYTE "YOU DID NOT GUESS THE WORD. HERE ARE ALL THE LETTERS YOU INPUTED THAT WHERE WRONG: ",0




replayP BYTE "Please choose (Y/y) to replay and (N/n) to stop.IF YOU DO NOT CHOOSE THESE OPTION THIS WILL REPEAT TILL DONE SO: ",0    ;This is the replay Prompt to restart the program
endPro BYTE "YOU HAVE EXITED THE PROGRAM",0                                                                                           ;This prompt is used when the program ends 



ranNum DWORD ?                      ;Store random number
solved DWORD 0                      ;Will check if something is solved
userInput BYTE ?                    ;Store userinput
enteredVal DWORD 0                  ;Used to see if soemthing is entered to guess string
WList BYTE 6 DUP(' '),0             ;Will store 6 mistakes
bodyPartC DWORD 0                   ;Counter to see which body part is printed


.code                                           
main PROC                                        ;Start Program

    
    StartHangman:                                ;Loop of start of program


        ;THIS PART EXPLAINS THE RULES OF THE GAME


        call Crlf
        call Crlf                                ;Print gap out

        mov edx,OFFSET initialP0                 ;Set edx to initialP0
        call WriteString                         ;Print it out

        call Crlf                                ;Print gap out

        mov edx,OFFSET initialp1                 ;Set edx to initialP0 
        call WriteString                         ;Print it out

        call Crlf                                ;Print gap out

        mov edx,OFFSET initialP2                 ;Set edx to initialP0
        call WriteString                         ;Print it out

        call Crlf                                ;Print gap out
        call Crlf                                ;Print gap out




        ;THIS PART CALL THE RANDOM NUMBER GENRATOR FUNCTION AND RANDOMIZE TO GET ranNUm

        call Randomize                            ;This fucntion reset the seed for the RandomNum fucntions

        call RandomNum                            ;Call the randomNum fucntion to get ranNum val

        


        ;THIS PART SEE WHICH RANDOM WORD WE SET IT TO AND GO TO THE CORRESPONDING LOOP AND DO THE MAIN GAME VIA FUNCTIONS


        cmp ranNum,1                ;Comp ranNum with 1-10 based on that it will go to W(1-10) Loops
        je W1

        cmp ranNum,2
        je W2

        cmp ranNum,3
        je W3

        cmp ranNum,4
        je W4

        cmp ranNum,5
        je W5

        cmp ranNum,6
        je W6

        cmp ranNum,7
        je W7

        cmp ranNum,8
        je W8

        cmp ranNum,9
        je W9

        cmp ranNum,10
        je W10



        W1:                                 ;W1 Loop
            
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword1           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart


           mov edi,OFFSET Eword1            ;Set edi to Eword1
           mov esi,OFFSET word1             ;Set esi to word1
           call PlayGame                    ;Call Playgame

           mov esi,OFFSET Eword1            ;Set esi to Eword1
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Compare the bodyPartC count to 6
           je Lose1                         ;If equal go to Lose1

           cmp solved,1                     ;Compare solved to 1
           je W1                            ;If equal go to W1

           cmp solved,0                     ;Compare solved with 0
           je Winner1                       ;If equal Winner1


           Lose1:                           ;Lose 1 Loop
            
              call Crlf                     ;Print gap out 
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap out

              mov edx,OFFSET FWordP         ;Set edx to FwordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edx,OFFSET Wlist          ;Set edx to Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edi,OFFSET Eword1         ;Set edi to Eword1
              mov esi,OFFSET WList          ;Set esi to WList

              jmp Replay                    ;Jump to Replay


           Winner1:                         ;Winner1 loop
            
              call Crlf                     ;Print gap out
            
              mov edx,OFFSET CWordP         ;Set edx to CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edx,OFFSET Eword1         ;Set edx Eword1
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edi,OFFSET Eword1         ;Set edi to Eword1
              mov esi,OFFSET WList          ;Set esi to WList

              jmp Replay                    ;Jump to Replay


        W2:                                ;W2 Loop 
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword2           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart            ;Call DisplayBodyPart

           mov edi,OFFSET Eword2           ;Set edi to Eword2
           mov esi,OFFSET word2            ;Set esi to word2
           call PlayGame                   ;Call PlayGam

           mov esi,OFFSET Eword2           ;Set esi to Eword2
           call CheckSolved                ;Call CheckSolved


           cmp bodyPartC,6                  ;Comapre body part count to 6
           je Lose2                         ;If equal Lose2

           cmp solved,1                     ;Compare solved 1
           je W2                            ;If equal W2

           cmp solved,0                     ;Comp solved 0
           je Winner2                       ;If equal Winner2


           Lose2:                           ;Lose2 loop
               
              call Crlf                     ;Print gap out
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap out

              mov edx,OFFSET FWordP         ;Set edx FWodP
              call WriteString              ;Prnt it out

              call Crlf                     ;Print gap out

              mov edx,OFFSET Wlist          ;Set edx to Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edi,OFFSET Eword2         ;Set edi Eword2
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay

           Winner2:                         ;Winner2 loop
                
               call Crlf                    ;Print gap out

               mov edx,OFFSET CWordP        ;Set edx CWordP
               call WriteString             ;Print it out

               call Crlf                    ;Print gap out

               mov edx,OFFSET Eword2        ;Set edx Eword2
               call WriteString             ;Print it out

               call Crlf                    ;Print gap out

               mov edi,OFFSET Eword2         ;Set edi to Eword2
               mov esi,OFFSET WList          ;Set esi to WList

               jmp Replay                   ;Jump to Replay

 

        W3:                                 ;W3 loop
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword3           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart            ;Call DisplayBodyPart

           mov edi,OFFSET Eword3            ;Set edi to Eword3
           mov esi,OFFSET word3             ;Set esi to word3
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword3            ;Set esi Eword3
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC with 6
           je Lose3                         ;If equal Lose3

           cmp solved,1                     ;Comp solved 1
           je W3                            ;If equal W3

           cmp solved,0                     ;Comp solved 0
           je Winner3                       ;If equal Winner3


           Lose3:                           ;Lose3 Loop
              
              call Crlf                     ;Print gap out
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap out

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edx,OFFSET Wlist          ;Set edx Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edi,OFFSET Eword3         ;Set edi Eword3
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


           Winner3:                         ;Winner3 Loop
            
              call Crlf                     ;Print gap out

              mov edx,OFFSET CWordP         ;Set edx to CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edx,OFFSET Eword3         ;Set edx Eword3
              call WriteString              ;Print it out

              call Crlf                     ;Print gap out

              mov edi,OFFSET Eword3         ;Set edi Eword3
              mov esi,OFFSET WList          ;Set edi WList

              jmp Replay                    ;Jump Replay

   
       


        W4:
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword4           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword4            ;Set edi Eword4
           mov esi,OFFSET word4             ;Set esi word4
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword4            ;Set esi Eword4
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC 6
           je Lose4                         ;If equal Lose4

           cmp solved,1                     ;Comp solved 1
           je W4                            ;If equal W4

           cmp solved,0                     ;Comp solved 0
           je Winner4                       ;If equal Winner4


           Lose4:                           ;Lose4

              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Call Crlf

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print it out

              mov edx,OFFSET Wlist          ;Set edx Wlist
              call WriteString              ;print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword4         ;Set edi to Eword4
              mov esi,OFFSET WList          ;Set esi to WList

              jmp Replay                    ;Jump replay

           Winner4:                         ;Winner4
              
                
              call Crlf                     ;Print gap

              mov edx,OFFSET CWordP         ;Set edx CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Eword4         ;Set edx Eword4
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword4         ;Set edi Eword4
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


        W5:                                ;W5
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword5           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword5            ;Set edi Eword5
           mov esi,OFFSET word5             ;Set esi word5
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword5            ;Set esi Eword5
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC with 6
           je Lose5                         ;If equal Lose5


           cmp solved,1                     ;Comp solved with 1
           je W5                            ;If equal W5

           cmp solved,0                     ;Comp solved 0
           je Winner5                       ;If euqal Winner5

           Lose5:                           ;Lose5
              
              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword5         ;Set edi to Eword5
              mov esi,OFFSET WList          ;Set esi to WList

              jmp Replay                    ;Jump Replay


           Winner5:                         ;Winner5
             
             call Crlf                      ;Print gap

             mov edx,OFFSET CWordP          ;Set edx CWordP
             call WriteString               ;Print it out

             call Crlf                      ;Print gap

             mov edx,OFFSET Eword5          ;Set edx Eword5
             call WriteString               ;Print it out

             call Crlf                      ;Print gap

             mov edi,OFFSET Eword5          ;Set edi Eword5
             mov esi,OFFSET WList           ;Set esi WList

             jmp Replay                     ;Jump Replay


        W6:                                 ;W6
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword6           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword6            ;Set edi Eword6
           mov esi,OFFSET word6             ;Set esi word6
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword6            ;Set esi Eword6
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPatC to 6
           je Lose6                         ;If equal Lose6

           cmp solved,1                     ;Comp solved to 1
           je W6                            ;If equal W6

           cmp solved,0                     ;Comp solved 0
           je Winner6                       ;If equal Winner6

           Lose6:                           ;Lose6
              
              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx to Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword6         ;Set edi Eword6
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


           Winner6:                         ;Winner6
                
              call Crlf                     ;Print Gap

              mov edx,OFFSET CWordP         ;Set edx to CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print Gap

              mov edx,OFFSET Eword6         ;Set edx Eword6
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword6         ;Set edi to Eword6
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump tpo Replay


        W7:                                 ;W7
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword7           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword7            ;Set edi Eword7
           mov esi,OFFSET word7             ;Set esi word7
           call PlayGame                    ;Call PlayGam

           mov esi,OFFSET Eword7            ;Set esi Eword7
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Cmp bodyPartC with 6
           je Lose7                         ;If equal Lose7

           cmp solved,1                     ;Comp solved 1
           je W7                            ;If equal W7

           cmp solved,0                     ;Comp solved 0
           je Winner7                       ;If equal Winner7

           Lose7:                           ;Lose7
              
               call Crlf                    ;print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx WList
              call WriteString              ;print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword7         ;Set edi Eword7
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump replay


           Winner7:                         ;Winner7
                
              call Crlf                     ;Print gap

              mov edx,OFFSET CWordP         ;Set edx CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Eword7         ;Set edx Eword7
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword7         ;Set edi Eword7
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay

        W8:                                 ;W8
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword8           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart            ;Call DisplayBodyPart

           mov edi,OFFSET Eword8            ;Set edi to Eword8
           mov esi,OFFSET word8             ;Set esi word8
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword8            ;Set esi Eword8
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC with 6
           je Lose8                         ;If equal Lose8

           cmp solved,1                     ;Comp solved 1
           je W8                            ;Equal W8

           cmp solved,0                     ;Comp solved 0
           je Winner8                       ;Equal Winner8

           Lose8:                           ;Lose8
              
              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx WList
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword8         ;Set edi Eword8
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


           Winner8:                         ;Winner8
                
              call Crlf                     ;Print Gap

              mov edx,OFFSET CWordP         ;Set edx CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Eword8         ;Set edx Eword8
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword8         ;Set edi Eword8
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


        W9:                                 ;W9
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword9           ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword9            ;Set edi Eword9
           mov esi,OFFSET word9             ;Set esi word9
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword9            ;Set esi Eword9
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC with 6
           je Lose9                         ;If equal Lose9

           cmp solved,1                     ;Comp solved 1
           je W9                            ;If equal W9

           cmp solved,0                     ;Comp solved 0
           je Winner9                       ;If equal Winner9


           Lose9:                           ;Lose9

              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword9         ;Set edi Eword9
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump replay


           Winner9:                         ;Winner9
               
              call Crlf                     ;Print gap

              mov edx,OFFSET CWordP         ;Set edx CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Eword9          ;Set edx Eword9
              call WriteString              ;Print it out

              call Crlf                     ;Print Gap

              mov edi,OFFSET Eword9         ;Set edi Eword9
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump replay

        W10:                                ;W10
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword10          ;Set edx to Eword1
           call DisplayGuessString         ;Call DisplayGuessString

           call DisplayBodyPart             ;Call DisplayBodyPart

           mov edi,OFFSET Eword10           ;Set edi Eword10
           mov esi,OFFSET word10            ;Set esi word10
           call PlayGame                    ;Call PlayGame

           mov esi,OFFSET Eword10           ;Set esi to Eword10
           call CheckSolved                 ;Call CheckSolved

           cmp bodyPartC,6                  ;Comp bodyPartC by 6
           je Lose10                        ;If equal Lose10

           cmp solved,1                     ;Comp solved 1
           je W10                           ;If euqal W10

           cmp solved,0                     ;Comp solved 0
           je Winner10                      ;If equal Winner10

           Lose10:                          ;Lose10
              
              call Crlf                     ;Print gap
                
              call DisplayBodyPart          ;Call DisplayBodyPart
            
              call Crlf                     ;Print gap

              mov edx,OFFSET FWordP         ;Set edx FWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Wlist          ;Set edx Wlist
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword10        ;Set edi Eword10
              mov esi,OFFSET WList          ;Set esi WList

              jmp Replay                    ;Jump Replay


           Winner10:                        ;Winner10
                
              call Crlf                     ;Print gap

              mov edx,OFFSET CWordP         ;Set edx CWordP
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edx,OFFSET Eword10        ;Set eedx Eword10
              call WriteString              ;Print it out

              call Crlf                     ;Print gap

              mov edi,OFFSET Eword10        ;Set edi Eword10
              mov esi,OFFSET WList          ;Set esi to WList

              jmp Replay                    ;Jump Replay


                
       
       ;THIS PART OF THE PROGRAM THAT DOES REPLAY OR END THE PROGRAM

        Replay:                                 ;Replay Loop


            call ClearGuessandWList             ;Call ClearGuessandWList

            mov bodyPartC,0                     ;Set bodyPartC with 0
            mov solved,2                        ;Set solved to 2
        
            call Crlf                           ;Prints gap in output

            mov edx,OFFSET replayP              ;Set edx to replayP
            call WriteString                    ;Print it out
            call ReadChar                       ;Read char input and store in al

            cmp al,'Y'                          ;Compare al with Y
            je  StartHangman                    ;Jump to StartHangman

            cmp al,'y'                          ;Compare al with y
            je  StartHangman                  ;Jump to StartHangman

            cmp al,'N'                          ;Compare al with N
            je DonePro                          ;Jump to DonePro

            cmp al,'n'                          ;Compare al with n
            je DonePro                          ;Jump to DonePro

            jmp Replay                      ;If not Y/y or N/n continue till done so


        DonePro:                                ;DonePro Loop
            
            call Crlf                           ;Print gap in output

            mov edx,OFFSET endPro               ;Set edx to endPro
            call WriteString                    ;Print out the string





  
    INVOKE ExitProcess,0                         ;End the program


    
    ;FUNCTION TO GET A RANDOM NUMBER FROM 1-10

    RandomNum PROC                      ;Start RandomNum       
        
        push eax                        ;Push eax

            mov eax,10                      ;Set eax to 10
            call RandomRange                ;Call RandomRange to get a val 0-9
            inc eax                         ;Inc eax by 1 to get a val 1-10

            mov ranNum,eax                  ;Move eax val to ranNum

        pop eax                         ;Pop eax

        ret                             ;Return

    RandomNum ENDP                      ;End RanomNum



    ;FUNCTIOn JUST TO PRINT OUT THE CURRENT STRING WITH VALID GUESSS

    DisplayGuessString PROC                     ;Start DisplayGuessingString
     
                call Crlf                       ;Print gap out

                call WriteString                ;Print out the current word since we set edx to it beofre calling the fucntion

                call Crlf                       ;Print gap out
       
                ret                              ;Return

    DisplayGuessString ENDP                     ;End DisplayGuessingString              





    ;THIS FUNCTION IS USED TO TELL USER THE STATE OF THE MAN

    DisplayBodyPart PROC                ;Start DisplayBodyPart
        
        push edx                        ;Push edx
            
            cmp bodyPartC,0             ;Comp bodyPartC to 0
            je NoPart                   ;If equal No part

            Head:                       ;Head
                
                mov edx,OFFSET HeadP    ;Set edx HeadP
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,1         ;Comp bodyPartC with 1
                je NoPart               ;If equal NoPart


            Body:                       ;Body
                
                mov edx,OFFSET BodyP    ;Set edx to BodyP
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,2         ;Comp bodyPartC to 2
                je NoPart               ;If equal NoPart

            RightArm:                   ;RightArm
                
                mov edx,OFFSET RArm     ;Set edx RArm
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,3         ;Comp bodyPartC with 3
                je NoPart               ;If equal NoPart

            LeftArm:                    ;LeftArm
                
                mov edx,OFFSET LArm     ;Set edx LArm
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,4         ;Compare bodyPartC to 4
                je NoPart               ;If equal NoPart

            RightLeg:                   ;RightLeg
                
                mov edx,OFFSET RLeg     ;Set edx RLeg
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,5         ;Compare bodyPartC to 5
                je NoPart               ;If equal NoPart

            LeftLeg:                    ;LeftLeg
                
                mov edx,OFFSET Lleg     ;Set edx to Lleg
                call WriteString        ;Print it out

                call Crlf               ;Print gap out

                cmp bodyPartC,6         ;Comp bodyPartC to 6
                je NoPart               ;If equal no part
            

           NoPart:                      ;NoPart

         pop edx                        ;Pop edx

         ret                            ;Return

    DisplayBodyPart ENDP                ;End of DisplayBodyPart





    ;THIS FUNCTION GETS INPUT AND FILL IN GUESS STRING

     PlayGame PROC                              ;Start PlayGam
        
        push ecx                                ;Push all needed regsiters
        push esi                                
        push edi
        push eax
        push edx


            GetInput:                           ;GetInput

            call Crlf                           ;Print gap out

            ;This part gets input
            
            mov edx,OFFSET inputP               ;Set edx inputP
            call WriteString                    ;Print it out
            call ReadChar                       ;Het input into al


            ;This part validates input

            CheckInput:                         ;CheckInput Loop      

                cmp al,65                       ;Comp al to 65
                jl InvalidInput                 ;If less InvalidInput

                cmp al,122                      ;Comp al to 122
                jg InvalidInput                 ;If less Invalid Input

                ValidateInput:                  ;Validate Input
                
                    cmp al,90                   ;Comp al to 90
                    jle FindLetter              ;If less than or equal FindLetter

                    cmp al,97                   ;Comp al to 97
                    jge ConvertUpper            ;If greater than equal to ConvertUpper

                    jmp InvalidInput            ;If not i needed rnages jump to InvalidInput

                    ConvertUpper:               ;ConvertUppper loop
                    
                        sub al,32               ;Sub al by 32 for upper
                        jmp FindLetter          ;Jump to FindLetter

                    InvalidInput:               ;InvalidInput loop
                        
                        call Crlf               ;Print gap out

                        mov edx,OFFSET inputEP  ;Set edx to inputEp
                        call WriteString        ;Print it out
                        

                        jmp GetInput        ;Jump to CheckInput
                    
               FindLetter:                      ;FindLetter Loop

               mov userInput,al                 ;Mov al val in userInput
               call WriteChar                   ;Write out the al val
               mov enteredVal,0                 ;Set enteredVal to 0

               CompareString:                   ;CompareString
                    mov al,[edi]                ;Set al to edi val
                    cmp al,0                    ;If 0
                    je EndComp                  ;Jump EndComp


                    mov al,userInput            ;Set al val to userInput
                    cmp al,[esi]                ;Comp al with [esi]
                    jne IncComp                 ;If not euqal IncComp
                                         

                    mov [edi],al                ;If fall through then enter al into [edi]
                    inc enteredVal              ;Inc enteredVal
                                             
                    IncComp:                    ;IncComp
                                 
                        inc esi                 ;Inc esi
                        inc edi                 ;Inc edi

                        jmp CompareString        ;Jump ComapreString
                        
                EndComp:                         ;EndComp


                cmp enteredVal,0                 ;Comp enteredVal to 0
                jg DoneW                         ;If greater DoneW
                
                mov ecx,0                        ;Mov ecx to 0
                AddWrong:                        ;AddWrong
                   cmp ecx,6                     ;Cmp ex with 6
                   jg DoneW                      ;If greater DoneW

                   mov al,WList[ecx]             ;Set al to WList val

                   cmp al,' '                    ;Comp to gap
                   je AddVal                     ;If equal AddVal
                   jne IncW                      ;Not equal IncW

                   AddVal:                       ;AddVal
                     mov al,userInput            ;Set al to userInput
                     mov Wlist[ecx],al           ;Mov input into Wlist 

                     inc bodyPartC               ;Inc bodyPartC
                     jmp DoneW                   ;Jump DoneW

                    IncW:                        ;IncW
                       
                        inc ecx                  ;Inc ecx
                        jmp AddWrong             ;Jump AddWrong

                DoneW:                           ;DoneW



        pop ecx         ;Pop needed registers
        pop esi
        pop edi
        pop eax
        pop edx

  
        ret              ;Return


     PlayGame ENDP      ;End PlayGam








     ;THIS FUCNTIONS CHECK TO SEE IF WORD IS SOLVED 

     CheckSolved PROC               ;CheckSolved Start
        
        push esi                    ;Push esi
            
            mov solved,0            ;Set solved to 0

            CheckLoop:              ;CheckLoop
                
                mov al,[edi]        ;Set al to [edi] val
                cmp al,0            ;Cmp al to 0
                je DC               ;If equal DC

                cmp al,'_'          ;Cmp al with '_'
                jne IncCH           ;Not equal IncCH


                NoWin:              ;NoWine
                    mov solved,1    ;Mov solved to 1
                    jmp DC          ;Jump DC

                IncCH:              ;IncCH
                    
                    inc edi         ;Inc edi
                    jmp CheckLoop   ;Jmp CheckLoop
        

            DC:             ;DC

        pop esi             ;Pop esi

        ret                 ;Return

     CheckSolved ENDP           ;End CheckSolved





     ;FUCNTION TO CLEAR THE GUESS AND WLIST STRING FOR REPLAYS

     ClearGuessandWList PROC            ;Start ClearGuessandWList
        
        push edi                        ;Push needed registers
        push esi

            ClearLoop1:                 ;ClearLoop1     
                mov al,[esi]            ;Set al to [esi]
                cmp al,0                ;Comp al with 0
                je DoneCL1              ;If equal DoneCl1

                mov al,' '              ;Set al to ' '
                mov [esi],al            ;Mov al to [esi]

                inc esi                 ;Inc esi
                jmp ClearLoop1          ;Jmp ClearLoop1
            DoneCL1:                    ;DoneCl1


            ClearLoop2:                 ;ClearLoop2
                mov al,[edi]            ;Mov al with [edi]
                cmp al,0                ;Comp al to 0
                je DoneCL2              ;If euqal DoneCL2

                mov al,'_'              ;Set al to ' '
                mov [edi],al            ;Mov al to [edi]

                inc edi                 ;Inc edi
                jmp ClearLoop2          ;Jmp ClearLoop2
            DoneCL2:                    ;DoneCL2



        pop edi                         ;Pop needed registers
        pop esi

        ret                             ;Return


     ClearGuessandWList ENDP            ;End ClearGuessandWList

     

main ENDP

END main          
