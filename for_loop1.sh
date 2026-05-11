#!/bin/bash
<<info
To repeat any step in the code based on the condition for that we use this looping concept.
For loop conditions,
Eg: To print 1 to 10: Starting point=1, End point is: 10, increment/decrement= +/-
Eg: to print 5 to 1: starting point 5, End point is: 1, increment,decrement=+/-
info

for (( i=1 ;i<=10 ; i++ ))
do	
	echo "Hello"
	echo "$i"
done


