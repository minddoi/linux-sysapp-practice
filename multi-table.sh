#!/bin/sh

if [ $# -ne 2 ]; then
	echo "Invaild input"
	echo "Usage: $0 <rows> <colums>"
	exit 1
fi

rows=$1
cols=$2

if [ $rows -le 0 ] || [ $cols -le 0 ]; then
	echo "Invalid input"
	echo "Input must be greater than 0"
	exit 1
fi

for i in $(seq 1 $rows)
do
	line=""
	for j in $(seq 1 $cols)
	do
	line="$line $i*$j=$(expr $i \* $j)"
	done
	echo $line
done

exit 0
