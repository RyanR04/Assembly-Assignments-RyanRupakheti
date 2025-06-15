
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 2 Pt 1
;Swaping the values next to each other
;6 / 14 / 2025


;Program Overview
;In data we have multiple prompt vars with 6 unknows to store and convert the input.The main program starts with asking for input and reading it if invalid input is in eax is still 0
;If it is 0 then it goes back to that part of the program.Once all of that is done with the stored values from eax we output each and user WriteDec by moving stored val back in eax.
;Then we take the hours and multiply by 60 and take minutes and add them to the hoursconversion, we allso take seocnds and divde by 60 and add the values other than the remaidner to it. 
;Then if seconds is greater than 0 we need to use the min calculation and multiply by 60.Since the reminder of seconds is not included from seconds.
;If more than 0 than add the sInput it to the total convert and print it out. The prompt user to do again if Y or y redo if N or n stop.




INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib


.data

hPrompt BYTE "Enter the number of hours: ",0         ;These are all the intial prompts that will asks for input from hours,mins,and secs
mPrompt BYTE "Enter the number of minutes: ", 0
sPrompt BYTE "Enter the number of seconds: ", 0

hInput DWORD ?                      ;These will store unknowm values based on input from the eax register for hours,mins,and secs
mInput DWORD ?
sInput DWORD ?

rethPrompt BYTE "The number of hours entered: ",0   ;These string show the user what they inputed
retsPrompt BYTE "The number of minutes entered: ",0
retmPrompt BYTE "The number of seconds entered: ",0


hConvert DWORD ?  
sConvert DWORD ?
tConvert DWORD ?

prompt BYTE "THE NUMBER OF MIN: ",0             ;These are the finalprompt that tells the user the number of minutes and seconds
prompt1 BYTE "THE NUMBER OF SECONDS: ",0

invalidP BYTE "Please enter a numeric value: ",0    ;This the invalid prompt when no numeric valid is not entered 


fPrompt BYTE "Try Again (y/n): ",0      ;This is the try again prompt at the end



;Start program

.code
main PROC

 

HourConverter:              ;Start hour converter

        call Crlf               ;Prints out gap in output

    Restart1:           ;restart only with invalid input

        mov edx, OFFSET hPrompt  ;Set edx to hPrompt
        call WriteString         ;This will write string to console
        call ReadInt             ;Read input as int and stores it in eax
        mov hInput,eax           ;This store the hour input in a new var

        cmp eax,0               ;If eax is 0 that emans no itneger input also if the input invalid ReadInt 
        je Restart1            ;Jump back to restart 1 which will only move past when numeric input in only

    Restart2:               ;restart only with invalid input

        mov edx, OFFSET mPrompt  ;Set edx to mPrompt
        call WriteString         ;This will write string to console
        call ReadInt             ;Read input as int and stores it in eax
        mov mInput,eax           ;This store the min input in a new var

        cmp eax,0               ;If eax is 0 that emans no itneger input also if the input invalid ReadInt 
        je Restart2           ;Jump back to restart 1 which will only move past when numeric input in only

    Restart3:               ;restart only with invalid input

        mov edx, OFFSET sPrompt   ;Set edx to sPrompt
        call WriteString          ;This will write string to console
        call ReadInt              ;Read input as int and stores it in eax
        mov sInput,eax            ;This store the sec input in a new var

        cmp eax,0               ;If eax is 0 that emans no itneger input also if the input invalid ReadInt 
        je Restart3            ;Jump back to restart 1 which will only move past when numeric input in only

    

     call Crlf                  ;Prints gap in output


     mov edx,OFFSET rethPrompt  ;Set edx to rethPrompt
     call WriteString           ;This will write the string to the console
     mov eax,hInput             ;Move hInput into eax
     call WriteDec              ;Outputs the val in eax
     call Crlf                  ;Creates newline charcter to add spacing to input


     mov edx,OFFSET retmPrompt  ;Set edx to rethPrompt
     call WriteString           ;This will write the string to the console
     mov eax,mInput             ;Move hInput into eax
     call WriteDec              ;Outputs the val in eax
     call Crlf                  ; Creates newline charcter to add spacing to input

     mov edx,OFFSET retsPrompt  ;Set edx to rethPrompt
     call WriteString           ;This will write the string to the console
     mov eax,sInput             ;Move hInput into eax
     call WriteDec              ;Outputs the val in eax
     call Crlf                  ; Creates newline charcter to add spacing to input

     call Crlf                  ;Print out gap in input




     ;Convert to minutes

     mov eax,hInput             ;Put hInput in eax
     mov ebx,60                 ;Set ebx to 60
     mul ebx                    ;Muitlpies ebx with eax

     mov hConvert,eax           ;Store eax val in hConvert
     mov ebx,mInput             ;Set ebx to minutes
     add eax,ebx                ;Add eax and ebx
     mov tConvert,eax           ;Put the minutes into the tConvert

     mov eax,sInput             ;mov sInput val into eax
     mov ebx,60                 ;Set ebx to 60
     div ebx                    ;Divide eax with 60
     mov sConvert,eax           ;Put it into sConvert

     mov eax,tConvert           ;eax is tComvert value
     mov ebx,sConvert           ;ebx is sConvert
     add eax,ebx                ;Add them togther keep in eax


     mov edx,OFFSET prompt      ;Move edx to prompt
     call WriteString           ;This prints out the number fo mins
     call WriteDec              ;Print out the eax val
     call Crlf                  ;Print gap in output
   

     ;Convert to seconds

     ;First take tCoonvert which has the number of mins
     mov eax,tConvert           ;Set eax to tConvert
     mov ebx,60                 ;Set ebx to 60
     mul ebx                    ;Multiply eax with ebx
     mov tConvert,eax           ;Set tConvert with eax


    ifSecLessThan60:           ;If the seocnds amount less than 60 than the baove calculations is not inlcluding it

        cmp sInput,0            ;Compare the sInput to 0 becuase if it is our calculations correct
        je Done                 ;If greater jump to Done

            mov eax,tConvert     ;eax is tConvert
            mov ebx,sInput       ;ebx is sInput
            add eax,ebx          ;Add them togther and store in eax
     Done:


    

     mov edx,OFFSET prompt1     ;Move edx to prompt1
     call WriteString           ;Print it out
     call WriteDec              ;Print out the seconds value
     call Crlf                  ;Print out gap in input

     
     mov edx,OFFSET fPrompt     ;Now set edx to fPrompt
     call WriteString           ;Print it out
     call ReadChar              ;Read input as char and store in al

     cmp al,'Y'                 ;If al is Y
     je HourConverter           ;Restart converter

     cmp al,'y'                 ;If al is y
     je HourConverter           ;Restart converter


     cmp al,'N'                 ;If al is N
     je DoneConvert             ;jump to DoneConvert

     cmp al,'n'                 ;If al is n
     je DoneConvert             ;Jump to DoneConvert


   
DoneConvert:

;End Program


    
    INVOKE ExitProcess,0

main ENDP

END main
