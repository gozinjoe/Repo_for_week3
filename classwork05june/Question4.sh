#!/bin/bash
logfile="classwork.log"
while true
do
 
  clear 
  grep -i "failed password" "$logfile"
  sleep 5
  clear
done
