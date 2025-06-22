

INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

inputPrompt BYTE "Enter a string MAX 100 Characters: ",0
output1 BYTE "The string you entered is: ",0
output2 BYTE "The string with no special characters: ",0
replayPrompt BYTE "Do you want to play again (Y/N): ",0
endPrompt BYTE "You have exited the program",0

counterPrompt BYTE "A B C D E F G H I J K L M N O P Q R S T U V W X Y Z"


userInput BYTE 100 DUP(0) 
finalOutput BYTE SIZEOF userInput DUP('#')

stringL DWORD ?
arrayLetter DWORD 26 DUP(0)
updateIndexVal DWORD ?





.code
main PROC

 
    Start:

        call Crlf
        
        mov edx,OFFSET inputPrompt
        call WriteString


        call Crlf               ;Prints out gap in output

        mov edx,OFFSET userInput
        mov ecx,SIZEOF userInput
        call ReadString

        call Str_length  
        mov stringL,eax

        call Crlf               ;Prints out gap in output

        mov edx,OFFSET output1
        call WriteString
        mov edx,OFFSET userInput
        call WriteString


        mov ecx,0
        mov esi,OFFSET userInput
        mov edi,OFFSET finalOutput

            CompressString:
           
                mov al,[esi]

                   cmp al,0
                   je Done

                CheckUpper:
                 
                     cmp al,65
                     jl Skip
                    
         
                    cmp al,90
                    jg CheckLower

                    jmp CopyString

                CheckLower: 
                    
                     cmp al,97
                     jl CheckUpper

                     cmp al,122
                     jg Skip

                     jmp CopyString


                CopyString:
                    
                    mov [edi],al
                    inc ecx
                    inc esi
                    inc edi
                    jmp CompressString

                Skip:
                    
                    inc ecx
                    inc esi
                    jmp CompressString

                
            Done:

          mov byte ptr [edi], 0



          call Crlf               ;Prints out gap in output

          mov edx,OFFSET output2
          call WriteString

          mov edx,OFFSET finalOutput
          call WriteString

          call Crlf               ;Prints out gap in output


          INVOKE Str_ucase,ADDR finalOutput



         
          
          mov ecx,0
          mov eax,0
          mov esi,OFFSET finalOutput
          mov edi,OFFSET arrayLetter

          CheckLetters:
            cmp stringL,ecx
            jle DoneCheck
            
                mov al,[esi]
                movzx eax, al
                sub eax,65

                mov updateIndexVal,eax

                mov edx,updateIndexVal


                mov eax,[edi + edx*4]
                inc eax

                mov [edi + edx*4],eax

                inc ecx
                inc esi
                jmp CheckLetters

            DoneCheck:


            call Crlf               ;Prints out gap in output

            mov edx,OFFSET counterPrompt
            call WriteString

            

            call Crlf               ;Prints out gap in output

            mov ecx,0
            mov edi,OFFSET arrayLetter
            LetterCheck:
                cmp ecx,25
                jge DoneL

                mov eax,arrayLetter[ecx*4]
                call WriteDec

                mov al," "
                call WriteChar

                   
                inc ecx
                jmp LetterCheck

            DoneL:

            
            ClearArray:
                
                cmp ecx,25
                je DoneArray

                mov eax,0
                mov [edi],eax

                inc edi
                jmp ClearArray

            DoneArray:

                
            


          mov stringL,0
          mov ecx,0


          mov edi,OFFSET finalOutput
          mov al,0
          ClearLoop:

            if_0:
                cmp byte ptr [edi],0
                jmp CheckReplay

            mov [edi],al
            inc edi
            jmp ClearLoop

          CheckReplay:

             call Crlf

            mov edx,OFFSET replayPrompt
            call WriteString
            call ReadChar
            
        
                cmp al,'Y'
                je Start

                cmp al,'y'
                je Start

                
                cmp al,'N'
                je EndMain

                cmp al,'n'
                je EndMain


               jmp CheckReplay

   
                     
          EndMain:

          call Crlf

          mov edx,OFFSET  endPrompt
          call WriteString
          



    INVOKE ExitProcess,0

main ENDP

END main
