
INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib


.data


RuleP BYTE "WELCOME TO BLACK JACK",0
RuleP1 BYTE "THE PLAYER AND DEALER WILL BE GIVEN 2 RANDOM CARDS.THE PLAYER WILL LOOK AT THEIR CARDS FIRST.",0
RuleP2 BYTE "THE GOAL IS TO BE THE CLOSEST TO OR AT 21.THE PLAYER CAN HIT AND GET ANOTHER CARD TO GET CLOSER OR STAND AND LET THE DEALER HAVE THEIR TURN.",0
RuleP3 BYTE "IF PLAYER TOTAL CARD VALUES ARE GREATER THAN 21 THEY BUST AND LOSE.",0
RuleP4 BYTE "AFTER THE PLAYER STAND THE DEALER LOOKS AT THEIR CARDS IF THE VAL IS LESS THAN 17 THEY MUST HIT TILL DONE SO",0
RuleP5 BYTE "IF THEY GO ABOVE 21 THEY BUST AND THE PLAYER WINS.IF THEY DO NOT BUST AND HAVE A VAL HIGHER THAN OR EQUAL TO 17.",0
RuleP6 BYTE "IF NEITHER HAVE BUSTED THEN COMAPRE BOTH TOTAL CARD VAL.DEALER HAS MORE HOUSE WINS.PLAYER HAS MORE PLAYER WINS.IF THEIR EQUAL IT A TIE"
CardVals BYTE "THE CARD VALS GO LIKE THIS: 2-10 HAVE VALUES 2-10. ALL FACE CARDS EXCEPT THE ACE HAS THE VAL 10.THE ACE CAN BE 1 OR 11 DEPENDING OF CURRENT CARDS."
SuitR BYTE "THE SUIT DOES NOT AFFECT THE VALUE.",0




replayP BYTE "DO YOU WANT TO PLAY AGAIN? IF YES (Y/y) OR NO (N/n).IF (Y/y) AND (N/n) IS NOT INPUTED IT REPROMPTED TILL DONE SO (EXPECT A DELAY WITH REPLAY): ",0
endPro BYTE "PROGRAM IS OVER",0



PlayerP BYTE "PLAYER",0
DealerP BYTE "DEALER",0

DeckP BYTE "Here is the current deck you have: ",0
TotalC BYTE "Here is the total value for your cards: ",0
HitorStandP BYTE "Do you want to Hit(H/h) or Stand(S/s): ",0

ComparingCards BYTE "COMPARING CARDS: ",0

PlayBust BYTE "PLAYER BUSTED,HOUSE WINS",0
PlayWin BYTE "PLAYER WIN",0
DealerBust BYTE "HOUSE BUST,PLAYER WIN",0
DealerWon BYTE "HOUSE WIN",0
TieP BYTE "ITS A TIE",0



cardNum DWORD ?
suitNum DWORD ?


DP BYTE "Dealers Hand Val: ",0
PP BYTE "Players Hand Val: ",0

CardP BYTE "Here are the players cards (Suit Number/Face): ",0
CardD BYTE "Here are the dealers cards (Suit Number/Face): ",0


JackP BYTE "Jack",0
KingP BYTE "King",0
QueenP BYTE "Queen",0
AceP BYTE "Ace",0

ClubP BYTE "Club",0
SpadesP BYTE "Spade",0
HeartsP BYTE "Heart",0
DiamondsP BYTE "Diamonds",0


playerStand DWORD 1
storeEDIP DWORD 0
storeEDID DWORD 0

playerTotalVal DWORD 0
dealerTotalVal DWORD 0
AceDec DWORD 0

  


PlayerTotalCards BYTE 200 DUP(' '),0
DealerTotalCards BYTE 200 DUP(' '),0



.code                                           
main PROC                                        ;Start Program
       
       StartBlackJack:
            
            call Randomize

            call Crlf
            call Crlf

            mov edx,OFFSET RuleP
            call WriteString

            call Crlf

            mov edx,OFFSET RuleP1
            call WriteString

            call Crlf

            mov edx,OFFSET RuleP2
            call WriteString

            call Crlf

            mov edx,OFFSET RuleP3
            call WriteString

            call Crlf

            mov edx,OFFSET RuleP4
            call WriteString

            call Crlf

            mov edx,OFFSEt RuleP5
            call WriteString

            call Crlf

            mov edx,OFFSET RuleP6
            call WriteString

            call Crlf

            mov edx,OFFSET CardVals
            call WriteString

            call Crlf

            mov edx,OFFSET SuitR
            call WriteString

            call Crlf
            call Crlf

            PlayerInititalCards:
                
                mov playerStand,1

                call GenNums

                call CalculateCardSums

                mov edi,OFFSET PlayerTotalCards
                add edi,storeEDIP
                call AddCard

                mov eax,1000
                call delay

                call GenNums

                call CalculateCardSums

                mov edi,OFFSET PlayerTotalCards
                add edi,storeEDIP
                call AddCard

            DealerInitialCards:

                mov playerStand,0

                call GenNums

                call CalculateCardSums

                mov edi,OFFSET DealerTotalCards
                add edi,storeEDID
                call AddCard

                mov eax,1000
                call delay

                call GenNums

                call CalculateCardSums

                mov edi,OFFSET DealerTotalCards
                add edi,storeEDID
                call AddCard

                mov playerStand,1

            Player:

                call Crlf    
                call Crlf
                
                mov edx,OFFSET PlayerP
                call WriteString

                call Crlf

                mov edx,OFFSET DeckP
                call WriteString

                call Crlf

                mov edx,OFFSET PlayerTotalCards
                call WriteString

                call Crlf

                mov edx,OFFSET TotalC
                call WriteString
                mov eax,playerTotalVal
                call WriteDec

                call Crlf

                HitorStandPL:
                    
                    cmp playerTotalVal,21
                    jg PlayerLose
                    je MoveD
                    
                    mov edx,OFFSET HitorStandP
                    call WriteString
                    call ReadChar

                    cmp al,'H'
                    je AddingP

                    cmp al,'h'
                    je AddingP

                    cmp al,'S'
                    je MoveD

                    cmp al,'s'
                    je MoveD

                    jmp HitorStandPL

                    AddingP:
                        
                        call GenNums

                        call CalculateCardSums

                        mov edi,OFFSET PlayerTotalCards
                        add edi,storeEDIP
                        call AddCard

                        jmp Player

                    MoveD:
                         mov playerStand,0
                         
                         

            Dealer:
                
                call Crlf
                call Crlf
                
                mov edx,OFFSET DealerP
                call WriteString

                call Crlf

                mov edx,OFFSET DeckP
                call WriteString

                call Crlf

                mov edx,OFFSET DealerTotalCards
                call WriteString

                call Crlf
               
                mov edx,OFFSET TotalC
                call WriteString
                mov eax,dealerTotalVal
                call WriteDec
                
                call Crlf

                HitorStandDL:
                    cmp dealerTotalVal,21
                    jg DealerLoss
                    je CompHand

                    cmp dealerTotalVal,17
                    jl AddCardDL
                    jge CompHand


                    AddCardDL:

                        call GenNums

                        call CalculateCardSums

                        mov edi,OFFSET DealerTotalCards
                        add edi,storeEDID
                        call AddCard

                        jmp Dealer

                  
                             
            CompHand:
                
                cmp dealerTotalVal,21
                jg DealerLoss

                call Crlf

                mov edx,OFFSET ComparingCards
                call WriteString

                call Crlf
                
                call Crlf

                mov edx,OFFSET CardP
                call WriteString

                call Crlf

                mov edx,OFFSET PlayerTotalCards
                call WriteString

                call Crlf

                mov edx,OFFSET PP
                call WriteString

           

                mov eax,playerTotalVal
                call WriteDec

                call Crlf

                mov edx,OFFSET CardD 
                call WriteString

                call Crlf

                mov edx,OFFSET DealerTotalCards
                call WriteString

                call Crlf

                mov edx,OFFSET DP
                call WriteString
                
                mov eax,dealerTotalVal
                call WriteDec

                call Crlf

                mov eax,playerTotalVal

                cmp eax,dealerTotalVal
                je Tie
                jg PlayerWins
                jl DealerWin


                
      

            PlayerWins:
                
                call Crlf

                mov edx,OFFSET PlayWin
                call WriteString 
                
                jmp Replay


            DealerWin:
                
                call Crlf

                mov edx,OFFSET DealerWon 
                call WriteString

                call Crlf 

                jmp Replay



            Tie:
                
                call Crlf

                mov edx,OFFSET TieP
                call WriteString

                call Crlf

                jmp Replay

            DealerLoss:
                
                call Crlf

                mov edx,OFFSET DealerBust
                call WriteString

                call Crlf

                jmp Replay
                
                

            PlayerLose:
                
                call Crlf

                mov edx,OFFSET PlayBust
                call WriteString

                call Crlf

                jmp Replay

            
                
                   
          
       ;THIS PART OF THE PROGRAM THAT DOES REPLAY OR END THE PROGRAM

        Replay:                                 ;Replay Loop
            
            mov cardNum,0
            mov suitNum,0
            mov playerStand,1
            mov storeEDIP,0
            mov storeEDID,0
            mov playerTotalVal,0
            mov dealerTotalVal,0

            mov esi,OFFSET PlayerTotalCards
            mov edi,OFFSET DealerTotalCards
            call ClearDecks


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

        cmp playerStand,1
        je NewEcxP

        NewEcxD:
            mov ecx,storeEDID
            jmp BeginCard

        NewEcxP:
            mov ecx,storeEDIP
            jmp BeginCard


       BeginCard:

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
                inc ecx

                jmp AddSuit
           
               AddSpace:
                    
                    mov al,' '
                    mov [edi],al

                    inc edi
                    inc ecx
                    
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
                    

                mov [edi],al

                inc edi
                inc ecx

                mov al,','
                mov [edi],al

                inc edi
                inc ecx

                jmp  DoneFinalCardL   


                Set10:

                    mov al,'1'
                    mov [edi],al

                    inc edi
                    inc ecx

                    mov al,'0'
                    mov [edi],al

                    inc edi
                    inc ecx

                    mov al,','
                    mov [edi],al

                    inc edi
                    inc ecx

                    jmp DoneFinalCardL
                    
            FinalCard:
               
        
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
                    inc ecx

                    jmp FinalCard


                    AddColonF:
                        
                        mov al,','
                        mov [edi],al

                        inc ecx
                       
                DoneFinalCardL:

            cmp playerStand,1
            je UpdateEcxP

            UpdateEcxD:
                mov storeEDID,ecx
                jmp EndCard

           UpdateEcxP:
               mov storeEDIP,ecx
               jmp EndCard

        EndCard:
     
        pop eax
        pop ecx
        pop esi
        pop edi

        ret

   AddCard ENDP






   ;THIS FUNCTION TAKE THE TOTAL OF THE CRAD GIVEN AND UPDATES IT INCLUDING THE ACE HWERE IT DECIDES 1 OR 11

   CalculateCardSums PROC
    
    push eax

        cmp playerStand,1
        je PlayerTotal

        DealerTotal:
            mov eax,dealerTotalVal
            jmp CalT

        PlayerTotal:
            mov eax,playerTotalVal

        CalT:
            

        cmp cardNum,10
        jle Enter2to10

        cmp cardNum,14
        jl EnterFaceCardVals

        mov AceDec,eax

        mov eax,21
        sub eax,AceDec

        cmp eax,11
        jl Add1
        jgE Add11


        Add11:
            mov eax,AceDec
            add eax,11
            jmp UpdateTotal

        Add1:
            mov eax,AceDec
            add eax,1
            jmp UpdateTotal

        EnterFaceCardVals:
            add eax,10
            jmp UpdateTotal

        Enter2to10:
            add eax,cardNum
            jmp UpdateTotal


        UpdateTotal:
            
            cmp playerStand,1
            je UpdatePlayerTotal

            mov dealerTotalVal,eax
            jmp FinalTotal

            
            UpdatePlayerTotal:
                mov playerTotalVal,eax


        FinalTotal:


    pop eax

    ret

   CalculateCardSums ENDP

    ClearDecks PROC

        push esi
        push edi

        Loop1:
            mov al,[esi]
            cmp al,0
            je ENDL1

            mov al,' '
            mov [esi],al

            inc esi

            jmp Loop1

        ENDL1:

        Loop2:
            
            mov al,[edi]
            cmp al,0
            je ENDL2

            mov al,' '
            mov [edi],al

            inc edi

            jmp Loop2
        ENDL2:

        pop esi
        pop edi

        ret

    ClearDecks ENDP


main ENDP

END main 
