#!/run/current-system/sw/bin/bash

#This is the required file path for my specific Linux
#Distro Your more likely to have luck with the one
#below.

#!/bin/bash

# use "which bash" in the terminal to find the file
# path for your shell. Then copy & paste it after "#!"
# at the top: don't forget to do this for mpt aswell

#each sample you want to train with has to be assigned to s#
echo tomato
s1='example1.mp3'

s2='example2.mp3'

mpt_menu(){
	menu=1
	while [ $menu -eq 1 ]
	do
	    #you could simply Comment out the exercises
	    #you don't need. Or you could assign
		echo "wellcome to the pronunciation trainer!"
		echo "what sounds do you want to train?"
		echo "2) minimal pairs trainer"
		echo "3) tripple sample trainer"
		echo "4) quadruple sample trainer"
		echo "5) quintuple sample trainer"
		echo "6) sextuple sample trainer"
		echo "7) heptuple sample trainer"
		echo "8) octuple sample trainer"
		echo "9) nine samples trainer"
		echo "99) exit"
		read -p ": " a1
		case $a1 in
		    #As you can see, you need to put
		    #mpt in the home directory.
			 2) ~/mpt 2 $s1 $s2;;
		    #The first argument tells mpt what
		    #kind of exercise you want to
		    #have. or how many samples you want
		    #to train with in a session
			 3) ~/mpt 3 $s1 $s2 $s2;;
		    #if you want to creat variations of
		    #multiple minimal pairs instead:
		    #then you could then you could
		    #comment out the switch cases with
		    #more than 3 arguments & replace
		    #them with different pairs.
		    #Remember to also change the echo
		    #commands.

 			 # 3) ~/mpt 2 $s1 $s3;;
			 # 4) ~/mpt 2 $s1 $s4;;
			 # 5) ~/mpt 2 $s3 $s4;;
			 4) ~/mpt 4 $s1 $s2 $s2 $s2;;
			 5) ~/mpt 5 $s1 $s2 $s2 $s2 $s2;;
			 6) ~/mpt 6 $s1 $s2 $s2 $s2 $s2 $s2;;
			 7) ~/mpt 7 $s1 $s2 $s2 $s2 $s2 $s2 $s2;;
			 8) ~/mpt 8 $s1 $s2 $s2 $s2 $s2 $s2 $s2 $s2;;
			 9) ~/mpt 9 $s1 $s2 $s3 $s4 $s5 $s6 $s7 $s8 $s9;;
			 99) exit;;
			 *) echo "Please enter a valid option"
		 esac
	done
}
mpt_menu
