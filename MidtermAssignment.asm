
INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

initialP BYTE "Enter a total of 25 elements in an array,they should be all non negative.Press X if you want to autofill the array",0
indexP BYTE "Array Index: ",0
inputP BYTE "Please enter a postive integer: ",0
errInput BYTE "INVALID INPUT",0


evenarr BYTE "The array of even values in ascending order: ",0
oddarr BYTE "The array of odd values in ascending order: ",0
spaceP BYTE " ",0



bigVal BYTE "The biggest number in the array is: ",0
smalVal BYTE "The smallest number in the array is: ",0
avgVal BYTE "The average of this array is ABOUT: ",0
replayP BYTE "To restart press (Y/y) to exit (N/n). IF YOU DO NOT PUT A VALID OPTION THIS PROMPT LOOPS TILL IT IS DONE SO: ",0
exitP BYTE "YOU HAVE EXITED THE PROGRAM",0



array1 DWORD 25  DUP(0)
odds DWORD 25 DUP(-1)
evens DWORD 25 DUP(-1)
compareVal DWORD ?
transferVal DWORD ?
ascendingCounter DWORD 0
allevenCounter DWORD 0
alloddCounter DWORD 0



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


        ;Make 2 sepearte loops for Big and Small. This is fixed comment later

        mov ecx,0
        mov esi,0
        mov ebx,array1[esi]
        mov biggest,ebx
        FindBig:
            
            cmp ecx,25
            jge SmallSet

            mov eax,array1[esi]

            cmp biggest,eax
            jge IncB
            jl ChangeB
            

            ChangeB:
                
                mov biggest,eax
                jmp IncB

            IncB:
                inc ecx
                add esi,4
                jmp FindBig

        SmallSet:
            mov ecx,0
            mov esi,0
            mov ebx,array1[esi]
            mov smallest,ebx

        FindSmall:
            
            cmp ecx,25
            jge PrintBigSmall

            mov eax,array1[esi]

            cmp smallest,eax
            jg ChangeS
            jle IncS

            ChangeS:
                mov smallest,eax
                jmp IncS

            IncS:
                add esi,4
                inc ecx
                jmp FindSmall

  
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

        call OddFunct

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

                  
    INVOKE ExitProcess,0                                    ;End the program




;Fixed Comment Later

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
        jge OrgSet
    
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
                inc ascendingCounter

            IncE:
                add esi,4
                inc IndexVal
                jmp EvenFunction



   OrgSet:
        mov esi,0
        mov ecx,0
        
    OrganizeOutLoopE:
        
        cmp ecx,ascendingcounter
        jge PrintEve

        OrganizeInLoopE:
            
            mov ebx,ascendingcounter

            mov eax,evens[esi]
            mov compareVal,eax

            mov eax,evens[esi + 4]

            CheckEndNegE:
                cmp eax,-1
                je CheckSortE

                cmp allevenCounter,ebx
                jge CheckSortE

                        
            cmp compareVal,eax
            jg SwapE
            jle KeepE


            SwapE:
            
                mov transferVal,eax

                mov eax,compareVal
                mov evens[esi + 4],eax

                mov eax,transferVal
                mov evens[esi],eax

                add esi,4
                jmp OrganizeInLoopE
                inc allevenCounter

            KeepE:
                
                add esi,4
                inc allevenCounter
                jmp OrganizeInLoopE
                

            CheckSortE:
                inc ecx
                mov esi,0
                mov allevenCounter,0
                jmp  OrganizeOutLoopE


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

            mov edx,OFFSET spaceP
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











;Fixed Comment Later
OddFunct PROC
    
    push ecx
    push esi
    push edi
    push ebx
    push edx

    mov compareVal,0
    mov indexVal,0
    mov ascendingcounter,0
    mov ecx,0
    mov esi,0
    mov edi,0
    mov ebx,2
    mov edx,0


    OddFunction:
        
        cmp indexVal,25
        jge OrgSetO
    
        mov eax,array1[esi]
        cdq
        div ebx

        CheckEven:  
            cmp edx,0
            jg InsertO
            jle IncO

            
            InsertO:     
                mov eax,array1[esi]
                mov odds[edi],eax
                add edi,4
                inc ascendingCounter

            IncO:
                add esi,4
                inc IndexVal
                jmp OddFunction



   OrgSetO:
        mov esi,0
        mov ecx,0
        
    OrganizeOutLoopO:
        
        cmp ecx,ascendingcounter
        jge PrintOdd

        OrganizeInLoopO:
            
            mov ebx,ascendingcounter

            mov eax,odds[esi]
            mov compareVal,eax

            mov eax,odds[esi + 4]

            CheckEndNegO:
                cmp eax,-1
                je CheckSortO

                cmp alloddCounter,ebx
                jge CheckSortO

                        
            cmp compareVal,eax
            jg SwapO
            jle KeepO


            SwapO:
            
                mov transferVal,eax

                mov eax,compareVal
                mov odds[esi + 4],eax

                mov eax,transferVal
                mov odds[esi],eax

                add esi,4
                jmp OrganizeInLoopO
                inc alloddCounter

            KeepO:
                
                add esi,4
                inc alloddCounter
                jmp OrganizeInLoopO
                

            CheckSortO:
                inc ecx
                mov esi,0
                mov alloddCounter,0
                jmp  OrganizeOutLoopO


    PrintOdd:

        mov edx,OFFSET oddarr
        call WriteString

        mov ecx,0
        mov esi,0

        PrintEvens:
            cmp ecx,25
            jge DonePO

            mov eax,odds[esi]

            CheckEndO:
                cmp eax,-1
                je DonePO

            call WriteDec

            mov edx,OFFSET spaceP
            call WriteString

            inc ecx
            add esi,4
            jmp PrintEvens
    DonePO:
           
    pop edx
    pop ebx
    pop edi
    pop esi
    pop ecx

    ret

OddFunct ENDP  







main ENDP

END main


               




               




               
