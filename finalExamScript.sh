#! /usr/bin/env bash

# Copyright (c) Ryan Rupakheti May 13 2025
#

printf "
1. Answer the following questions using Unix user commands (50 points)
   Using sed and awk to trim the output of commands to provide the exact answer
   will get 10%% extra points on each question\n\n"

printf "
    a. What is the current version of Linux kernel you are using?\n"
    #This will specfically print out the version
    uname -a
    
printf "
    b. Print the linux distribution that you are using\n\n"
    lsb_release -a
    
printf "
    c. What is the current version of bash you are using?\n\n"
    bash --version

    
printf "
    d. What is the PID of the current bash process?\n\n"
    echo $$

printf "
    e. Print the file permission string of this script\n"
    ls -l part1.sh | awk '{print $1}'

printf "
2. Write the commands to do the following filesystem operations (150
points)\n"

printf "
    a. Create two users : alice and bob and add them to a group called
       test_users
       After executing the commands, use sudo command to print the
       groups of alice and bob. (Remember to create each user with thier respective
       home directory)(20 points)\n"
       
       #Creating user and -m will amke the /home/alice directory and one for bob aswell
       useradd -m alice
       useradd -m bob

       #Create a group for test_user
       groupadd test_users
       
       #Add them to group
       usermod -a -G test_users alice
       usermod -a -G test_users bob

       #Print out the groups each user is in
       sudo groups alice
       sudo groups bob

printf "
    b. Create the following three empty files and one directory inside /home/alice/ :%s \n\n" "
          alice.txt bob.txt both.txt
          docker_test/

          List the created files using list command (30 points)"
          
          #Go to /home/alice directory
          cd /home/alice/

          #create files
          touch alice.txt
          touch bob.txt
          touch both.txt
          
          #Make directory
          mkdir docker_test
          
          #List all files and directories
          ls -la
          
printf "
    c. Make alice the owner of the files alice.txt and both.txt
       Make bob the owner of bob.txt
       Change the effective groups of the directory to
       test_users (30 points)\n"
       
      # Change ownership of files
      chown alice alice.txt
      chown alice both.txt
      chown bob bob.txt

      #Change the groups for docker_test directory
      chgrp test_users /home/alice/docker_test
       
printf "
    d. Write a sample line of text in alice.txt from alice's profile and using
       access control list, give bob permission to read and write the contents of alice.txt
    
       Print the current ACL for alice.txt and run cat on alice.txt from bob's
       profile (70 points). \n"
       
       #As alice profile put this line in alice.txt
       sudo -u alice bash -c "echo This is a test string from Alice >> alice.txt"

       #Give bob read write permisiion
       setfacl -m u:bob:rw alice.txt

       # Print out the ACL for it
       getfacl alice.txt
  
       #From bob profile read it
       sudo -u bob -c "cat alice.txt"
        
printf "
\n\n
3. Initialize /home/alice/docker_test as a git repository and do the following
(50 points):

    * Create an empty file named Docker file
    * Using echo, populate the Docker file to use the official ubuntu image
      and install nginx in that instance. (You can use previous assignments as an example)
    * Create an empty file app.sh
    * Populate app.sh
      use sed to add the following line in the file
      /var/www/html/*.html
    
      <p> This is the final exam submission of YOUR_FIRST_NAME on May 13th </p>
      
    
    Hint: The line number to enter this can be found using the command in the 
    comment in line 77:
    
    linenum=$(($(cat *.html -n | tail -1 | awk '{print $1}') - 2))"
    
    #Change the diretcory and intilize it
    cd /home/alice/docker_test
    git init
    
    #Create our docker file
    touch Dockerfile
    
    #Add the ubuntu image
    echo "FROM ubuntu" >> Dockerfile
    #Install nginx
    echo "RUN apt-get update && apt-get install -y nginx" >> Dockerfile
    
    #Create another script
    touch app.sh
    #Make the shabang in it
    echo "#!/usr/bin/env bash" >> app.sh
    echo "touch /var/www/html/*.html" >> app.sh
    echo "linenum=$(($(cat *.html -n | tail -1 | awk '{print $1}') - 2))" >> app.sh
    echo "sed -i '${linenum}s/This is the final exam submission of Ryan Rupakheti on May 13th/' /var/www/html/*.html" >> app.sh
    
    printf "
    \n
      Restart the nginx server from the app script
    
    * Commit all these new addition with a git commit message
    * print the git log here\n\n"
    
    #Put it to restart in script
    echo "service nginx restart" >> app.sh
    
    #Adds all stuff to import from this directory
    git add .
    #This will show a message and push them
    git commit -m "This is for question 3"
    git log
