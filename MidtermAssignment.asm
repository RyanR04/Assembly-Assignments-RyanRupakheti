
;Ryan Rupakheti
;CSC 2025, Section X42, MidTerm Part 2
;Midterm String Program
;7/5/2025


;Program Overview
;This program below has a data section with multiple prompts,arrays and variab;es used throughput the program. First thing done is explaing the rules of this program.Than asking for how many input the user wants
;to manually put in.If it not in the range 0-25 re prompt to do so. Then start a loop to fill it based on the maunal input the loop asks for input then cuts to auto fill starting at 1 and continue to filled.
;If 0 autofill immediate and if 25 skip autofill. Then we have two loop that comapre each value and updating the smallest and biggest value and later prints them out.Then we have a loop to get the total sum of all the elements
;Then we store the sum in eax,set ebx to to 25 and divde to to get the rounded avg we print out.Then we call two functions. They basacilly are the same with two mian difference. That is we take a val from array1 and divide it by 2
;In the even fucntion if edx is 0 then its even and we insert it and if its not we skip the val.In the odd if the edx is 1 or more then its odd and we insert in odds and skip any val that does not meet the edx being greater
;than one. Then both fucntions do bubble sort. Where they compre the values next to each other and swap if out of order. This is done till the values are ogranzied and then printed out in order once that is done.
;Then we have 3 loop to reset the arrays for the next iteration and clear all vals and register for reruns.A replay prompt occurs and the user can decide to replay or end the program.



INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

initialP BYTE "Enter a total of 25 elements in an array,they should be all non negative.Also get to choose how many index values you want to input in mauallly",0               ;All this is for intial prompt,index rpompt, and eroor and maunual input prompts
indexP BYTE "Array Index: ",0
inputP BYTE "Please enter a postive integer: ",0
errInput BYTE "INVALID INPUT",0
manInput BYTE "What the total amount of values you want to add to the array.Please choose number from 0-25: ",0


evenarr BYTE "The array of even values in ascending order: ",0                  ;Strings for the ascending order and spacing for its output
oddarr BYTE "The array of odd values in ascending order: ",0
spaceP BYTE " ",0



bigVal BYTE "The biggest number in the array is: ",0                ;Strings for the biggest,smallest,average,replay,and exit prompts
smalVal BYTE "The smallest number in the array is: ",0
avgVal BYTE "The average of this array is ABOUT: ",0
replayP BYTE "To restart press (Y/y) to exit (N/n). IF YOU DO NOT PUT A VALID OPTION THIS PROMPT LOOPS TILL IT IS DONE SO: ",0
exitP BYTE "YOU HAVE EXITED THE PROGRAM",0



array1 DWORD 25  DUP(0)             ;Arrays we need throughout the program and DWORD values for counters and comparison values
odds DWORD 25 DUP(-1)
evens DWORD 25 DUP(-1)
compareVal DWORD ?
transferVal DWORD ?
ascendingCounter DWORD 0
allevenCounter DWORD 0
alloddCounter DWORD 0



indexVal DWORD 0                ;This holds index values and biggest,smallest,sum DWORDS to be used throughout the program
inputIndex DWORD ?
biggest DWORD 0
smallest DWORD 0
sum DWORD 0






.code                                       ;Start Program
main PROC

 
        
        ;This part shows intial prompt

        call Crlf                           ;Prints gap in output

        mov edx,OFFSET initialP             ;Set edx to initialP
        call WriteString                    ;Print it out

        call Crlf                           ;Prints gap in output

        ;This below take in manual input

        ManualInput:                        ;ManualInput Loop

            mov edx,OFFSET manInput         ;Set edx to manInput
            call WriteString                ;Write the string
            call ReadInt                    ;Read int input in eax

            cmp eax,25                      ;Compare eax with 25
            jg InvalidManual                ;Go to InvalidManual if it more the 25

            cmp eax,0                       ;Compare eax with 0
            jl InvalidManual                ;Go to InvalidManual if it less than 0
            je IfZero                       ;If it is zero go to IfZero loop


            mov inputIndex,eax              ;Move eax into inputIndex
            jmp EndManInput                 ;Jump to EndManInput

            InvalidManual:                  ;InvalidManual Loop
                
                call Crlf                   ;Prints gap in output

                mov edx,OFFSET errInput     ;Set edx to errInput
                call WriteString            ;Print it out

                call Crlf                   ;Prints gap in output

                jmp ManualInput             ;Jump to ManualInput

       EndManInput:                         ;Signifies end to Manual Input

      
       
     
        mov eax,0                           ;Set eax to 0
        mov ecx,0                           ;Set ecx to 0
        mov edi,0                           ;Set edi to 0
        FillArray:  

            cmp ecx,inputIndex              ;Compare ecx with inputIndex
            jge AutoFillArray               ;If it greter of equal than inputIndex end input

            mov eax,indexVal                ;Store indexVal in eax
            inc eax                         ;Incrment the value by one so the index says vals 1-25 while filling in

            mov edx,OFFSET indexP           ;Set edx to indexP
            call WriteString                ;Print it out
            call WriteDec                   ;Write out the index

            call Crlf                       ;Prints gap in output

            mov edx,OFFSET inputP           ;Set edx to inputP
            call WriteString                ;Write it out
        
            call ReadInt                    ;Read the int and store in eax

            cmp eax,0                      ;Compare eax to 0
            jl NotVal                      ;If its less than jump to NotVal
       
            mov array1[edi],eax             ;Based on the index fill it with eax val

                
            inc ecx                         ;Increment the counter by 1
            add edi,4                       ;Add edi by 4 for next index
            inc indexVal                    ;Increment index display val
            jmp FillArray                   ;Loop again    
            
            
            NotVal:                             ;Not val loops
                
                mov edx,OFFSET errInput         ;Set edx to errInput
                call WriteString                ;Print it out
                call Crlf                       ;Print out an output
                jmp FillArray                   ;Jump to fill array


            IfZero:                             ;IfZero loop

                   mov ecx,0                    ;Set ecx to 0
                   mov edi,0                    ;Set edi to 0
                   mov inputIndex,25            ;Set inputIndex to 25
                   mov eax,1                    ;Move eax to 1
                   jmp AutoFilling              ;Jump to AutoFilling


            AutoFillArray:                      ;AutoFillArray
                
                cmp inputIndex,25               ;If inputIndex is 25
                je EndArray                     ;Go to EndArray since the array been filled

                ;This is for any value 1-24
                
                mov ecx,0                       ;Set ecx to 0
                mov eax,25                      ;Set eax to 25
                sub eax,inputIndex              ;Sub eax by InputIndex

                mov inputIndex,eax              ;Mov eax to inputIndex

                mov eax,1                       ;Set eax to 1
                

                AutoFilling:                    ;AutoFillingLoop
         
                     cmp ecx,inputIndex         ;Comapre ecx with inputIndex
                     jge EndArray               ;If greater or equal to go EndArray

                     mov array1[edi],eax         ;Fills in the rest of the array with eax vals

                     inc eax                    ;Increment eax
                     inc ecx                    ;Increment ecx
                     add edi,4                  ;Add edi by 4

                     jmp AutoFilling            ;Jump to AutoFilling


        EndArray:                           ;End the loop to continue





        ;Make 2 sepearte loops to find the biggest and smallest vaues and print them out

        mov ecx,0                           ;Set ecx to 0
        mov esi,0                           ;Set esi to 0
        mov ebx,array1[esi]                 ;Set ebx to first value in array1
        mov biggest,ebx                     ;Set biggest to ebx

        FindBig:                            ;Loop to find the biggest values
            
            cmp ecx,25                      ;Compare ecx to 25
            jge SmallSet                    ;If ecx is greater than or equal to 25 go setup values for the small loop

            mov eax,array1[esi]             ;Set eax to first value of array1

            cmp biggest,eax                 ;Comapre biggest with eax
            jge IncB                        ;If it bigger than eax go to IncB
            jl ChangeB                      ;If less ChangeB
            

            ChangeB:                        ;ChangeB loop
                
                mov biggest,eax             ;Mov eax to biggest
                jmp IncB                    ;Go to IncB

            IncB:                           ;IncB loop

                inc ecx                     ;Increment ecx
                add esi,4                   ;Add esi by 4 for next array value
                jmp FindBig                 ;Jump to FindBig

        SmallSet:                           ;Flag to setup next loop

            mov ecx,0                       ;Set ecx to 0
            mov esi,0                       ;Set esi to 0
            mov ebx,array1[esi]             ;Set ebx to first array1 val
            mov smallest,ebx                ;Set smallest to ebx

        FindSmall:                          ;Loop to find the smallest value
            
            cmp ecx,25                      ;Compare ecx to 25
            jge PrintBigSmall               ;If ecx is greater or equal jump to PrintBigSmall

            mov eax,array1[esi]             ;Move eax to first array values

            cmp smallest,eax                ;Compare smallest to eax
            jg ChangeS                      ;If greater go to ChangeS
            jle IncS                        ;If less than equal go to IncS

            ChangeS:                        ;ChangeS Loop

                mov smallest,eax            ;Move eax to smallest
                jmp IncS                    ;Jump to IncS

            IncS:                           ;IncS loop

                add esi,4                   ;Add esi by 4
                inc ecx                     ;Increment ecx
                jmp FindSmall               ;Jump to FindSmall

  
        PrintBigSmall:                      ;Loop to print biggest value
            

        call Crlf                           ;Prints gap in output

        mov edx,OFFSET bigVal               ;Set edx to bigVal
        call WriteString                    ;Print it out

        mov eax,biggest                     ;Set eax to biggest
        call WriteDec                       ;Print it out

        call Crlf                           ;Prints gap in output           

        mov edx,OFFSET smalVal              ;Set edx to smalVal
        call WriteString                    ;Print it out

        mov eax,smallest                    ;Set eax to smallest
        call WriteDec                       ;Print it out


        ;The loop below find the avg of the array 

        mov ecx,0                           ;Set ecx to 0
        mov esi,0                           ;Set esi to 0
        mov eax,0                           ;Set eax to 0
        GetSum:                             ;GetSum Loop
            
            cmp ecx,25                      ;Compare ecx to 25
            jge GetAvg                      ;If its greater than equal

            mov eax,array1[esi]             ;Mov array1[esi] with eax
            add sum,eax                     ;Add sum with eax

            inc ecx                         ;Increment ecx
            add esi,4                       ;Add esi with 4

            jmp GetSum                      ;Jump back to begining of the loop

        GetAvg:                             ;Get average
            
            mov eax,sum                     ;Mov sum into eax
            mov ecx,25                      ;Set ecx to 25
            cdq                             ;Now edx has values so that we can divide 
            idiv ecx                        ;Divide eax with ecx

            call Crlf                       ;Prints out gap in output

            mov edx,OFFSET avgVal           ;Set edx to avgVal
            call WriteString                ;Print it out
            call WriteInt                   ;Print out avg


        ;This below will use functions to orgnixze the even and odd values in the array1

        call Crlf                           ;Prints out gap in output

        call EvenFunct                      ;Call EvenFunct to find all evens values and print it out in ascending order

        call Crlf                           ;Prints out gap in output

        call OddFunct                       ;Call OddFunct to find all values and print it out in ascneding order

        call Crlf                           ;Prints out gap in output

        ;Loop to clear all arrays used

         mov ecx,0                          ;Set needed vals to 0
         mov eax,0
         mov esi,0
         ClearArray1:                       ;ClearArray1 loop
            cmp ecx,25                      ;Comapre ecx to 25
            jge DoneArray1                  ;If 25 or more end loop

            mov array1[esi],eax             ;Set all vals to 0

            inc ecx                         ;Increment ecx
            add esi,4                       ;Add esi by 4

            jmp ClearArray1                 ;Loop again

        DoneArray1:                         End loop


        mov ecx,0                           ;Set needed val to 0 or 1
        mov eax,-1
        mov esi,0
        ClearEvens:                         ;ClearEvens loop
            cmp ecx,25                      ;Comapre ecx to 25
            jge DoneEvens                   ;If 25 or more end loop

            mov evens[esi],eax              ;Put in -1

            inc ecx                         ;Increment ecx by 1
            add esi,4                       ;Add esi by 4

            jmp ClearEvens                  ;Loop again

        DoneEvens:                          ;End loop

        mov ecx,0                           ;Set needed val to 0 or 1
        mov eax,-1
        mov esi,0
        ClearOdds:                          ;Clear odds loop
            
            cmp ecx,25                      ;Comapre ecx by 25
            jge DoneOdds                    ;If greater end loop

            mov odds[esi],eax               ;Fill with -1

            inc ecx                         ;Inc ecx by 1
            add esi,4                       ;Add esi by 4

            jmp ClearOdds                   ;Loop again

        DoneOdds:                           ;End loop
            

        ;This loop below allows for Replay and Exit


        mov ecx,0               ;Setting all needed vars to 0 beucase now the values they store have no use or need to be reset for a replay
        mov eax,0
        mov edi,0
        mov esi,0
        mov sum,0
        mov biggest,0
        mov smallest,0
        mov indexVal,0
        
        Replay:                                             ;Replay Loop

        
            call Crlf                                       ;Prints gap in output
        
            mov edx,OFFSET replayP                          ;Set edx to replayP
            call WriteString                                ;Print it out
            call ReadChar                                   ;Read input and store in al

            cmp al,'Y'                                      ;Compare al to Y
            je Main                                      ;Jump to start

            cmp al,'y'                                      ;Compare al to y
            je Main                                     ;Jump to start

            cmp al,'N'                                      ;Compare to N
            je Done                                         ;Jump to end

            cmp al,'n'                                      ;Compare to n
            je Done                                         ;Jump to end

            jmp Replay                                      ;If not vaid loop till its dome

        Done:                                               ;Done loop

        call Crlf                                           ;Print gap in output

        mov edx,OFFSET exitP                                ;Set edx to exitP
        call WriteString                                    ;Print it out


                  
    INVOKE ExitProcess,0                                    ;End the program








;Even Function

EvenFunct PROC
    
    push ecx        ;Pushing all registers we need
    push esi
    push edi
    push ebx
    push edx

    mov compareVal,0        ;Set compareVal to 0
    mov indexVal,0          ;Set indexVal to 0
    mov ecx,0               ;Set ecx to 0
    mov esi,0               ;Set esi to 0
    mov edi,0               ;Set edi to 0
    mov ebx,2               ;Set ebx to 0
    mov edx,0               ;Set edx to 0


    EvenFunction:           ;EvenFunction Loop
        
        cmp indexVal,25     ;Comapre indexVal to 25
        jge OrgSet          ;If indexVal is greater than equal jump to OrgSet
    
        mov eax,array1[esi]     ;Set eax to array1 val
        cdq                     ;Set edq to 0 for divisions
        div ebx                 ;Divide by ebx which is 0

        CheckEven:              ;CheckEven loop
            cmp edx,0           ;Comapre edx to 0
            je Insert           ;If 0 go to Insert
            jne IncE            ;If not 0 go to IncE

            
            Insert:                             ;Insert loop
                mov eax,array1[esi]             ;Set eax to array1 val
                mov evens[edi],eax              ;Put eax in current evens
                add edi,4                       ;Add edi by 4
                inc ascendingCounter            ;Increment ascending counter

            IncE:                               ;InE loop
                add esi,4                       ;Add esi by 4
                inc IndexVal                    ;Increment IndexVal
                jmp EvenFunction                ;Jump to EvenFunction



   OrgSet:                                      ;OrgSet loop to reset for organizing it

        mov esi,0                               ;Set esi to 0
        mov ecx,0                               ;Set ecx to 0
        
    OrganizeOutLoopE:                           ;OrganizeOutLoopE loop
        
        cmp ecx,ascendingcounter                ;Comapre ecx to ascendingcounter
        jge PrintEve                            ;If its greater than or equal PrintEve

        OrganizeInLoopE:                        ;OrganizeInLoopE loop
            
            mov ebx,ascendingcounter            ;Mov ascendingcounter to ebx val

            mov eax,evens[esi]                  ;Mov eax to evens[esi]
            mov compareVal,eax                  ;Move it to comapreVal

            mov eax,evens[esi + 4]              ;Move eax to next val

            CheckEndNegE:                       ;CheckEndNegE loop

                cmp eax,-1                      ;Compare eax to -1
                je CheckSortE                   ;Jump to CheckSortE to -1

                cmp allevenCounter,ebx          ;Compare allevenCounter to ebx
                jge CheckSortE                  ;If greater than or equal to go to CheckSortE

                        
            cmp compareVal,eax                  ;Compare compareVal to eax
            jg SwapE                            ;If greater SwapE
            jle KeepE                           ;If less than equal in KeepE


            SwapE:                              ;SwapE Loop
            
                mov transferVal,eax             ;Move eax transferVal

                mov eax,compareVal              ;Set compareVal to eax
                mov evens[esi + 4],eax          ;Then in the second part put in compareVal

                mov eax,transferVal             ;Mov transferVal to eax
                mov evens[esi],eax              ;Put the eax val in evens

                add esi,4                       ;Add esi by 4
                inc allevenCounter              ;Increment allevenCounter
                jmp OrganizeInLoopE             ;Jump to OrganizeInLoopE
              

            KeepE:                              ;KeepE Loop
                
                add esi,4                       ;Add esi by 4
                inc allevenCounter              ;Increment allevenCounter
                jmp OrganizeInLoopE             ;Jump to OrganizeInLoopE
                

            CheckSortE:                         ;CheckSortE

                inc ecx                         ;Increment ecx             
                mov esi,0                       ;Set esi to 0
                mov allevenCounter,0            ;Set allevenCounter to 0
                jmp  OrganizeOutLoopE           ;Jump to OrganizeOutLoopE


    PrintEve:                                   ;PrintEve Loop

        mov edx,OFFSET evenarr                  ;Set edx to evenarr
        call WriteString                        ;Print it out

        mov ecx,0                               ;Set ecx to 0
        mov esi,0                               ;Set esi to 0

        PrintEvens:                             ;PrintEvens loop

            cmp ecx,25                          ;Compare ecx to 25
            jge DonePE                          ;If ecx i greater than equal to DonePE

            mov eax,evens[esi]                  ;Mov get eax val from array

            CheckEndE:                          ;CheckEndE loop
                cmp eax,-1                      ;Cmpre eax to -1
                je DonePE                       ;Jump if equal to DonePE

            call WriteDec                       ;Print eax val out

            mov edx,OFFSET spaceP               ;Set edx to spaceP
            call WriteString                    ;print it out

            inc ecx                             ;Incrmeent ecx
            add esi,4                           ;Add esi by 4
            jmp PrintEvens                      ;Jump PrintEvens

    DonePE:                                     ;DonePE loop
           
    pop edx                                     ;Pop all registers
    pop ebx
    pop edi
    pop esi
    pop ecx

    ret                                         ;Return 

EvenFunct ENDP                                  ;End function







;Function to organize odd values and organize it

OddFunct PROC               
    
    push ecx                                ;Push all needed registers
    push esi
    push edi
    push ebx
    push edx

    mov compareVal,0                        ;Set all these needed values to 0, and ebx to 2
    mov indexVal,0
    mov ascendingcounter,0
    mov ecx,0
    mov esi,0
    mov edi,0
    mov ebx,2
    mov edx,0


    OddFunction:                            ;OffFunction loop
        
        cmp indexVal,25                     ;Compre IndexVal to 25
        jge OrgSetO                         ;If greater than or equal go to OrgSetO
    
        mov eax,array1[esi]                 ;Set eax to array1 val
        cdq                                 ;Set edx to 0
        div ebx                             ;Divide eax by ebx

        CheckEven:                          ;CheckEven loop

            cmp edx,0                       ;Compare edx to 0
            jg InsertO                      ;If greater InsertO
            jle IncO                        ;If less than or equal IncO

            
            InsertO:                        ;InsertO loop

                mov eax,array1[esi]         ;Set eax to array1 val
                mov odds[edi],eax           ;Move eax to odds
                add edi,4                   ;Add edi to 4
                inc ascendingCounter        ;Increment ascendingCounter

            IncO:                           ;IncO loop

                add esi,4                   ;Add esi by 4
                inc IndexVal                ;inc IndexVal
                jmp OddFunction             ;Jump to OddFunction



   OrgSetO:                                 ;OrgSet loop

        mov esi,0                           ;Set esi and ecx to 0
        mov ecx,0
        
    OrganizeOutLoopO:                       ;organizeOutLoopO loop
        
        cmp ecx,ascendingcounter            ;Comapre ecx to ascending counter
        jge PrintOdd                        ;If greater than or equal PrintOdd

        OrganizeInLoopO:                    ;OrganizeInLoopO loop
            
            mov ebx,ascendingcounter        ;Mov  ascendingcounter to ebx

            mov eax,odds[esi]               ;Move odds val to eax
            mov compareVal,eax              ;Move eax to compareVal

            mov eax,odds[esi + 4]           ;Set eax to next val

            CheckEndNegO:                   ;CheckEndNegO loop

                cmp eax,-1                  ;Compare eax to -1
                je CheckSortO               ;Jump to CheckSortO if -1

                cmp alloddCounter,ebx       ;Comapre alloddCounter to ebx
                jge CheckSortO              ;Jump to CheckSortO if greater than or equal to

                        
            cmp compareVal,eax              ;Compare comapreVal to eax
            jg SwapO                        ;Jump to SwapO to greater
            jle KeepO                       ;Jump to KeepO if less than or equal


            SwapO:                          ;SwapO loop
            
                mov transferVal,eax         ;Move eax to transferVal

                mov eax,compareVal          ;Set compareVal to eax
                mov odds[esi + 4],eax       ;Set eax val into odds index   

                mov eax,transferVal         ;Set eax to transferVal
                mov odds[esi],eax           ;Put eax values to odds index

                add esi,4                   ;Add esi by 4
                inc alloddCounter           ;Increment counter
                jmp OrganizeInLoopO         ;Jump to organizeInLoopO
             

            KeepO:                          ;KeepO loop
                
                add esi,4                   ;Add esi by 4
                inc alloddCounter           ;Inc the counter
                jmp OrganizeInLoopO         ;Jump to OrganizeInLoopO
                

            CheckSortO:                     ;CheckSortO loop

                inc ecx                     ;Increment to ecx   
                mov esi,0                   ;Set esi to 0
                mov alloddCounter,0         ;Mov counter to 0
                jmp  OrganizeOutLoopO       ;Jump to OrganizeOutLoopO


    PrintOdd:                               ;PrintOdd loop

        mov edx,OFFSET oddarr               ;Move edx to oddarr
        call WriteString                    ;Print it out

        mov ecx,0                           ;Set ecx to 0
        mov esi,0                           ;Set esi to 0

        PrintEvens:                         ;PrinysEvens loop

            cmp ecx,25                      ;Comapre ecx to 25
            jge DonePO                      ;Jump greater than or equal to DonePO

            mov eax,odds[esi]               ;Mode odds value into eax

            CheckEndO:                      ;CheckEndO loop
                cmp eax,-1                  ;Comapre eax to -1
                je DonePO                   ;Jump if equal to DonePO

            call WriteDec                   ;Print out the value in eax

            mov edx,OFFSET spaceP           ;Set edx to spaceP
            call WriteString                ;Print it out

            inc ecx                         ;Increment ecx
            add esi,4                       ;Add esi by 4
            jmp PrintEvens                  ;Jump PrintEvens

    DonePO:                                 ;DonePO loop
           
    pop edx                                 ;Pop need registers
    pop ebx
    pop edi
    pop esi
    pop ecx

    ret                                     ;return

OddFunct ENDP                               ;End function

main ENDP

END main


            

