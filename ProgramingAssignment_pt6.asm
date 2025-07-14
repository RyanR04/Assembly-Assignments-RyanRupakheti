
;Ryan Rupakheti
;CSC 2025, Section X42, Programing Assignment 6
;Binary.Decimal,and HexaDecimcal Calculator (Signed/Unsigned)
;7/8/2025

INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib

.data

initialP BYTE "PLEASE ENTER ONE OF THE OPTION BELOW",0                      ;All these vars below store strings for output throughpout the program. I have organized all strings here in the order of when they may enter the program
decP BYTE "(1) Decimal",0
hexP BYTE "(2) Hexadecimal",0
binP BYTE "(3) Binary",0
exitP BYTE "(4) Exit",0
inputMenuP BYTE "Please an option above: ",0
inputMenuerrP BYTE "INVALID INPUT. PLEASE CHOOSE AN OPTION ABOVE: ",0



decValP BYTE "The decimal value is: ",0
binValP BYTE "The binary value is: ",0
hexValP BYTE "The hexadecimal value is: ",0
spaceP BYTE " ",0



inputP BYTE "Please enter a Negative/Positive Decimal: ",0
inputerrP BYTE "INVALID INPUT",0
inputB BYTE "Please enter a 32 BIT BINARY VALUE. INPUT GOES FROM MSB TO LSB.DO NOT ENTER SPACES AND IF THE STRING IS LESS THAN 32 YOU MUST REDO IT.IF MORE THE EXTRA LAST BITS WILL BE CUT OFF: ",0
inputH BYTE "Enter a hexadeicmal value.YOU ARE ONLY ABLE TO INPUT UP TO 8 NUMBERS,NO SPACES.IF YOU INPUT MORE THEY WILL BE IGNORED.THE INPUT GOES LEFT TO RIGHT.IF YOU INPUT LESS THAN 8 It WILL CUASE ERROR: ",0
enterP BYTE "Enter: ",0


endPro BYTE "YOU HAVE EXITED THE PROGRAM",0                                ;All these vars above store strings for output throughpout the program. I have organized all strings here in the order of when they may enter the program



userInput BYTE 33 DUP('0')  ;This will store all  input values
hexInput BYTE 9 DUP('0')     ;This is for hexadeicmal output




isNegative DWORD 0              ;This is used in DecBin
binaryVal DWORD 32 DUP(0)       ;Stores binarVal array for converson
spaceCount DWORD 0              ;This is priting out the space and cheking for groups of 4
numberCount DWORD ?             ;Number count to count numbers for binary




finalDec DWORD ?            ;Use to store finalDec val
hexConvert DWORD ?          ;Used to to conver asci to numbers

hexConvertVals DWORD 8 DUP(0)   ;This stores those asci vals as ints





;Used in BintoHex

hexaDVal BYTE 8 DUP('0') ;This wills store hexadeicmal output
hexVal DWORD ?          ;Storeing the hexval for output
hexAlp BYTE '0123456789ABCDEF',0        ;Check to see what value it is
hexCount DWORD ?            ;Count to print gaps in space







.code                                           ;Start Program
main PROC

   Start:                                       ;Loop for begining of the program


        
        ;This part below shows the main menu for this conversion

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



        ;Below we get input for options and validate it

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







      ;Decimal Loop with the conversions

      Decimal:                                   ;Decimal loop

        call Crlf                                ;Print Gap in output
        
        mov edx,OFFSET decP                      ;Set edx to initialP
        call WriteString                         ;Print it out

        call Crlf                                ;Print Gap in output


       ;Since Deicmal has its own input just used this wihtou a function

       DecInput:
           mov edx,OFFSET inputP           ;Set edx to inputP
           call WriteString
           call ReadInt                    ;Print it out      
           jno ValidInputDec               ;If no overflow go to ValidInputDec

        InvalidInputD:                      ;InvalidInputD loop
            

            mov edx,OFFSET inputerrP        ;Set edx to inputerrP
            call WriteString                ;Print it out

            jmp DecInput                    ;Jump to DecInput

         ValidInputDec:                     ;ValidInputDec loop

                                 
        mov edx,OFFSET decValP              ;Set edx to decValP
        call WriteString                    ;Print it out
        call WriteInt                       ;Print out eax whihc has the valid decimal input

        call Crlf                           ;Print gap in output

        call DecToBin                       ;Call DecToBin whihc converts the decimal to 32 bit binary and prints it put

        call Crlf                           ;Print gap in output

        call BinToHex                       ;Call BiToHex to covnert and get hexadeicmal value



       
      ;Clear array that stores binaryVal/ Which wll then be ruesued and since this is cleared i do not have to clear the hexadevcmal string

       mov ecx,0                            ;Set ecx to 0
       ClearBinArrayD:                      ;ClearBinArrayD loop
               cmp ecx,31                   ;Comapre ecx to 31
               jg DoneBinD                  ;If greater DoneBinD

               mov binaryVal[ecx*4],0       ;Set each val to 0

               inc ecx                      ;Inc ecx

               jmp  ClearBinArrayD          ;Jump ClearBinArrayD

        DoneBinD:                           ;DoneBinD loop

               
        mov eax,0                           ;Set eax to 0
        mov ecx,0                           ;Set ecx to 0
        mov edx,0                           ;Mov edx to 0


        jmp Start                             ;Jump to the start















    ;Hexadecimal Loop with conversions
              
     Hexadecimal:                                ;Hexadecimal loop

        call Crlf                                ;Print Gap in output
        
         mov edx,OFFSET hexP                     ;Set edx to initialP
         call WriteString                        ;Print it out

         call Crlf                               ;Print Gap in ouyput

           

         GetInput3:                             ;Loop to check input
            
            call GetHexInput                    ;Get this hexadeicmal inpout

            mov ecx,0                           ;Set ecx to 0

            CheckHexInput:                      ;Check what values in the array
                cmp ecx,7                       ;If gretaer than z done with the check
                jg DoneHexCheck

                mov al,hexInput[ecx]            ;Get al with the input val

                ;Compare if it fits all Valid Inputa

                cmp al,'0'
                je IncCH

                cmp al,'1'
                je IncCH

                cmp al,'2'
                je IncCH

                cmp al,'3'
                je IncCH

                cmp al,'4'
                je IncCH

                cmp al,'5'
                je IncCH

                cmp al,'6'
                je IncCH

                cmp al,'7'
                je IncCH

                cmp al,'8'
                je IncCH

                cmp al,'9'
                je IncCH

                cmp al,'A'
                je IncCH

                cmp al,'B'
                je IncCH

                cmp al,'C'
                je IncCH

                cmp al,'D'
                je IncCH

                cmp al,'E'
                je IncCH

                cmp al,'F'
                je IncCH

                jmp InvalidHexInp       ;If not valid goes to InvalidHexInp


                IncCH:                  ;IncCH loop    
                   inc ecx              ;In ecx
                   jmp CheckHexInput    ;Jmp back to next val

                InvalidHexInp:          ;InvalidHexIno loop
                    
                    mov edx,OFFSET inputerrP    ;Set edx to inputerrP
                    call WriteString            ;Print it out

                    call Crlf                   ;Print gap out

                    jmp GetInput3               ;GEt new input


            DoneHexCheck:               ;DoneHexCheck loop


            ;These function do not work

            call HextoBin               ;Call HextoBin whihc pritn out the binay val

            call BinDec                 ;Call BinDec would work if i could get the binary string


          jmp Start                               ;Jump to the start








    ;Binary Loop with conversions
     
     Binary:                                     ;Binary loop
            
             

            call Crlf                             ;Print Gap in output
        
            mov edx,OFFSET binP                  ;Set edx to initialP
            call WriteString                     ;Print it out

            call Crlf                            ;Print Gap in ouput

            GetInput2:                          ;GetInput2 loop

                call GetInputB                  ;GetInputB called

                call Crlf                       ;print gap in output

                mov ecx,0                       ;Set ecx to 0
                CheckStringValidB:              ;CheckStringValidB loop
                   
                   
                   cmp ecx,31                   ;Comp ecx by 31
                   jg ValidInput2              ;If greater ValidInput2

                    mov al,userInput[ecx]       ;Set al with userInput val

                    cmp al,'0'                  ;Comapre al to 0
                    je IncCheckB                ;If equal IncCheckB
                    

                    cmp al,'1'                  ;Comapre al tp 1
                    je IncCheckB                ;If eqial IncCheckB

                   
                    InvalidB:                       ;InvalidB loop
                        mov edx,OFFSET inputerrP    ;Set edx to inputerrP
                        call WriteString            ;Print it out
                        call Crlf                   ;Print gap out

                        jmp GetInput2               ;Jump to GetInput2

                    IncCheckB:                      ;IncCheckB loop
                        
                        inc ecx                     ;inc ecx
                        jmp CheckStringValidB       ;jump to CheckStringValidB
                        

            ValidInput2:                    ;ValidInput2 loop


        
            call Crlf                       ;Print gap in output

            mov edx,OFFSET binValP          ;Set edx to binValP
            call WriteString                ;print it out
      
            mov ecx,0                       ;Set ecx to 0
            mov spaceCount,0                 ;Set spaceCount to 0
            PrintStringSpace:                ;PrintStringSpace loop

                cmp ecx,31                     ;Compare ecx with 31
                jg EndPrintStringSpace         ;If equal EndPrintStringSpace

                cmp spaceCount,4                ;Compare spaceCount with 4
                je PrintSpaceS                  ;If equal PrintSpaceS

                mov al,userInput[ecx]           ;Set al to userInput
                call WriteChar                  ;Print it out

                inc ecx                         ;Inc ecx
                inc spaceCount                  ;Inc spaceCount

                jmp PrintStringSpace            ;Jump to PrintStringSpace

                PrintSpaceS:                    ;PrintSpaceS loop
                    mov spaceCount,0            ;Mov spaceCount in 0

                    mov edx,OFFSET spaceP       ;Set edx to spaceP
                    call WriteString            ;Print it out

                    jmp PrintStringSpace        ;Jump to PrintStringSpace


            EndPrintStringSpace:                ;EndPrintStringSpace loop

            call ConvertStringBinArray          ;Call ConvertStringBinArray 

            call Crlf                           ;Print gap in output

            call BinDec                         ;Call BinDec

            call Crlf                           ;Print gap in output

            call BinToHex                       ;Call BinToHex

            call Crlf                           ;Print gap in output


            ;Clear array that stores binaryVal


            mov ecx,0                            ;Set ecx to 0
            ClearBinArrayB:                      ;ClearBinArrayD loop
               cmp ecx,31                   ;Comapre ecx to 31
               jg DoneBinB                  ;If greater DoneBinD

               mov binaryVal[ecx*4],0       ;Set each val to 0

               inc ecx                      ;Inc ecx

               jmp  ClearBinArrayB          ;Jump ClearBinArrayD

            DoneBinB:                           ;DoneBinD loop

               
            mov eax,0                           ;Set eax to 0
            mov ecx,0                           ;Set ecx to 0
            mov edx,0                           ;Mov edx to 0



             jmp Start                            ;Jump to the start





    ;Done Loop which leads to end of program

    Done:                                        ;Done flag

        call Crlf                                ;Print Gap in output

        mov edx,OFFSET endPro                    ;Set edx to endPro
        call WriteString                         ;Print it out

        call Crlf                                ;Print Gap in ouput


          
                             
    INVOKE ExitProcess,0                         ;End the program






    ;Funtion below gets string input from user we also do not have to worry about rnage since the buffer storp reading input past 32 bits
    
    GetInputB PROC                       ;Function to get all input vals
    
        push ecx                        ;Push ecx and edx
        push edx

        InputBIN:

            mov edx,OFFSET inputB          ;Set edx to inputP
            call WriteString                ;Print it out

            call Crlf

            mov edx,OFFSET enterP
            call WriteString

            mov edx,OFFSET userInput        ;Set edx to userInput
            mov ecx,SIZEOF userInput        ;Set ecx to its size
            call ReadString                 ;Take in input


        pop ecx                         ;Pop all registers vals
        pop edx

        ret                             ;Return

    GetInputB ENDP                       ;End Function



    

    GetHexInput PROC        ;GetHexInput function


        push edx            ;Push needed regsierts
        push ecx

        mov edx,OFFSET inputH   ;Set edx to inputH and print it out
        call WriteString

        call Crlf               ;Print gap in output
        
        mov edx,OFFSET enterP       ;Set edx to enterP and print it out
        call WriteString


        mov edx,OFFSET hexInput     ;Set edx to hexInput
        mov ecx,SIZEOF hexInput     ;Set ecx with size of hexInput
        call ReadString             ;Read input
     
        pop edx             ;Pop neede registers
        pop ecx

        ret                  ;return

    GetHexInput ENDP        ;End loop







    ConvertStringBinArray PROC
        
        push eax                ;Push neede registers
        push esi
        push edi

        mov eax,0               ;Set registers to 0
        mov esi,0
        mov edi,0

        Convert:                ;Convert loop this will loop through all values and find 0 and 1s
            cmp esi,31
            jg DoneConvert
            
            mov al,userInput[esi]

            cmp al,'0'
            je Convert0

            cmp al,'1'
            je Convert1

            Convert0:           ;If 0 add zero to array and inc to next index
                
                mov binaryVal[edi*4],0

                inc esi
                inc edi

                jmp Convert

            Convert1:           ;If 1 add z1 to array and inc to next index
                
                mov binaryVal[edi*4],1

                inc esi
                inc edi

                jmp Convert

        DoneConvert:            ;Once done end loop

     


        pop eax         ;Pop registers
        pop esi
        pop edi

        ret         ;Return


    ConvertStringBinArray ENDP






    







          


    ;The function below Converts the decimal val to binary and prints it out



    DecToBin PROC
        
        push edi
        push ecx                                    ;Push all needed registers
        push eax
        push ebx
        push edx

        mov edi,0
        mov ecx,31                                  ;Mov ecx to 31
        mov ebx,2                                   ;Set ebx to 2
        mov edx,2                                   ;Set edx to 2
        mov isNegative,0                            ;Set isNegative to 0

        cmp eax,0                                   ;Comapre eax to 0
        jge StartConvertB                           ;If greater than 

        mov isNegative,1                            ;Set isNegative to 1 since by now if this has not been skipped we know its negative

        neg eax                                     ;Flip the sign of eax

        StartConvertB:                              ;StartConvertB loop

            cmp ecx,0                               ;Comapre ecx to 0
            jle CheckNegative                       ;If less than or equal go to CheckNegative

            cdq                                     ;Setups edx to idiv
            idiv ebx                                ;Divide eax by ebx

            cmp edx,0                               ;Cmp edx to 0
            jg Add1                                 ;If greater Add1
            jle Cont                                ;If less than or equal Cont


            Add1:                                   ;Add1 loops
            
                mov binaryVal[ecx*4],1              ;Put in 1 in that index

                cmp eax,0                           ;Compare eax to 0
                je CheckNegative                    ;If equal then CheckNegative

                dec ecx                             ;Dec ecx
                jmp StartConvertB                   ;Jump back to StartConvertB

            Cont:                                   ;Cont
            
                dec ecx                             ;Dec ecx
                jmp StartConvertB                   ;Jump back to StartConvertB


            CheckNegative:                          ;CheckNegative Loop

              mov ecx,0                             ;Mov ecx to 0
              mov eax,0                             ;Mov eax to 0

              cmp isNegative,1                      ;Check if isNegative is 1
              jne Done                              ;If not equal go to Done
              je InvertBits                         ;If equal that means its Negative and the bits must be inverted

        
                InvertBits:                         ;InvertBits loop
                    cmp ecx,31                      ;Comapre ecx to 31
                    jg Addition1Set                 ;If greater go to Addition1Set

                    mov eax,binaryVal[ecx*4]        ;Set eax to bianryVal values

      
                    cmp eax,0                       ;Comapre eax to 0
                    je Invert1                      ;If equal Invert1
                    jne Invert0                     ;If not Invert0

                Invert0:                            ;Invert0 Loop

                    mov binaryVal[ecx*4],0          ;Set that val to 0

                    inc ecx                         ;Increment ecx
                    jmp InvertBits                  ;Jmp to invertBits

               Invert1:                             ;Invert1 loop

                    mov binaryVal[ecx*4],1          ;Convert current value to 1

                    inc ecx                         ;Inc ecx
                    jmp InvertBits                  ;Jump to invertbits

                Addition1Set:                       ;Addition1Set
        
                    mov ecx,31                      ;Set ecx to 31
                    mov eax,0                       ;Mov eax to 0
       
                    Addition1:                      ;Addition1 loop
            
                        cmp ecx,0                   ;Comapre ecx to 0
                        jle Done                    ;If ecx is less than or 0 go to Done

                        mov eax,binaryVal[ecx*4]    ;Mov eax to current BinaryVal

                        add eax,1                   ;Add eax by 1

                        cmp eax,2                   ;If the val is 2
                        je AddF0                    ;Jump to AddF0

                        cmp eax,1                   ;If eax is 1
                        je AddF1                    ;jUMP TO aDDf1



                AddF0:                              ;AddF0 loop
                
                    mov binaryVal[ecx*4],0          ;Set value to 0

                    dec ecx                         ;Dec ecx
                    mov eax,0                       ;Move eax to 0
                
                    jmp Addition1                   ;Jump to Addition1

                AddF1:                              ;AddF1
                
                    mov binaryVal[ecx*4],1          ;Set the value to 1

                    dec ecx                         ;Dec ecx
                    mov eax,0                       ;Mov eax to 0
             
      
        Done:                                        ;Done loop


        ;Now this part of the funciton prints it out

        mov edx,OFFSET binValP              ;Set edx to binValP
        call WriteString                    ;Print it out

        mov ecx,0                           ;Set ecx to 0
        mov spaceCount,0                    ;Set spaceCount to 0
        PrintBinArray:                      ;PrintBinArray loop

                cmp ecx,31                  ;Compare ecx to 31
                jg EndPrintBin              ;If greater go to EndPrintBin

                mov eax,binaryVal[edi*4]     ;Store the array value in eax
                call WriteDec                ;Print it out

                inc spaceCount               ;Increment spaceCount

                cmp spaceCount,4             ;Comapre it to 4
                je PrintSpaceB               ;If equal Print a space in output

                inc ecx                      ;Inc ecx
                inc edi                      ;Inc edi
                jmp PrintBinArray            ;Jump to PrintBinArray

                PrintSpaceB:                  ;PrintSpaceB
                    
                    mov edx,OFFSET spaceP      ;Set edx to spaceP
                    call WriteString           ;Print it out

                    inc ecx                     ;Inc ecx
                    inc edi                     ;Inc edi

                    mov spaceCount,0            ;Set spaceCount to 0

                    jmp PrintBinArray           ;Jump PrintBinArray
                   

         EndPrintBin:                           ;EndPrintBin loop

         mov isNegative,0                           ;isNegative is 0 for future retries
         mov spaceCount,0                           ;Space count is o for future retries


        pop edi                                     ;Pop these registers
        pop ecx
        pop eax
        pop ebx
        pop edx

        ret                                     ;Return


    DecToBin ENDP                               ;End Funtion







    ;This fucntion belwo converts Binary array values to corresponding hexadecimal vals and prints them out form a string

    BinToHex PROC

        push eax                ;Push needed registers
        push ebx
        push edx
        push ecx
        push esi
        push edi

        mov eax,0               ;Set all registers and varibales 
        mov ebx,1
        mov edx,31
        mov cl,0
        mov esi,0
        mov edi,0
        mov spaceCount,0
        mov hexCount,7
        mov hexVal,0

        SplitBinary:            ;SplitBinary loop

            cmp spaceCount,4
            je AddHex

            cmp edx,0
            jl PrintHexa

            
            shl ebx,cl
 
            mov eax,binaryVal[edx*4]

            cmp eax,1
            je GetHexVal

            cmp eax,0
            je IncHex

            GetHexVal:

                mov eax,hexVal

                add eax,ebx

                mov hexVal,eax
          
                dec edx
                inc SpaceCount

                cmp cl,0
                je Power2
              
                jmp SplitBinary

            IncHex:
               
                dec edx
                inc SpaceCount

                cmp cl,0
                je Power2

                jmp SplitBinary

            Power2:
                mov cl,1
                jmp SplitBinary

            AddHex:
                
                mov spaceCount,0


                mov esi,hexVal
                mov edi,hexCount

                mov al,hexAlp[esi]

                mov hexaDVal[edi],al

                dec hexCount
                                        
                mov hexVal,0
                mov ebx,1
                mov cl,0

                jmp SplitBinary

        PrintHexa:


        mov edx,OFFSET hexValP
        call WriteString

        mov esi,0
        mov spaceCount,0
        PrintOutHex:

            cmp esi,7
            jg EndPrintHex

            
            cmp SpaceCount,4
            je AddSpaceH

            mov al,hexaDVal[esi]
            call WriteChar

            inc spaceCount
            inc esi
            jmp PrintOutHex

            AddSpaceH:
                
                mov spaceCount,0

                mov edx,OFFSET spaceP
                call WriteString


                jmp PrintOutHex

        
        EndPrintHex:
            
        
        mov hexVal,0
        mov hexCount,0
        mov spaceCount,0
            
      
        pop eax
        pop ebx
        pop edx
        pop ecx
        pop esi
        pop edi

        ret


    BinToHex ENDP




    BinDec PROC

        push eax
        push ebx
        push ecx
        push edx

        mov eax,0
        mov esi,0
        mov ebx,1
        mov cl,0
        mov edx,31

        mov finalDec,0
        mov isNegative,0

     
        GetDec:

            cmp edx,0
            jl GotDec

            shl ebx,cl

            
            mov eax,binaryVal[edx*4]
           
            cmp eax,0
            je ContDec

            cmp eax,1
            je AddDec

            ContDec:
                
                dec edx

                cmp cl,0
                je Powerof2

                jmp GetDec

            AddDec:
                
                mov eax,finalDec
                
                add eax,ebx

                mov finalDec,eax

                dec edx

                cmp cl,0
                je Powerof2

                jmp GetDec
                


            Powerof2:
                
                mov cl,1
                jmp GetDec



        GotDec:

        mov eax,finalDec
      
        PrintDec:
            mov edx,OFFSET decValP
            call WriteString

            call WriteInt


        pop eax
        pop ebx
        pop ecx
        pop edx

        ret

    BinDec ENDP




    ;This is what does not work


     HextoBin PROC  
        
        push edx
        push eax
        push esi
        push edi
        push ebx


        mov eax,0
        mov esi,0
        mov edi,0
        mov ebx,1
        mov hexConvert,0
      

        ConvertHexBytes:
            cmp esi,7
            jg DoneConvertedHex


            mov al,hexInput[esi] 
            
            movzx eax, al
            
            
            cmp eax,'9'
            jle Digit

            cmp eax,'A'
            jge Chars

            Digit:
                
                sub eax,48
                
                mov hexConvertVals[esi*4],eax

                inc esi

                mov eax,0

                jmp ConvertHexBytes

            Chars:
                sub eax,55

                mov hexConvertVals[esi*4],eax

                mov eax,0

                inc esi
                jmp ConvertHexBytes
          
        DoneConvertedHex:


        mov esi,0
        mov edi,0
        mov ecx,0

        mov cl,3

       
        pop edx        
        pop eax
        pop esi
        pop edi
        pop ebx

        ret


    HextoBin ENDP







    
main ENDP

END main
