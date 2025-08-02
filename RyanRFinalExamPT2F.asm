;Ryan Rupakheti
;CSC 2025, Section X42,Final Exam Pt2
;Black Jack
;8 / 1 / 2025


;Program Overview
;I have a data section with mutiple used sgtrings in the program.I have memory vars for the suit and card vals, a playerstand val to see who is doing things in the program.
;I have vars storeEDID and storeEDIP to sotre the index to add cards to the deck.Two empty strings which will store the user and dealer separate deck. Two vars to store the
;total of the user and dealers current cards. Aswell as AceConvert to help with deciding the value 11 or 1.The program starts with with a loop, call randomize,and the set playerStand to 1.
;Then Print out the rules of the game.The use my GenNums fucntion to get 2 random nums one for suit and one for value set edi to a certain string and add it by an offset stored in storeEDID or storeEDIP
;Also before we did what i just descirbed after GenNums we call CalculateCardSums to get their values. Then we do all the edi stuff and then call AddCards whihc converts the numbers to card values.
;Then adds it to the string we set edi to. This is basically how i add cards throughout the program for both hands and calculate their values. Initaaly i add i one seconds delay so the random seed
;changes to get each hands intial cards. Once that is done we go to player display everything first then ask the user to hit of stand with H/h and S/s if neither chossen it prompted till done so.
;If they have 21 then the prompt is skipped and the dealer goes as there not point to ask to stand or hit.
;If they hit we go to a loop call GenNums, then CalculateCardSUms, then call Addcard and display everything compare the vals to 21 to find a bust and if not ask to hit again.Now if stand is choosen
;set playerstand to 0 do the same process but becuase the dealer really doesn't have choices the decisons will automtically happen til one they have a hand greater or equal to 17 or bust.
;If the dealer get 21 it automaticaly going to Comphand since no point to hit or stand.
;If they do not bust we go to comp hand where we comapre both hands if the dealer greater dealer win loop tiggered if user wins layer loop triggered and if it  tie tie loop is triggered.
;Each loop has the a string printed out that tells who won. Once this is done the Replay loop is triggered and we reset all needed vars and clear both strings hold the hand vals.
;The ask the user to play again Y/y or end the program N/n. If neither choosen reprompt till do so.If Y/y do it all again if N/n tell user prgram ended and terminate

;UPDATED PART
;I added a new function sicne i did not have logic to chnage an ACE valued at 11 already to a one the new ConvertAce is called after CalculateCArdSums. A new var playerAce and dealerACE
;Store a one if there a Ace that can be converted.If that the case the funcitons comapres if the total of the hand is under 21 if so ACE retains value and playerACE is at 0.If not sub the totalVal by 10
;Then convert playerACe and dealerACE by 0.I only sub by 10 becuase if the ACE has to be one the calculateSum logic already handles it to be 1 or to be 11 when needed.This functions is only needed to make
;it go back to 1 when benficial. This is call after all CalculateTotalSum fucntions in the program.Also this convert only happens when the prev ace val is set to 11 so playerAce and dealerAce is only 1 when ace is used as
;11 since if it was 1 it was to close to be used anway



INCLUDE C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.inc
INCLUDELIB C:\Users\pal_b\Documents\IRVINE\Irvine\Irvine32.lib




.data


RuleP BYTE "WELCOME TO BLACK JACK.(BE AWARE THAT THE PROGRAM HAS DELAYS SO FOR REPLAYS)",0                      ;These string here explain the game rules each time the program starts or restarts
RuleP1 BYTE "BOTH PLAYERS WILL INTIALLY BE GIVEN 2 RANDOM CARDS.THE GOAL IS TO BE THE CLOSESTS TO OR AT 21",0
RuleP2 BYTE "THE PLAYER LOOKS AT THEIR CARDS FIRST AND DECIDES TO HIT(GET ANOTHER CARD) OR STAND(NO MORE CARDS)",0
RuleP3 BYTE "IF THE PLAYER HITS AND THEIR CARD VALUES IS OVER 21 THEY BUST AND LOSE.IF THEY STAND IT'S THE DEALERS TURN",0
RuleP4 BYTE "THE DEALER LOOKS AT THEIR CARDS.IF THEY TOTAL TO LESS THAN 17 THE DEALER MUST HIT UNITL IT HIGHER OR EQUAL TO 17",0
RuleP5 BYTE "IF THE DEALER HAS A VALUE HIGHER THAN 21 THEY BUST.IF THEY DON'T BUST THEN ONCE THEY GET A VAL HIGHER OR EQUAL TO 17 THEY STAND",0
RuleP6 BYTE "WHEN THE DEALER STANDS THAT IS WHEN THE PLAYER AND DEALER COMPARE HANDS.WHICHEVER HAND IS THE CLOSEST VALUE TO 21 WIN.IF EQUAL ITS A TIE",0
CardVals BYTE "CARDS VALUED 2-10 HAVE VALUES 2-10.IF IT IS AN ACE IT HAS A VALUE 11 OR 1 DEPENDING ON CONVIENENCE.ALL OTHER FACE CARDS HAVE VALUES OF 10",0
SuitR BYTE "THE SUIT WILL NOT CHANGE THE VALUE OF THE CARD.ALSO THE DEALER WILL AUTOMATICALLY HIT AND STAND",0



replayP BYTE "DO YOU WANT TO PLAY AGAIN? IF YES (Y/y) OR NO (N/n).IF (Y/y) AND (N/n) IS NOT INPUTED IT REPROMPTED TILL DONE SO (EXPECT A DELAY WITH REPLAY): ",0  ;This string is for replay prompt
endPro BYTE "PROGRAM IS OVER",0     ;This string tells user the program is over



PlayerP BYTE "PLAYER",0     ;This indicates the players turn when printed
DealerP BYTE "DEALER",0     ;This indicates the Delears turn when printed

DeckP BYTE "Here is the current deck you have: ",0              ;This prompt is used to display current players cards
TotalC BYTE "Here is the total value for your cards: ",0        ;This prompt is used to display the tola val of the current players cards
HitorStandP BYTE "Do you want to Hit(H/h) or Stand(S/s): ",0    ;This prompt is for hit and stand 

ComparingCards BYTE "COMPARING CARDS: ",0                       ;Indicates that it the part to comapare cards in the game

PlayBust BYTE "PLAYER BUSTED,HOUSE WINS",0                      ;If player bust this is printed
PlayWin BYTE "PLAYER WIN",0                                     ;If player winds this is printed
DealerBust BYTE "HOUSE BUST,PLAYER WIN",0                       ;If dealer bust this is printed
DealerWon BYTE "HOUSE WIN",0                                    ;If dealer wins this is printed
TieP BYTE "ITS A TIE",0                                         ;This is pritned if the dealer or player ties


cardNum DWORD ?                                                 ;Store the genrated cardNum val
suitNum DWORD ?                                                 ;Store the generated suitNum val


DP BYTE "Dealers Hand Val: ",0                                  ;Prompt to display dealer hand value
PP BYTE "Players Hand Val: ",0                                  ;Prompt to players dealer hand value

CardP BYTE "Here are the players cards (Suit Number/Face): ",0      ;This is used in the comapre hand part showing all final card for the player
CardD BYTE "Here are the dealers cards (Suit Number/Face): ",0      ;This is used in the comapre hand part showing all final card for the dealer


JackP BYTE "Jack",0       ;These strings are used to print the face cards val throughout the program
KingP BYTE "King",0
QueenP BYTE "Queen",0
AceP BYTE "Ace",0

ClubP BYTE "Club",0     ;These strings are used to print the suit of cards throughout the program
SpadesP BYTE "Spade",0
HeartsP BYTE "Heart",0
DiamondsP BYTE "Diamonds",0


playerStand DWORD 1     ;This is used like a flag througout the program to tell the program and fucntions whose turn it is
storeEDIP DWORD 0       ;Pointer val use to add cards to PlayerTotalsCards string
storeEDID DWORD 0       ;Pointer val used to add cards to DealerTotalsCards string

playerTotalVal DWORD 0  ;This will store the total amount of the players cards
dealerTotalVal DWORD 0  ;This will store the toal amount of the dealers cards
AceDec DWORD 0          ;This is used to store totla val when deciding to use 1 or 11

  
PlayerTotalCards BYTE 200 DUP(' '),0        ;String that will be used to print out all user current cards throughout the program for the player
DealerTotalCards BYTE 200 DUP(' '),0        ;String that will be used to print out all user current cards throughout the program for the dealer

playerACE DWORD 0               ;Mem var to see if player has ace val of 11
dealerACE DWORD 0               ;Mem var to see if player has ace val of 11



.code                                           
main PROC                                        ;Start Program
       
       StartBlackJack:                           ;StartBlackJack loop
            
            call Randomize                       ;Call Randomize

            call Crlf                            ;Print gap
            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP                 ;Set edx RuleP
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP1                ;Set edx RuleP1
            call WriteString                     ;Print it out  

            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP2                ;Set edx RuleP2
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP3                ;Set edx RuleP3
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP4                ;Set edx RuleP4
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSEt RuleP5                ;Set edx RuleP5
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSET RuleP6                ;Set edx RuleP6
            call WriteString                     ;Print it out
                
            call Crlf                            ;Print gap

            mov edx,OFFSET CardVals              ;Set edx CardVals
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap

            mov edx,OFFSET SuitR                 ;Set edx SuitR
            call WriteString                     ;Print it out

            call Crlf                            ;Print gap
            call Crlf                            ;Print gap

            PlayerInititalCards:                 ;PlayerInitialCards Loop
                
                mov playerStand,1                ;Set playerStand to 1

                call GenNums                     ;Call GenNums

                call CalculateCardSums           ;Call CalculateCardSums

                call ConvertACE                  ;Call ConvertAce

                mov edi,OFFSET PlayerTotalCards   ;Set edi PlayerTotalCards
                add edi,storeEDIP                 ;Add by storeEDIP
                call AddCard                      ;Call AddCard

                mov eax,1000                      ;Set eax to 1000
                call delay                        ;Delay program by 1 sec

                call GenNums                      ;call GenNums

                call CalculateCardSums            ;call CalculateCardSums

                call ConvertACE                 ;Call ConvertAce

                mov edi,OFFSET PlayerTotalCards   ;Set edi PlayerTotalCards
                add edi,storeEDIP                 ;Add edi by storeEDIP
                call AddCard                      ;Call AddCard

            DealerInitialCards:                   ;DealerIntitalCards Loop

                mov playerStand,0                 ;Set playerStand with 0

                call GenNums                      ;Call GenNums

                call CalculateCardSums            ;Call CalculateCardSums  

                call  ConvertACE                  ;Call ConvertAce

                mov edi,OFFSET DealerTotalCards   ;Set edi DealerTotalCards
                add edi,storeEDID                 ;Add edi with storeEDID
                call AddCard                      ;Call AddCard

                mov eax,1000                      ;Set eax by 1000
                call delay                        ;Call Delay

                call GenNums                      ;Call GenNums

                call CalculateCardSums            ;Call CalculateCardSums

                call  ConvertACE                  ;Call ConvertAce

                mov edi,OFFSET DealerTotalCards   ;Set edi DealerTotalCards
                add edi,storeEDID                 ;Add edi by storeEDID
                call AddCard                      ;Call AddCard

                mov playerStand,1                 ;Set playerStand with 1

            Player:                               ;Player Loop

                call Crlf                         ;Print gap out
                call Crlf                         ;Print gap out
                
                mov edx,OFFSET PlayerP            ;Set edx PlayerP
                call WriteString                  ;Print it out

                call Crlf                         ;Print gap out                     

                mov edx,OFFSET DeckP              ;Set edx to DeckP
                call WriteString                  ;Print it out

                call Crlf                          ;Print gap out

                mov edx,OFFSET PlayerTotalCards     ;Set edx PlayerTotalCards
                call WriteString                    ;Print it out

                call Crlf                           ;Print gap out

                mov edx,OFFSET TotalC               ;Set edx TotalC
                call WriteString                    ;Print it out
                mov eax,playerTotalVal              ;Mov eax to playerTotalVal
                call WriteDec                       ;Print it out

                call Crlf                           ;Print gap out

                HitorStandPL:                       ;HitorStandPL loop
                    
                    cmp playerTotalVal,21           ;Cmp playerTotalVal 21
                    jg PlayerLose                   ;If greater PlayerLose
                    je MoveD                        ;If equal MoveD

                    call Crlf                       ;Print gap out
                    
                    mov edx,OFFSET HitorStandP      ;Set edx HitorStandP
                    call WriteString                ;Print it out
                    call ReadChar                   ;Read char

                    cmp al,'H'                      ;If al H
                    je AddingP                      ;If equal AddingP

                    cmp al,'h'                      ;If al h
                    je AddingP                      ;If equal AddingP

                    cmp al,'S'                      ;If al S
                    je MoveD                        ;If equal MoveD

                    cmp al,'s'                      ;If al s
                    je MoveD                        ;If equal MoveD

                    jmp HitorStandPL                ;If neither H/h or S/s then jump back to HitorStandPL

                    AddingP:                        ;AddingP Loop
                        
                        call GenNums                ;Call GenNums

                        call CalculateCardSums      ;Call CalculateCardSums

                        call  ConvertACE            ;Call ComvertACE

                        mov edi,OFFSET PlayerTotalCards     ;Set edx PlayerTotalCards
                        add edi,storeEDIP                   ;Add edi by storeEDIP
                        call AddCard                        ;Call AddCard

                        jmp Player                          ;Jmp Player

                    MoveD:                                  ;MoveD loop
                         mov playerStand,0                  ;Set playerStand with 0
                         
                         

            Dealer:                                         ;Dealer Loop
                
                call Crlf                                   ;Print gap out
                call Crlf                                   ;Print gap out
                
                mov edx,OFFSET DealerP                      ;Set edx DealerP
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                mov edx,OFFSET DeckP                        ;Set edx DeckP
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                mov edx,OFFSET DealerTotalCards             ;Set edx DealerTotalCards
                call WriteString                            ;Print it out
                    
                call Crlf                                   ;Print gap out
               
                mov edx,OFFSET TotalC                       ;Set edx TotalC
                call WriteString                            ;Print it out
                mov eax,dealerTotalVal                      ;Move dealerTotalVal to eax
                call WriteDec                               ;Print it out
                
                call Crlf                                   ;Print gap out

                HitorStandDL:                               ;HitorStandDL loop
                    cmp dealerTotalVal,21                   ;Cmp dealerTotalVal to 21
                    jg DealerLoss                           ;If greater DealerLoss
                    je CompHand                             ;If equal CompHand

                    cmp dealerTotalVal,17                   ;Cmp dealerTotalVal to 17
                    jl AddCardDL                            ;If less AddCardDL
                    jge CompHand                            ;If greater or equal CompHand


                    AddCardDL:                              ;AddCardDL Loop

                        call GenNums                        ;Call GenNums

                        call CalculateCardSums              ;Call CalculateCardSUms

                        call  ConvertACE                    ;Call ConvertAce

                        mov edi,OFFSET DealerTotalCards     ;Set edi to DealerTotalCards
                        add edi,storeEDID                   ;Add edi by storeEDID
                        call AddCard                        ;Call AddCard

                        jmp Dealer                          ;Jump Dealer

                  
                             
            CompHand:                                       ;CompHand loop
                
                cmp dealerTotalVal,21                       ;Comp dealerTotalVal with 21
                jg DealerLoss                               ;If greater DealerLoss

                call Crlf                                   ;Print gap out

                mov edx,OFFSET ComparingCards               ;Set edx ComparingCards
                call WriteString                            ;Print it out

                call Crlf                                   ;print gap out        
                call Crlf                                   ;Print gap out

                mov edx,OFFSET CardP                        ;Set edx CardP
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out               

                mov edx,OFFSET PlayerTotalCards             ;Set edx PlayerTotalCards
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                mov edx,OFFSET PP                           ;Set edx PP
                call WriteString                            ;Print it out

           
                mov eax,playerTotalVal                      ;Mov playerTotalVal into eax
                call WriteDec                               ;Print it out

                call Crlf                                   ;Print gap out
                call Crlf                                   ;Print gap out

                mov edx,OFFSET CardD                        ;Set edx CardD
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                mov edx,OFFSET DealerTotalCards             ;Set edx DealerTotalCards
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                mov edx,OFFSET DP                           ;Set edx to DP
                call WriteString                            ;Print it out
                
                mov eax,dealerTotalVal                      ;Move dealerTotalVal to eax
                call WriteDec                               ;Print it out

                call Crlf                                   ;Print gap out
                call Crlf                                   ;Print gap out

                mov eax,playerTotalVal                      ;Set eax to playerTotalVal                  

                cmp eax,dealerTotalVal                      ;Cmp eac with dealerTotalVal
                je Tie                                      ;If equal Tie
                jg PlayerWins                               ;If greater PlayerWins
                jl DealerWin                                ;If less DealerWin                            


                
            PlayerWins:                                     ;PlayerWins loop
                
                call Crlf                                   ;Print gap out

                mov edx,OFFSET PlayWin                      ;Set edx PlayWin
                call WriteString                            ;Print it out
                
                jmp Replay                                  ;Jump Replay


            DealerWin:                                      ;DealerWin loop
                
                call Crlf                                   ;Print gap out

                mov edx,OFFSET DealerWon                    ;Set edx DealerWon
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                jmp Replay                                  ;Jump Replay

            Tie:                                            ;Tie loop
                
                call Crlf                                   ;Print gap out

                mov edx,OFFSET TieP                         ;Set edx TieP
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                jmp Replay                                  ;Jump Replay

            DealerLoss:                                     ;DealerLoss Loop
                
                call Crlf                                   ;Print gap out

                mov edx,OFFSET DealerBust                   ;Set edx DealerBust
                call WriteString                            ;Print it out

                call Crlf                                   ;Print gap out

                jmp Replay                                  ;Jump Replay
                           

            PlayerLose:                                     ;PlayerLose Loop
                
                call Crlf                                   ;Print gap out

                mov edx,OFFSET PlayBust                     ;Set edx PlayBust
                call WriteString                            ;Print it out

                call Crlf                                   ;print gap out

                jmp Replay                                  ;Jump replay

            
                
                          
       ;THIS PART OF THE PROGRAM THAT DOES REPLAY OR END THE PROGRAM

        Replay:                                 ;Replay Loop
            

            mov playerACE,0
            mov dealerACE,0
            mov cardNum,0                       ;Set cardNum to 0
            mov suitNum,0                       ;Set suitNum to 0
            mov playerStand,1                   ;Set playerStand to 1
            mov storeEDIP,0                     ;Set storeEDIP to 0
            mov storeEDID,0                     ;Set storeEDID to 0
            mov playerTotalVal,0                ;Set playerTotalVal to 0
            mov dealerTotalVal,0                ;Set dealerTotalVal to 0
                
            mov esi,OFFSET PlayerTotalCards     ;Set esi to PlayerTotalCards
            mov edi,OFFSET DealerTotalCards     ;Set edi to DealerTotalCards
            call ClearDecks                     ;Call ClearDecks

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

    AddCard PROC                    ;Start AddCard

        push eax                    ;Push needed registers
        push ecx
        push esi
        push edi

        cmp playerStand,1           ;Comp playerStand 1
        je NewEcxP                  ;If equal NewEcxP

        NewEcxD:                    ;NewEcxD loop
            mov ecx,storeEDID       ;Move storeEDID with ecx
            jmp BeginCard           ;Jump BeginCard

        NewEcxP:                    ;NewEcxP
            mov ecx,storeEDIP       ;Move storeEDIP with ecx
            jmp BeginCard           ;Jump BeginCard

                
       BeginCard:                   ;BeginCard loop

        cmp suitNum,1               ;Comp suitNum to 1
        je ClubL                    ;If equal ClubL

        cmp suitNum,2               ;Comp suitNum to 2
        je SpadeL                   ;If equal SpadeL
        

        cmp suitNum,3               ;Comp suitNum to 3
        je HeartsL                  ;If equal HeartsL

        cmp suitNum,4               ;Comp suitNum4
        je DiamondsL                ;If equal DiamondsL


        ClubL:                      ;ClubL loop
            mov esi,OFFSET ClubP    ;Set esi ClubP
            jmp AddSuit             ;Jump AddSuit

        
        SpadeL:                     ;SpadeL loop
            mov esi,OFFSET SpadesP  ;Set esi SpadesP
            jmp AddSuit             ;Jump AddSuit
            

        HeartsL:                    ;HeartsL loop
            mov esi,OFFSET HeartsP  ;Set esi HeartsP
            jmp AddSuit             ;Jump AddSuit

        DiamondsL:                      ;DiamondsL loop
            mov esi,OFFSET DiamondsP    ;Set esi DiamondsP
            jmp AddSuit                 ;Jump AddSuit


        AddSuit:                        ;AddSuit loop
                      
                mov al,[esi]            ;Set al to esi
                cmp al,0                ;Comp al to 0
                je AddSpace             ;If equal AddSpace

                mov al,[edi]            ;Mov al to edi
                cmp al,0                ;Comp al 0
                je DoneSuitL            ;If equal DoneSuitL

                mov al,[esi]            ;Set al to [esi]
                mov [edi],al            ;Set [edi] to al

                inc esi                 ;Inc esi
                inc edi                 ;Inc edi
                inc ecx                 ;Inc ecx

                jmp AddSuit             ;Jump AddSuit
           
               AddSpace:                ;AddSpace Loop
                    
                    mov al,' '          ;Set al to ' '
                    mov [edi],al        ;Set edi to al

                    inc edi             ;Inc edi
                    inc ecx             ;Inc ecx
                    
            DoneSuitL:                  ;DoneSuitL loop

            cmp cardNum,10              ;Comp cardNum to 10
            jle NotFace                 ;If equal or less NotFace

            cmp cardNum,11              ;Comp cardNum to 11
            je JackC                    ;If equal JackC

            cmp cardNum,12              ;Comp cardNum to 12
            je KingC                    ;If equal KingC

            cmp cardNum,13              ;Comp cardNum to 13
            je QueenC                   ;If equal QueenC

            cmp cardNum,14              ;Comp cardNum to 14
            je AceC                     ;If equal AceC

            JackC:                      ;JackC loop
                mov esi,OFFSET JackP    ;Set esi to JackP
                jmp FinalCard           ;Jump FinalCard

            KingC:                      ;KingC Loop
                mov esi,OFFSET KingP    ;Set esi KingP
                jmp FinalCard           ;Jump FinalCard


            QueenC:                     ;QueencC loop
                mov esi,OFFSET QueenP   ;Set esi QueenP
                jmp FinalCard           ;Jump FinalCard

            AceC:                       ;AceC loop
                mov esi,OFFSET AceP     ;Set esi AceP
                jmp FinalCard           ;Jump FinalCard

          NotFace:                      ;NotFace
            
                cmp cardNum,10          ;Comp cardNum to 10
                je Set10                ;If equal Set10

                mov eax,cardNum         ;Set eax to cardNum
                add al,48               ;Al is added by 48 to get corresponding asci val in al

        
                mov [edi],al            ;Mov al to edi

                inc edi                 ;Inc edi
                inc ecx                 ;Inc ecx

                mov al,','              ;Mov al to ','
                mov [edi],al            ;Mov al to edi

                inc edi                 ;Inc edi
                inc ecx                 ;Inc ecx

                jmp  DoneFinalCardL     ;Jump DoneFinalCardL


                Set10:                  ;Set10 loop

                    mov al,'1'          ;Mov al to '1'
                    mov [edi],al        ;Mov al to edi

                    inc edi             ;Inc edi
                    inc ecx             ;Inc ecx

                    mov al,'0'          ;Mov al to 0
                    mov [edi],al        ;Mov al to edi

                    inc edi             ;Inc edi
                    inc ecx             ;Inc ecx

                    mov al,','          ;Set al to ,
                    mov [edi],al        ;Mov al to edi

                    inc edi             ;Inc edi
                    inc ecx             ;Inc ecx

                    jmp DoneFinalCardL   ;Jump DoneFinalCardL
                    
            FinalCard:                   ;FinalCard Loop
               
            
                    mov al,[esi]        ;Set al to esi
                    cmp al,0            ;Comp al to 0
                    je AddColonF        ;If equal AddColonF

                    mov al,[edi]        ;Mov al to edi
                    cmp al,0            ;Comp al to 0
                    je DoneFinalCardL   ;If equal DoneFinalCardL

                    mov al,[esi]        ;Mov esi to al
                    mov [edi],al        ;Move al to edi

                    inc esi             ;Inc esi
                    inc edi             ;Inc edi
                    inc ecx             ;Inc ecx

                    jmp FinalCard       ;Jump FinalCard


                    AddColonF:          ;AddColonF Loop
                        
                        mov al,','      ;Move al to ,
                        mov [edi],al    ;Mov al to edi

                        inc ecx         ;Inc ecx
                       
                DoneFinalCardL:         ;DoneFinalCardL loop

            cmp playerStand,1           ;Comp playerSatnd to 1
            je UpdateEcxP               ;If equal UpdateEcxP

            UpdateEcxD:                 ;UpdateEcxD loop
                mov storeEDID,ecx       ;Move ecx to storeEDID
                jmp EndCard             ;Jump EndCard

           UpdateEcxP:                  ;UpdateEcxP loop
               mov storeEDIP,ecx        ;Move ecx to storeEDIP
               jmp EndCard              ;Jump EndCard

        EndCard:                        ;EndCard loop
     
        pop eax                         ;Pop needed registers
        pop ecx
        pop esi
        pop edi
            
        ret                             ;Return
            
   AddCard ENDP                         ;End AddCard






   ;THIS FUNCTION TAKE THE TOTAL OF THE CRAD GIVEN AND UPDATES IT INCLUDING THE ACE HWERE IT DECIDES 1 OR 11

   CalculateCardSums PROC           ;Start CalculateCardSums
    
    push eax                        ;Push eax

        cmp playerStand,1           ;Comp playerStand to 1
        je PlayerTotal              ;If equal PlayerTotal

        DealerTotal:                ;DealerTotal
            mov eax,dealerTotalVal  ;Mov dealerTotalVal to eax
            jmp CalT                ;Jump CalT

        PlayerTotal:                ;PlayerTotal loop
            mov eax,playerTotalVal  ;Set playerTotalVal to eax

        CalT:                       ;CalT loop
            

        cmp cardNum,10              ;Comp cardNum to 10
        jle Enter2to10              ;If less or equal Enter2to10

        cmp cardNum,14              ;Comp cardNum to 14
        jl EnterFaceCardVals        ;If less EnterFaceCardVals

        mov AceDec,eax              ;Set eax to AceDec

        mov eax,21                  ;Set eax to 21
        sub eax,AceDec              ;Sub eax with AceDec

        cmp eax,11                  ;Comp eax to 11
        jl Add1                     ;If less Add1
        jge Add11                   ;If greater or equal Add11


        Add11:                      ;Add11 Loop
            mov eax,AceDec          ;Set eax to AceDec
            add eax,11              ;Add eax by 11
            

            cmp playerStand,1       ;Comp playerStand with 1
            je PlayerHasAce         ;If equal PlayerHasAce

            DealerHasAce:           ;DealerHasAce
                mov dealerAce,1     ;Set dealerAce to 1
                jmp UpdateTotal         ;Jump UpdateTotal

              PlayerHasAce:             ;PlayerHasAce
                  mov playerACE,1       ;Set playerAce to 1
                  jmp UpdateTotal         ;Jump UpdateTotal

        Add1:                       ;Add1 Loop
            mov eax,AceDec          ;Set eax to AceDec
            add eax,1               ;Add eax by 1
            jmp UpdateTotal         ;Jump UpdateTotal

        EnterFaceCardVals:          ;EnterFaceCardVals loop
            add eax,10              ;Add eax by 10
            jmp UpdateTotal         ;Jump UpdateTotal

        Enter2to10:                 ;Enter2to10
            add eax,cardNum         ;Add eax by cardNum
            jmp UpdateTotal         ;Jump UpdateTotal

                
        UpdateTotal:                ;UpdateTotal Loop
            
            cmp playerStand,1       ;Comp playerStand to 1
            je UpdatePlayerTotal    ;If equal UpdatePlayerTotal

            mov dealerTotalVal,eax   ;Mov eax to dealerTotalVal
            jmp FinalTotal           ;Jump FinalTotal

            
            UpdatePlayerTotal:          ;UpdatePlayerTotal loop
                mov playerTotalVal,eax   ;Mov eax to playerTotalVal 

                    
        FinalTotal:                         ;FinalTotal loop


    pop eax         ;Pop eax

    ret             ;Return

   CalculateCardSums ENDP           ;End CalculateCardSums



 ;THIS FUCNTION CHECKS IF THE ACE VALUE NEEDS TO BE CONVERTED FROM 11 TO 1

   ConvertACE PROC              ;Convert Ace function
        
        push eax                ;Push eax
            
        cmp playerStand,1       ;Comp playerstand to 1
        je CheckPlayerAce       ;If eqal CheckPlayerACe
      

        CheckDealerAce:         ;CheckDealerAce
            
            cmp dealerACE,0     ;Comp dealer Ace to 0
            je DoneAce          ;If equal DoneACe

            mov eax,dealerTotalVal  ;Move delaer val to eax

            cmp eax,21              ;Comp eax to 21
            jle DoneACE             ;If less or equal DoneAce

            sub eax,10              ;Sub eax by 10
            mov dealerTotalVal,eax  ;Mov delaerval to new eax

            jmp ConvertedDACE       ;Jump ConvertDACE


        CheckPlayerAce:             ;CheckPlayerAce
                
            cmp playerACE,0         ;Comp playerAce to 0
            je DoneAce              ;If equal DoneAce

            mov eax,playerTotalVal      ;Mov eax to playerTotalVal

            cmp eax,21              ;Comp eax to 21
            jle DoneACE             ;If less of equal DoneAce

            sub eax,10              ;Sub eax by 10

            mov playerTotalVal,eax  ;Mov eax to playerTotalVal

            jmp ConvertedPACE       ;Jump Converted PACE

                
         ConvertedDACE:             ;ConvertDACE
            mov dealerACE,0         ;Set dealerAce to 0
            jmp DoneAce             ;Jump DoneAce

         ConvertedPACE:             ;ConvertedPACE
            mov playerACE,0         ;Set playerACE to 0
            jmp DoneAce             ;Jump DoneAce

         
        DoneAce:                ;DoneAce loop

        pop eax                 ;Pop eax

        ret                     ;Return

   ConvertACE ENDP              ;End ConvertAce





 ;THIS FUNCTIONS CELARS ALL CARD DECKS FOR NEST REPLAY

    ClearDecks PROC             ;ClearDeck Starts

        push esi                ;Push needed regsiters
        push edi

        Loop1:                  ;Loop1
            mov al,[esi]        ;Mov esi to al
            cmp al,0            ;Comp al to 0
            je ENDL1            ;If equal ENDL1

            mov al,' '          ;Set al to ' '
            mov [esi],al        ;Set esi to al

            inc esi             ;Inc esi

            jmp Loop1           ;Jump Loop1

        ENDL1:                  ;ENDL1

        Loop2:                  ;Loop2
            
            mov al,[edi]        ;Mov al to edi
            cmp al,0            ;Comp al to 0
            je ENDL2            ;If equal ENDL2

            mov al,' '          ;Mov al to ' '
            mov [edi],al        ;Mov al to edi

            inc edi             ;Inc edi

            jmp Loop2           ;Jump Loop2
        ENDL2:                  ;ENDL2

        pop esi                 ;Pop esi
        pop edi                 ;Pop edi

        ret                     ;Return

    ClearDecks ENDP             ;End ClearDeck


main ENDP                       ;End main and program

END main
