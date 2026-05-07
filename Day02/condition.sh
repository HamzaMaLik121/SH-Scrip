#!/bin/bash

read -p "jhetalal ne kisko mur ke dheka" jhetalal
read -p " pyar kitna" pyar
if [[ $jhetalal == "babita" ]];
	then
		echo "loyal"
	elif [[ $pyar -ge 100 ]];
	then
		echo "loyal"
		
	else
		echo "not loyal"

fi


