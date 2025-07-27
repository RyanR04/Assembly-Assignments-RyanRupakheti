;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 7
;HangMan Game
;7 / 19 / 2025






INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

word1 BYTE "WELCOME"
word2 BYTE "PYTHON"
word3 BYTE "GALAXY"
word4 BYTE "TYRANNOSAURUS"
word5 BYTE "PARACHUTE"
word6 BYTE "ASTEROID"
word7 BYTE "IGUANA"
word8 BYTE "PHARAOH"
word9 BYTE "HOLOGRAM"
word10 BYTE "OBSIDIAN"


Eword1 BYTE SIZEOF word1 DUP('_'),0
Eword2 BYTE SIZEOF word2 DUP('_'),0
Eword3 BYTE SIZEOF word3 DUP('_'),0
Eword4 BYTE SIZEOF word4 DUP('_'),0
Eword5 BYTE SIZEOF word5 DUP('_'),0
Eword6 BYTE SIZEOF word6 DUP('_'),0
Eword7 BYTE SIZEOF word7 DUP('_'),0
Eword8 BYTE SIZEOF word8 DUP('_'),0
Eword9 BYTE SIZEOF word9 DUP('_'),0
Eword10 BYTE SIZEOF word10 DUP('_'),0


HeadP BYTE "Head",0
BodyP BYTE "Body",0
RArm BYTE "Right Arm",0
LArm BYTE "Left Arm",0
RLeg BYTE "Right leg",0
LLeg BYTE "Left leg",0


initialP0 BYTE "THIS IS HANGMAN A RANDOM WORD IS CHOOSEN AND YOU MUST GUESS THE THE LETTERS ONE BY ONE",0                           ;These strings are the series of prompts to explain the the game rules
initialP1 BYTE "IF YOU GUESS THE WRONG LETTER A BODY PART IS WRITTEN IF THE ENTIRE BODY IS WRITTEN THE GAME IS OVER",0
initialP2 BYTE "IF YOU GUESS THE WORD BEFORE THE ENTIRE BODY YOU WIN. ALL WORDS THAT ARE INCORRECT WILL BE DISPLAYED",0


inputP BYTE "Please enter a letter CAPITAL or LOWERCASE: ",0                                                                          ;This string is an input prompt
inputEP BYTE "INVALID INPUT CHOOSE A LETTER A-Z LOWER OR UPPER: ",0                                                                   ;This string is for getting input if prev was invalid



EWordP BYTE "The random word is: ",0                                                                                                  ;String prompt to show the empty guess string
WListP BYTE "The incorrect letters: ",0                                                                                               ;String prompt for incorrect letters list
BListP BYTE "The hangman so far: ",0                                                                                                  ;String prompt for hangman 




replayP BYTE "Please choose (Y/y) to replay and (N/n) to stop.IF YOU DO NOT CHOOSE THESE OPTION THIS WILL REPEAT TILL DONE SO: ",0    ;This is the replay Prompt to restart the program
endPro BYTE "YOU HAVE EXITED THE PROGRAM",0                                                                                           ;This prompt is used when the program ends 



ranNum DWORD ?
solved DWORD 0
userInput BYTE ?
isDone DWORD 0
WList BYTE 6 DUP('#'),0
bodyPartC DWORD 0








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











        mov eax,ranNum                            ;REMOVE THIS WHEN DONE           
        call WriteInt                             ;REMOVE THIS WHEN DONE












        ;THIS PART SEE WHICH RANDOM WORD WE SET IT TO AND GO TO THE CORRESPONDING LOOP AND DO THE MAIN GAME VIA FUNCTIONS

        cmp ranNum,1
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

        W1:                                ;W1 Loop
            
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword1            ;Set edx to Eword1
           call  DisplayUpdatedG            ;Call DisplayUpdatedG

           call DisplayBodyPart

           
           mov edi,OFFSET Eword1
           mov esi,OFFSET word1
           call PlayGame

           

 
        W2:
            
             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword2           ;Set edx to Eword2
           call  DisplayUpdatedG           ;Call DisplayUpdatedG


           call DisplayBodyPart
           
           mov edi,OFFSET Eword2
           mov esi,OFFSET word2
           call PlayGame

            call CheckSolved

            cmp solved,0
            je Win1
            



         
            


           

        W3:

             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword3           ;Set edx to Eword3    
           call  DisplayUpdatedG           ;Call DisplayUpdatedG

           call DisplayBodyPart

           mov edi,OFFSET Eword3
           mov esi,OFFSET word3
           call PlayGame



         
            
          

        W4: 
            

             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword4           ;Set edx Eword4 
           call  DisplayUpdatedG           ;Call DisplayUpdatedG

           call DisplayBodyPart

           
           mov edi,OFFSET Eword4
           mov esi,OFFSET word4
           call PlayGame


         


           

     

        W5:
            

             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword5           ;Set edx to Eword5
           call  DisplayUpdatedG           ;Call DisplayUpdatedG

           call DisplayBodyPart


          
           mov edi,OFFSET Eword5
           mov esi,OFFSET word5
           call PlayGame


         

           
   



        W6:
             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword6           ;Set edx Eword6
           call  DisplayUpdatedG           ;Call DisplayUpdatedG


           call DisplayBodyPart

         
           mov edi,OFFSET Eword6
           mov esi,OFFSET word6
           call PlayGame

          
           
        

      


        W7: 
             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword7           ;Set edx to Eword7
           call  DisplayUpdatedG           ;Call DisplayUpdatedG


           call DisplayBodyPart

           mov edi,OFFSET Eword7
           mov esi,OFFSET word7
           call PlayGame

           
        



        W8:
             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword8           ;Set edx to Eword8
           call  DisplayUpdatedG           ;Call DisplayUpdatedG


           call DisplayBodyPart

           mov edi,OFFSET Eword8
           mov esi,OFFSET word8
           call PlayGame

          

          
       

        W9:
            

             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword9           ;Set edx to Eword9
           call  DisplayUpdatedG           ;Call DisplayUpdatedG

           call DisplayBodyPart
         
           mov edi,OFFSET Eword9
           mov esi,OFFSET word9
           call PlayGame

           
          

                      

        W10:
            

             
           call Crlf                       ;Print gap out

           mov edx,OFFSET EWordP           ;Set edx to EWordP
           call WriteString                ;Print it out

           mov edx,OFFSET Eword10          ;Set edx to Eword10
           call  DisplayUpdatedG           ;Call DisplayUpdatedG

           call DisplayBodyPart
       
           mov edi,OFFSET Eword10
           mov esi,OFFSET word10
           call PlayGame

           
          
          
           call Crlf                       ;Print gap out

        ;THIS PART OF THE PROGRAM THAT DOES REPLAY OR END THE PROGRAM

        Replay:                                 ;Replay Loop
        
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




    ;FUNCTION TO DISPLAY THE GUESS STRING AND INCORRECT LETTERS STRING

    DisplayUpdatedG PROC                        ;Start DisplayUpdatedG
            
            push ecx
            push edx                            ;Push edx
       
                call Crlf                       ;Print gap out

                call WriteString                ;Print out the current word since we set edx to it beofre calling the fucntion

                call Crlf                       ;Print gap out

                mov edx,OFFSET WListP           ;Set edx to WListP
                call WriteString                ;Print it out

                call Crlf                       ;Print gap out


                
                mov edx,OFFSET WList
                call WriteString

                call Crlf
                    


            pop ecx
            pop edx                             ;Pop edx

            ret                                 ;Return

    DisplayUpdatedG ENDP                        ;End DisplayUpdatedG



    

    

    
    
    DisplayBodyPart PROC
        
        push edx
            
            cmp bodyPartC,0
            je NoPart

            Head:
                
                mov edx,OFFSET HeadP
                call WriteString

                call Crlf

                cmp bodyPartC,1
                je NoPart


            Body:
                
                mov edx,OFFSET BodyP
                call WriteString

                call Crlf

                cmp bodyPartC,2
                je NoPart

            RightArm:
                
                mov edx,OFFSET RArm
                call WriteString

                call Crlf

                cmp bodyPartC,3
                je NoPart

            LeftArm:
                
                mov edx,OFFSET LArm
                call WriteString

                call Crlf

                cmp bodyPartC,4
                je NoPart

            RightLeg:
                
                mov edx,OFFSET RLeg
                call WriteString

                call Crlf

                cmp bodyPartC,5
                je NoPart

            LeftLeg:
                
                mov edx,OFFSET Lleg
                call WriteString

                call Crlf

                cmp bodyPartC,6
                je NoPart
            

           NoPart:

         pop edx

         ret

    DisplayBodyPart ENDP







    PlayGame PROC
        
        push ecx
        push esi                                ;Push all needed regsiters
        push edi
        push eax
        push edx

        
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
                        call ReadChar           ;Read input into al again

                        jmp CheckInput          ;Jump to CheckInput
                    
               FindLetter:                      ;FindLetter Loop

              
               mov userInput,al
               mov isDone,0

               CompareString:
                    mov al,[edi]
                    cmp al,0
                    je EndComp


                    mov al,userInput
                    cmp al,[esi]
                    jne IncComp
                                         

                    mov [edi],al
                    inc isDone
                                             
                    IncComp:
                                 
                        inc esi
                        inc edi
                        dec ecx

                        jmp CompareString
                        
                EndComp:


                cmp isDone,0
                jg DoneW
                
                mov ecx,0
                AddWrong:
                   cmp ecx,6
                   jg DoneW

                   mov al,WList[ecx]

                   cmp al,'#'
                   je AddVal
                   jne IncW

                   AddVal:
                     mov al,userInput
                     mov Wlist[ecx],al

                     inc bodyPartC

                     jmp DoneW

                    IncW:
                       
                        inc ecx
                        jmp AddWrong

                DoneW:

        pop ecx
        pop esi
        pop edi
        pop eax
        pop edx

  
        ret


        

    PlayGame EndP



    CheckSolved PROC
        
        push esi
        push eax

            mov solved,0
            
            CheckSolvedLoop:
                mov al,[edi]
                cmp al,0
                je DoneCheck

                cmp al,'_'
                je NotSolved
                jne IncL

                NotSolved:
                    mov solved,1
                    jmp DoneCheck

                IncL:
                    
                    inc edi
                    jmp CheckSolvedLoop

            DoneCheck:

        
        pop esi
        pop eax

    CheckSolved ENDP








  
main ENDP

END main          

