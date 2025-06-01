# Ryan Rupakheti
# CSC 2025, X42, Comptuer Arch/Assembly Langauge
# Binary Conversions 
# 5/30/2025
# Python Version 3.13.3
# It a program that will prompt the user 16 bit binary value,32 bit binary value, int value, and quit.
# The user will choose a number next to said options. Based on the option they will be prompter to input a value that fits.
# The program will display that value and the other correpsoing values that occur with it. So if they choose real number they need to input one and the program
# prints out the other values including the real number than asks for input again. If quit is enter a message will pop up and the pogram ends. 


#Function to take integer to 16 bit
#This function below takes in integer input as an integer. With the help of two strings it does some mathematical calculations using modulo to 
# decide the content of the string . Also has a special case for 0. We also re loop it due to current logic having the number in reverse. This is done by find the length and padding it to 16
# by a for loop. Then the finablbinaryVal string is returned after we revrese it back to normal via a loop.
def int_16binary(integer):
    
    #The string we get intillay that is reversed and not 16 bits
    revbinaryVal = ''
    #The string in order and not reversed
    finalbinaryVal = ' '

     #If its zero say its 0
    if(integer == 0):
        binaryVal = '0'

    #While integer value is not 0 
    while(integer > 0):
        #If modulo integer value is not 0
        if(integer%2 > 0):
            #It has a remainder of 1, add 1 to string
            revbinaryVal = revbinaryVal + "1"
        # Else
        else:
            #It has a remainder of 0, add 0 to string
            revbinaryVal = revbinaryVal + "0"
        # Divides the the integer and make it rounded
        integer = integer//2
    
     #Find the length of the string
    length = len(revbinaryVal)

    # If it is less than 15 
    if(length < 16):
        # Find the length we need need by subtracting it by 16
        padding = 16 - length
        # For loop to iterate to said length and add 0 at the end
        for i in range(padding):
            revbinaryVal = revbinaryVal + "0"
    
    # For loop to rewrite the binary in order
    for char in revbinaryVal:
        finalbinaryVal = char + finalbinaryVal

    # Return the 16 bit binary integer as a string
    return finalbinaryVal

#Function to convert 16 bit to decimal
#This function takes a string that is in 16 bit binary. It has a integer value of decimal that we reutrn and an empty string that is used to iterate through to reverse it.
# The reversing helps us get to the least significant to most signifcant bit for our calculations. Any value of 1 in the string we add the current decimal and multiply
# it the the power of 2 with the corresping i value. Once done we return our decimal value.
def binary16_toint(bit16input):
    
    # Our decimal value
    decimal = 0
    # Empty string 
    revbit16 = ''

    #Take the input string and reverses it
    for char in bit16input:
        revbit16 =  char + revbit16

    # As this loop goes 16 times
    for i in range(16):
        # if the char in string = '1'
        if(revbit16[i] == '1'):
            # Add the decimal value to it self and 2 to the power decided by i
            decimal = decimal + 2**i
    # Return the decimal value
    return decimal

#16 bit to 32 bit hexadecimal
# This function takes another binary 16 bit hexadeicmal value to convert to a string. We have an empty list and an empty string. We use a dictionarry to help create the string.
# First we pad the string into 32 bits. Then using a for loop we group the string into 4 pieces and add it to a list. Then we group that list and using the dictionary find
# the corresponding bianry values via the dictionary and append that value to the hexVal string. Once done we reutrn our string.
def binary16_toHexa(binary16value):

    # Empty list
    splitString = []
    # Empty string
    hexVal = ''

    # Dictionary for hex values for refrence when we make the string 
    binary_to_hex = {
        '0000' : '0',
        '0001': '1',
        '0010': '2',
        '0011': '3',
        '0100': '4',
        '0101': '5',
        '0110': '6',
        '0111': '7',
        '1000': '8',
        '1001': '9',
        '1010': 'A',
        '1011': 'B',
        '1100': 'C',
        '1101': 'D',
        '1110': 'E',
        '1111': 'F'    
    }
   
    # Padding the string to 32 bits
    for i in range(16):
        binary16value = "0" + binary16value
    
   #This loop start at 0, end at 32, and increases by 4 each time for our groups
    for i in range(0,32,4):
        #This appends the values based on above into 4 subgroups, by grabing 4 chars at a time since we jump by 4 each iteration 
        splitString.append(binary16value[i:i+4])
    
    # Iterating each part of the list
    for groups in splitString:
        # Finding corresponding hex value from group via dictionary and saving it to hexDig
        hexDig =  binary_to_hex[groups]
        # Adding hexdig value to the string
        hexVal = hexVal + hexDig
    # return our 32 bit hexadecimal number
    return hexVal

#Hexadecimal to decimal
#This fucntion takes a string of 32 bit hexadecimal value from the user. We have another decimal number and and empty string to reverse the hexadeicmal to
# make the math easier for us by orgnaizing to most and least significant bits. We use a libray that refrences the string values to the corresping integer.
# We convert the entire string to upper case to avoid confusion with the dictionary. We find the length of the string. Then reverse the loop and loop through
# through the reversed loop again in range of the length we found.We use a dictioanry to comapre the string values and return a decimal via the dictionary.
# Then we add the decimal value to the found integer times 16 to the power which will be determined by i.
def hexa32_toDec(hexaValue):

    # An empty decimal value
    hexdec = 0
    # An empty string
    revhexaValue = ' '
    
    # Dictionary to find match integer value based on char in string
    hex_to_binaryLetter = {
        '0' : 0,
        '1' : 1,
        '2' : 2,
        '3' : 3,
        '4' : 4,
        '5' : 5,
        '6' : 6,
        '7' : 7,
        '8' : 8,
        '9' : 9,
        'A' : 10,
        'B' :  11,
        'C' : 12,
        'D' : 13,
        'E': 14,
        'F' : 15
    }

    # Make whole string uppercase
    hexaValue = hexaValue.upper()
    # Find the length
    length_hex = len(hexaValue)

    #Reverse the order of string
    for char in hexaValue:
        revhexaValue = char + revhexaValue 
    
    # Loop string based on its length
    for i in range(length_hex):
        # Find the neede value by using dictioanry to return based on the char in string
        hexAdd = hex_to_binaryLetter[revhexaValue[i]]
        # Add and multiply by the power of 16 and i to find the decimmal value.
        hexdec = hexdec +  hexAdd * 16**i
    # Return the the decimal value
    return hexdec


 #The main function
 # Tells the user what this program is doing. While loop start immediately to ask for input. Prompts the user for it based on the input the user needs to enter
 # an integer value, 16 bit binary, 32 bit hexadecimal value. All conversions of that value and the inputed value will be printed out. Enter 4 is used to exit the program.
def main():

    # Tells user what this 
    print("This is the binary conversion calculator please choose the correpsoing number to an option below\n")

    # Value to decide inpur
    usrchoice = 0

    # While 4 is not entered
    while(usrchoice != 4): 
        
        # The options for this
        print("1. 16 bit binary value")
        print("2. 32 bit binary value")
        print("3. Integer Value")
        print("4. Quit")
        
        # Reads the sueres input
        usrchoice = int(input("Please enter an option 1 to 4: "))


        # If 1
        if(usrchoice == 1):
            
            # Enter a 16 bit bianry value
            binaryVal = input("Please enter a 16 bit binary value(Please make sure to type in 16 total bits: ")
            
            # Get its length if not ask for it again
            inputLengthVal1 = len(binaryVal)
            if(inputLengthVal1 != 16):
                 binaryVal = ' '
                 binaryVal = input("MAKE SURE IN 16 CHARATCERS TRY AGAIN:  ")
            
            #Print out input
            print("The 16 bit integer val: ")
            print(binaryVal)


            # Use function to convert it to integer and print it out
            print("The value in integer:")
            decVal = binary16_toint(binaryVal)
            print(decVal)
            
            # USe fucntion to convert the 16 bit into hexadecimal of 32 bit and print it out
            print("The value in 32 bit hexadecimal: ")
            hexa16 = binary16_toHexa(binaryVal)
            print(hexa16)
        # Or option 2
        elif(usrchoice == 2):
            
            # Enter a 32 bit hexadecimal value
            hexaVal = input("Pleasde enter a 32 bit hexadecimal value: ")
            
            # Print out the input
            print("The 32 bit hexadecimal value: ")
            print(hexaVal)
            
            # Use function to convert it to integer and print it out
            print("The corresponding Integer: ")
            hexatoDec = hexa32_toDec(hexaVal);
            print(hexatoDec)
            
            #Convert earlier integer to 16 bit binary and print it out
            print("The corresponding 16 bit binary")
            hexato16bit = int_16binary(hexatoDec)
            print(hexato16bit)
        # Or option 3
        elif(usrchoice == 3):

            # Take integer as input
            intval = int(input("Enter an integer value: "))
 
            # print out the input
            print("Integer Value: ")
            print(intval)

            # Convert input to 16 bit value via fucntion and print it out
            print("16 bit value: ")
            binary16 = int_16binary(intval)
            print(binary16)
            
            # Convert 16 bit from earlier to 32 bit hexadecimal and print it out
            print("32 bit hexadecimal: ")
            hexadecimal = binary16_toHexa(binary16)
            print(hexadecimal)
        # Or option 4
        elif(usrchoice == 4):
            # Send message to end program and end it 
            print("YOU HAVE EXITED THE PROGRAM")

 
if __name__ == "__main__":
    main()
