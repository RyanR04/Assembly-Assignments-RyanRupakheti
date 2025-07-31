


INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data

replayP BYTE "DO YOU WANT TO PLAY AGAIN? IF YES (Y/y) OR NO (N/n).IF (Y/y) AND (N/n) IS NOT INPUTED IT REPROMPTED TILL DONE SO: ",0
endPro BYTE "PROGRAM IS OVER",0

CardP BYTE "Here are the players cards (Suit Number/Face): ",0
CardD BYTE "Here are the dealers cards (Suit Number/Face): ",0

TotalC BYTE "Here is the total value fo you cards: ",0

HitorStandP BYTE "Do you want to Hit(H/h) or Stand(S/s): ",0



cardNum DWORD ?
suitNum DWORD ?



JackP BYTE "Jack",0
KingP BYTE "King",0
QueenP BYTE "Queen",0
AceP BYTE "Ace",0

ClubP BYTE "Club",0
SpadesP BYTE "Spade",0
HeartsP BYTE "Heart",0
DiamondsP BYTE "Diamonds",0


playerStand DWORD 1
storeEDI DWORD 0

playerTotalVal DWORD 0
dealerTotalVal DWORD 0



PlayerTotalCards BYTE 200 DUP(' '),0
DealerTotalCards BYTE 200 DUP(' '),0






.code                                           
main PROC                                        ;Start Program

       call Randomize
       
    
       StartBlackJack:
            
            Player:


            Dealer:

   
                
                
          

         
            
                   
          
       ;THIS PART OF THE PROGRAM THAT DOES REPLAY OR END THE PROGRAM

        Replay:                                 ;Replay Loop

            call Crlf                           ;Prints gap in output

            mov edx,OFFSET replayP              ;Set edx to replayP
            call WriteString                    ;Print it out
            call ReadChar                       ;Read char input and store in al

            cmp al,'Y'                          ;Compare al with Y
            je StartBlackJack                   ;If equal jump to StartBlackJack
                          

            cmp al,'y'                          ;Compare al with y
            je StartBlackJack                   ;If equal jump to StartBlackJack

            cmp al,'N'                          ;Compare al with N
            je DonePro                          ;Jump to DonePro

            cmp al,'n'                          ;Compare al with n
            je DonePro                          ;Jump to DonePro

            jmp Replay                           ;If not Y/y or N/n continue till done so


        DonePro:                                ;DonePro Loop
            
            call Crlf                           ;Print gap in output

            mov edx,OFFSET endPro               ;Set edx to endPro
            call WriteString                    ;Print out the string

         

    
    
    INVOKE ExitProcess,0                         ;End the program 




    ;THIS FUCNTION BELOW GENERATES NUMBERS IN THE RANGE OF 2-15 FIRST FOR THE CARD VAL AND 1-4 FOR THE SUITS

    GenNums PROC                    ;Start of GenNums       
        
        push eax                    ;Push eax

                
            mov eax,13             ;Set eax to 14
            call RandomRange        ;Call RandomRange
            add eax,2               ;Add eax by 2 to get 2-14
            mov cardNum,eax         ;Store eax val in cardNum 


            mov eax,4               ;Set eax to 4
            call RandomRange        ;Call RandomRange
            inc eax                 ;Inc by one to get 1-4
            mov suitNum,eax         ;Store eax val in suitNum

        pop eax                     ;Pop eax
        
        ret                         ;Return

    GenNums ENDP                    ;End GenNums




    ;THIS FUNCTION TAKES THE GENERATED NUMBERS AND FIND CORRESPONDING CARD VALS

   AddCard PROC

        push eax
        push ecx
        push esi
        push edi

        cmp suitNum,1
        je ClubL

        cmp suitNum,2
        je SpadeL
        

        cmp suitNum,3
        je HeartsL

        cmp suitNum,4
        je DiamondsL


        ClubL:
            mov esi,OFFSET ClubP
            jmp AddSuit

        
        SpadeL:
            mov esi,OFFSET SpadesP
            jmp AddSuit
            

        HeartsL:
            mov esi,OFFSET HeartsP
            jmp AddSuit

        DiamondsL:
            mov esi,OFFSET DiamondsP
            jmp AddSuit


        AddSuit:
            
            mov edi,OFFSET PlayerTotalCards
            add edi,storeEDI

            AddSuitL:
                
                mov al,[esi]
                cmp al,0
                je AddSpace

                mov al,[edi]
                cmp al,0
                je DoneSuitL

                mov al,[esi]
                mov [edi],al

                inc esi
                inc edi
                inc storeEDI

                jmp AddSuitL
           
               AddSpace:
                    
                    mov al,' '
                    mov [edi],al

                    inc storeEDI
                    
            DoneSuitL:


            cmp cardNum,10
            jle NotFace

            cmp cardNum,11
            je JackC

            cmp cardNum,12
            je KingC

            cmp cardNum,13
            je QueenC

            cmp cardNum,14
            je AceC

            JackC:
                mov esi,OFFSET JackP
                jmp FinalCard

            KingC:
                mov esi,OFFSET KingP
                jmp FinalCard


            QueenC:
                mov esi,OFFSET QueenP
                jmp FinalCard

            AceC:
                mov esi,OFFSET AceP
                jmp FinalCard

          NotFace:
            
                cmp cardNum,10
                je Set10

                mov eax,cardNum
                add al,48

         
                ;This should work
                    
                mov edi,OFFSET PlayerTotalCards
                add edi,storeEDI

                mov [edi],al

                inc edi
                inc storeEDI

                mov al,','
                mov [edi],al

                inc edi
                inc storeEDI

                jmp  DoneFinalCardL   


                Set10:

                    mov edi,OFFSET PlayerTotalCards
                    add edi,storeEDI

                    mov al,'1'
                    mov [edi],al

                    inc edi
                    inc storeEDI

                    mov al,'0'
                    mov [edi],al

                    inc edi
                    inc storeEDI

                    mov al,','
                    mov [edi],al

                    inc edi
                    inc storeEDI

                    jmp DoneFinalCardL
                    
            FinalCard:
                
                mov edi,OFFSET PlayerTotalCards
                add edi,storeEDI

                FinalCardL:
                    
                    mov al,[esi]
                    cmp al,0
                    je AddColonF

                    mov al,[edi]
                    cmp al,0
                    je DoneFinalCardL

                    mov al,[esi]
                    mov [edi],al

                    inc esi
                    inc edi
                    inc storeEDI

                    jmp FinalCardL


                    AddColonF:
                        
                        mov al,','
                        mov [edi],al

                        inc storeEDI
                       
                DoneFinalCardL:

                
                

        pop eax
        pop ecx
        pop esi
        pop edi

        ret

   AddCard ENDP



main ENDP

END main 
