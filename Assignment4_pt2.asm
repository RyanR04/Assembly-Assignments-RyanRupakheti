;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 4 Pt 2
;Compressing String Input and Letter Count
;6/22/2025


;Program Overview
;In the data section we have a bunch of strings with rpompts to use throughout the program. As well as setiing userinput to 100 char and empty and another string that is the size
;of the output and empty.Now in main we have a loop that says Start. We prompt the user for input and take it in and store it.Then output the string you enetered. Then after all
;the ouput stuff go to CompressString Loop. Which puts whaever is in esi into al we then comapre it to all the needed asci value ranges. If good put in into the final ouput string
;If not skip and icnrmeent esi,ecx.and edi to conue. When null char is encountered leave and then add it to the string.Then output the string that is compressed. Then go to 
;ClearString loop which just fill in edi whihc is at finalOuput with 0 and add null char when done.Then go to checkReplay which loops until Y/y or N/n is entered. Y to replay 
; and N to enter. 

;Updated Program Overview 
;What is now added in 2 loop to update the array and empty it.Now we have to covnert finalOuput to uppercase and loop it. As long is 0 not encountered in al contnue if it is convert it to an int
;move it to the eax and sub it by 67 to get the index val save it and move it to edx.From edi add it to edx*4 and put val at that spot in eax, increment and put it back in.
;Then inc esi for next spot and do it till its done.Print out the data then go to the loop that clears it. ecx is 0 and edi in arrayL if ecx is 26 if eqaul end loop and go to replay.
;Else move eax to 0 and move it into each part of the the array and incrment everyhting till the loop terminates.

INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib



.data

inputPrompt BYTE "Enter a string MAX 100 Characters: ",0                            ;All these are strings that are used as prompts throughout the program
output1 BYTE "The string you entered is: ",0
output2 BYTE "The string with no special characters: ",0
replayPrompt BYTE "Do you want to play again (Y/N)IF YOU DONT NOT PUT IN Y OR N THIS PROMPT WILL REPEAT TILL IT IS DONE: ",0
endPrompt BYTE "You have exited the program",0

userInput BYTE 100 DUP(0)                           ;Set userInput string with 100 chars
finalOutput BYTE SIZEOF userInput DUP('#')          ;Finaloutput string set to nothing and has size of the user input

counterPrompt BYTE "A B C D E F G H I J K L M N O P Q R S T U V W X Y Z"        ;Prompt to show a-z


arrayL DWORD 26 DUP(0)              ;Array set up and empy with 26 spaces
updateIndexVal DWORD ?              ;Holds index for array





.code                                       ;Start Program
main PROC

 
    Start:                                  ;Flag to start the program

        call Crlf                           ;Puts gap in output
        
        mov edx,OFFSET inputPrompt          ;Set edx to a string
        call WriteString                    ;Then write out the string


        call Crlf                           ;Prints out gap in output

        mov edx,OFFSET userInput            ;Set edx to input prompt
        mov ecx,SIZEOF userInput            ;Set ecx to size of userInput which is 100 and used to enter for input is it goes over the input over 100 chars is ignored
        call ReadString                     ;Reads string and stores it in userInput
        

        call Crlf                           ;Prints out gap in output

        mov edx,OFFSET output1              ;Set edx for output1 prompt
        call WriteString                    ;Print out prompt
        mov edx,OFFSET userInput            ;Set edx to input string
        call WriteString                    ;Write out the string



        mov ecx,0                           ;Set ecx to 0
        mov esi,OFFSET userInput            ;Set esi to userInput
        mov edi,OFFSET finalOutput          ;Set edi to finalOutput

            CompressString:                 ;Loop to Compress String
           
                mov al,[esi]                ;Take esi value and put in al

                   cmp al,0                 ;If its 0 it mean end null char 
                   je Done                  ;So go to Done


                CheckUpperOrLower:          ;Loop to check if its a valid letter
                 
                    cmp al,65               ;Compare al to 65
                    jb Skip                 ;If its below 65 Skip
                    
         
                    cmp al,90               ;Compare al to 90
                    jbe CopyString          ;If its below 90 or equal and since in prev line we now have a value from 65 or above right now go to copy it
                                      
                     cmp al,97              ;Compare al to 97
                     jb Skip                ;If its below 97 and we know this value is not in the 65-90 at this point skip

                     cmp al,122             ;Compare al to 122
                     jbe CopyString         ;If its below or equal to 122 and we know by now the val is between 97 or above Copy it to the string
                     ja Skip                ;If its above Skip. (This was for certain speical symbols that did not get filtered)


                CopyString:                 ;Loop to copy the given string
                    
                    mov [edi],al            ;Mov the al val to edi
                    inc ecx                 ;Increment ecx for count
                    inc esi                 ;Increment esi to go to next spot in esi
                    inc edi                 ;Increment edi to go to next spot in edi
                    jmp CompressString      ;Jump back to the next spot

                Skip:                       ;Loop to skip non alphabetic chars
                    
                    inc ecx                 ;Increment ecx for counter
                    inc esi                 ;Increment esi to next value to compare
                    jmp CompressString      ;Loop again

                
            Done:                           ;End when null space is encountered

          mov byte ptr [edi], 0             ;Add null temrinating char to new string

  
          mov ecx,0                         ;Set ecx to 0


          call Crlf                         ;Prints gap in output

          mov edx,OFFSET output2            ;Set edx to output2
          call WriteString                  ;Write out the string

          mov edx,OFFSET finalOutput        ;Set edx to compressed string we made
          call WriteString                  ;Write out the string


          INVOKE Str_ucase,ADDR finalOutput   ;Convert this string to uppercase
          
          mov eax,0                         ;Set eax to 0
          mov esi,OFFSET finalOutput        ;Set esi to finalOutput
          mov edi,OFFSET arrayL             ;Set edi to arrayL

          CheckL:                           ;Start loop to check letters
            
            mov al,[esi]                    ;Get esi value in al
            cmp al,0                        ;If 0 end since that trigger null char
            je DoneL                        ;If its equal quit loop

            movzx eax, al                   ;Mov al to iny value of
            sub eax,65                      ;Subtract by 65 to find 0-25 index

             
           mov updateIndexVal,eax           ;Store it in IndexVal 

            mov edx,updateIndexVal          ;Put that val in edx


            mov eax,[edi + edx*4]           ;Put val in edi + edx*4 in eax
            inc eax                         ;Increment the val by 1

            mov [edi + edx*4],eax           ;Then move the new val into the array

            
            inc esi                         ;Increment esi
            jmp CheckL                      ;Do the process again

          DoneL:                    


          call Crlf               ;Prints out gap in output

          mov edx,OFFSET counterPrompt  ;Print out the letter headings 
          call WriteString           

        call Crlf               ;Prints out gap in output


        mov ecx,0                   ;Set ecx to 0
        mov edi,OFFSET arrayL       ;Set edi to arrayL
        LetterCheck:                ;Loop to print it all
                cmp ecx,26          ;Compare to 26
                jge DonePrint       ;If its greater or equal than end print

                mov eax,arrayL[ecx*4]       ;Set eax,to array val
                call WriteDec               ;Write the decimal

                mov al," "                  ;Set al to a space
                call WriteChar              ;Write the space

                   
                inc ecx                     ;Increment ecx
                jmp LetterCheck             ;Redo the loop

        DonePrint:

        mov ecx,0                       ;Set ecx to 0
        mov edi,OFFSET arrayL           ;Set edi to arrayL
        ClearArray:                     ;Loop to clear array
                
                cmp ecx,26              ;Compare it to 26
                je DoneArray            ;End if its the same

                mov eax,0               ;Set eax to 0
                mov [edi+ecx*4],eax     ;Fill array with 0

                inc ecx                 ;Inc ecx
                jmp ClearArray          ;Redo array

          DoneArray:



          mov edi,OFFSET finalOutput        ;Set edi to the compressed string we made
          mov al,0                          ;Set al to 0
          ClearLoop:                        ;Loop to clear the string for future input

            if_0:                           ;If null is encountered
                cmp byte ptr [edi],0        ;Add null char
                jmp CheckReplay             ;Jump to CheckReplay

            mov [edi],al                    ;If that does not happen teh mov 0 into edi
            inc edi                         ;Incrmeent edi by 1 to get to next spot
            jmp ClearLoop                   ;Redo what we just did till done

          CheckReplay:                      ;Checkreplay Loop

             call Crlf                      ;Add gap in output

            mov edx,OFFSET replayPrompt     ;Set edx to replay prompt
            call WriteString                ;Write it out
            call ReadChar                   ;Read char and store in al
            
        
                cmp al,'Y'                  ;Compare to Y
                je Start                    ;Go to start   

                cmp al,'y'                  ;Compare to y
                je Start                    ;Go to start

                
                cmp al,'N'                  ;Compare to N
                je EndMain                  ;Go to EndMain

                cmp al,'n'                  ;Compare to n
                je EndMain                  ;Go to EndMain 


               jmp CheckReplay              ;If not these options prompt will repast till it is

   
                     
          EndMain:                          ;End of the program logic

         call Crlf                          ;Prints gap in output

          mov edx,OFFSET  endPrompt         ;Set edx to end prompt
          call WriteString                  ;Write the prompt out
          


    INVOKE ExitProcess,0                    ;End the program

main ENDP

END main
