x#!/bin/bash
logfile="classwork.log"
echo "Enter an IP address to search:"
read ip
if grep -iq "$ip" "$logfile"
then 
   echo "IP found in logs"
else
   echo "IP not found"
fi
