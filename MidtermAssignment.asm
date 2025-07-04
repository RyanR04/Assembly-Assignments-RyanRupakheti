
INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

initialP BYTE "Enter a total of 25 elements in an array,they should be all non negative.Press X if you want to autofill the array",0
indexP BYTE "Array Index: ",0
inputP BYTE "Please enter a postive integer: ",0
errInput BYTE "INVALID INPUT",0


evenarr BYTE "The array of even values in ascending order: ",0
oddarr BYTE "The array of odd values in ascending order: ",0
commaP BYTE " , ",0



bigVal BYTE "The biggest number in the array is: ",0
smalVal BYTE "The smallest number in the array is: ",0
avgVal BYTE "The average of this array is about: ",0
replayP BYTE "To restart press (Y/y) to exit (N/n). IF YOU DO NOT PUT A VALID OPTION THIS PROMPT LOOPS TILL IT IS DONE SO: ",0
exitP BYTE "YOU HAVE EXITED THE PROGRAM",0



array1 DWORD 25  DUP(0)
odds DWORD 25 DUP(-1)
evens DWORD 25 DUP(-1)
compareVal DWORD ?
transferVal DWORD ?
ascendingCounter DWORD 0



indexVal DWORD 0
currentIndex DWORD 0
biggest DWORD 0
smallest DWORD 0
sum DWORD 0


.code                                       ;Start Program
main PROC

    Start:                                  ;First loop that has the entire program
        
        ;This part shows intial prompt

        call Crlf                           ;Prints gap in output

        mov edx,OFFSET initialP             ;Set edx to initialP
        call WriteString                    ;Print it out

        call Crlf                           ;Prints gap in output
          

        ;This part below fill in the array NEED TO ADD INPUT ND AUTOFILL

        mov ecx,0                           ;Set ecx to 0
        mov edi,0                           ;Set edi to 0
        FillArray:  

            cmp ecx,25                      ;Compare ecx with 25
            jge EndArray                    ;If it greter of equal than 25 end input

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
            inc currentIndex                ;Store curent index for autofill
            inc indexVal                    ;Increment index display val
            jmp FillArray                   ;Loop again    
            
            
            NotVal:                             ;Not val loops
                
                mov edx,OFFSET errInput         ;Set edx to errInput
                call WriteString                ;Print it out
                call Crlf                       ;Print out an output
                jmp FillArray                   ;Jump to fill array

        EndArray:                           ;End the loop to continue




        ;This loop below finds the boggest and smallest value and prints them out

        mov ecx,0                           ;Set ecx to 0
        mov esi,0                           ;Set esi to 0
        mov ebx,array1[esi]                 ;Set ebx to first element in array
        mov biggest,ebx                     ;Set biggest to the first element
        mov smallest,ebx                    ;Set smallest to the first element      
        FindBigSmall:                       ;Loop to find the biggest value and smallest value

            cmp ecx,25                      ;Compare ecx to 25
            jge PrintBigSmall               ;If it grerater than or equal print out the biggest and smallest value

            mov eax,array1[esi]             ;Mov eax the start of the array aswell
   
            cmp biggest,eax                 ;Compare biggest with eax
            jge Incr                        ;If biggest is biggest or equal go to inc
            jl ChangeBVal                   ;If biggest is smaller ChangeBVal

            cmp smallest,eax                ;Compare the smallest value with eax
            jle Incr                        ;If less than or equal go to Incr
            jg ChangeSVal                   ;If greter ChangeSVal

            ChangeBVal:                     ;Loop for ChangeBVal
                mov biggest,eax             ;Have biggest be eax
                jmp Incr                    ;Jump to incr
              
            ChangeSVal:                     ;Loop for ChangeSVal
                mov smallest,eax            ;Have smallest be eax
                jmp Incr                    ;Jump to incr

            Incr:                           ;Increment loop
                inc ecx                     ;Increment ecx
                add esi,4                   ;Add esi by 4
                jmp FindBigSmall            ;Loop again
  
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


        ;This below will use functions


        call Crlf

        call EvenFunct

        call Crlf




        ;This loop below allows for Replay and Exit


        mov ecx,0               ;Setting all needed vars to 0 beucase now the values they store have no use or need to be reset for a replay
        mov eax,0
        mov edi,0
        mov esi,0
        mov sum,0
        mov biggest,0
        mov smallest,0
        mov indexVal,0
        mov currentIndex,0
        
        Replay:                                             ;Replay Loop

        
            call Crlf                                       ;Prints gap in output
        
            mov edx,OFFSET replayP                          ;Set edx to replayP
            call WriteString                                ;Print it out
            call ReadChar                                   ;Read input and store in al

            cmp al,'Y'                                      ;Compare al to Y
            je Start                                        ;Jump to start

            cmp al,'y'                                      ;Compare al to y
            je Start                                        ;Jump to start

            cmp al,'N'                                      ;Compare to N
            je Done                                         ;Jump to end

            cmp al,'n'                                      ;Compare to n
            je Done                                         ;Jump to end

            jmp Replay                                      ;If not vaid loop till its dome

        Done:                                               ;Done loop

        call Crlf                                           ;Print gap in output

        mov edx,OFFSET exitP                                ;Set edx to exitP
        call WriteString                                    ;Print it out






;Fix this Later

EvenFunct PROC
    
    push ecx
    push esi
    push edi
    push ebx
    push edx

    mov compareVal,0
    mov indexVal,0
    mov ecx,0
    mov esi,0
    mov edi,0
    mov ebx,2
    mov edx,0


    EvenFunction:
        
        cmp indexVal,25
        jge OrganizeE
    
        mov eax,array1[esi]
        cdq
        div ebx

        CheckEven:  
            cmp edx,0
            je Insert
            jne IncE

            
            Insert:
                mov eax,array1[esi]
                mov evens[edi],eax
                add edi,4

            IncE:
                add esi,4
                inc IndexVal
                jmp EvenFunction

                           
    PrintEve:

        mov edx,OFFSET evenarr
        call WriteString

        mov ecx,0
        mov esi,0

        PrintEvens:
            cmp ecx,25
            jge DonePE

            mov eax,evens[esi]

            CheckEndE:
                cmp eax,-1
                je DonePE

            call WriteDec

            mov edx,OFFSET commaP
            call WriteString

            inc ecx
            add esi,4
            jmp PrintEvens
    DonePE:
           
    pop edx
    pop ebx
    pop edi
    pop esi
    pop ecx

    ret

EvenFunct ENDP

                   
    INVOKE ExitProcess,0                                    ;End the program

main ENDP

END main






               
