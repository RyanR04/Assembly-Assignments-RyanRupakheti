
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
inputerrP BYTE "INVALID INPUT",0

decValP BYTE "The decimal value is: ",0
binValP BYTE "The binary value is: ",0
spaceP BYTE " ",0


endPro BYTE "YOU HAVE EXITED THE PROGRAM",0                                ;All these vars above store strings for output throughpout the program. I have organized all strings here in the order of when they may enter the program


userInput BYTE 33 DUP(' ')
convertDec DWORD ?
n DWORD ?
spaceCount DWORD 0
isNegative DWORD 0
divVal DWORD ?
hexVal DWORD ?
hexAlp BYTE '0123456789ABCDEF',0


binaryVal DWORD 32 DUP(0) 
hexaDVal BYTE 33 DUP('0'),0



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


        InputDecimal:

            call GetInput 

            call ConvertStringDec

            


            mov edx,OFFSET decValP
            call WriteString

            mov eax,convertDec  
            call WriteInt

            call Crlf

            ;Validate the Input

            ;Valid the input

            call DecToBin

            mov edx,OFFSET binValP
            Call WriteString


            mov ecx,0
            mov edi,0
            mov spaceCount,0
            PrintBinArray:

                cmp ecx,31
                jg EndPrintBin

                mov eax,binaryVal[edi*4]
                call WriteDec

                inc spaceCount

                cmp spaceCount,4
                je PrintSpaceB

                inc ecx
                inc edi
                jmp PrintBinArray

                PrintSpaceB:
                    
                    mov edx,OFFSET spaceP
                    call WriteString

                    inc ecx
                    inc edi

                    mov spaceCount,0

                    jmp PrintBinArray
                   

            EndPrintBin:


            

            ;Clear array
            mov ecx,0
            ClearBinArrayD:
                cmp ecx,31
                jg DoneBinD

                mov binaryVal[ecx*4],0

                inc ecx

                jmp  ClearBinArrayD

            DoneBinD:
                

            mov ecx,0
            mov eax,0
            mov edi,0

     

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





GetInput PROC
    
    push ecx
    push edx

    mov edx,OFFSET inputP
    call WriteString

    mov edx,OFFSET userInput
    mov ecx,SIZEOF userInput
    call ReadString


    pop ecx
    pop edx

    ret

GetInput ENDP






ConvertStringDec PROC
   
   push ebx
   push eax
   push ecx
   push esi

   mov esi,0
   mov ecx,0
   mov eax,0
   mov ebx,10

   mov n,0
   mov convertDec,0
   
   mov al,userInput[esi]

   CheckNegDec:
        cmp al,45
        je NegativeConvertD

        jmp PositiveConvertD
    
    NegativeConvertD:
        
        inc esi

        mov al,userInput[esi]

        cmp al,0
        je EndDC

        movzx eax, al
        
        sub eax,48

        mov n,eax

        mov eax,convertDec
        imul ebx

        sub eax,n

        mov convertDec,eax
       
        jmp NegativeConvertD

    PositiveConvertD:
        
        mov al,userInput[esi]

        cmp al,0
        je EndDC

        movzx eax, al
        
        sub eax,48

        mov n,eax

        mov eax,convertDec
        imul ebx

        add eax,n

        mov convertDec,eax
       
        inc esi

        jmp PositiveConvertD
        

    EndDC:

   pop ebx
   pop eax
   pop ecx
   pop esi

   ret

ConvertStringDec ENDP




DecToBin PROC


    push ecx
    push eax
    push ebx
    push edx

    mov ecx,31
    mov ebx,2
    mov edx,2
    mov isNegative,0

    cmp eax,0
    jge StartConvertB

    mov isNegative,1

    neg eax

    StartConvertB:

        cmp ecx,0
        jle CheckNegative

        cdq
        idiv ebx

        cmp edx,0
        jg Add1
        jle Cont


        Add1:
            
            mov binaryVal[ecx*4],1

            cmp eax,0
            je CheckNegative

            dec ecx
            jmp StartConvertB

        Cont:
            
        dec ecx
        jmp StartConvertB


    CheckNegative:

        mov ecx,0
        mov eax,0

        cmp isNegative,1
        jne Done
        je InvertBits

        
    InvertBits:
        cmp ecx,31
        jg Addition1Set

        mov eax,binaryVal[ecx*4]

      
        cmp eax,0
        je Invert1
        jne Invert0

        Invert0:

            mov binaryVal[ecx*4],0

            inc ecx
            jmp InvertBits

        Invert1:

            mov binaryVal[ecx*4],1

            inc ecx
            jmp InvertBits

    Addition1Set:
        
        mov ecx,31
        mov eax,0
       
        Addition1:
            
            cmp ecx,0
            jle Done

            mov eax,binaryVal[ecx*4]

            add eax,1

            cmp eax,2
            je AddF0

            cmp eax,1
            je AddF1



            AddF0:
                
                mov binaryVal[ecx*4],0

                dec ecx
                mov eax,0
                
                jmp Addition1

            AddF1:
                
                mov binaryVal[ecx*4],1

                dec ecx
                mov eax,0
             
                jmp Done
      
    Done:


    pop ecx
    pop eax
    pop ebx
    pop edx

    ret


DecToBin ENDP





;Everyhting above Works




main ENDP


END main
