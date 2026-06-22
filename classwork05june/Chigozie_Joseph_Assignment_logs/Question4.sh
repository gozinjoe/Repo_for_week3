#!/bin/bash
logfile="classwork.log"
while true
do
 
  grep -i "failed password" "$logfile"
  sleep 5
  clear
done
