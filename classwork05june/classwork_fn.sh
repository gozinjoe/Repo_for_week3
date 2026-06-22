#!/bin/bash
log_file="classwork_fn.log"

# Function 1: show failed login attempts
failed_logins() {
     echo "=== Failed Logins==="
     grep -i "failed password" "$log_file"
     echo
}

# Function 2: count failed logins 
count_failed_logins() {
     fail_count=$(grep -i "failed password" "$log_file" | wc -l)
     echo "Total Failed Login Attempts: $fail_count"
     echo " "
}

# Function 3: show successful login attempts
successful_logins() {
     echo "=== Successful Login Attempts ==="
     grep -i "accepted password" "$log_file"
     echo 
     grep -i "accepted password" "$log_file" | awk '{print "User:", $8 " "" "" " "IP:", $10}' 
     echo " "
}

#Function 4: check security status
security_status() {
     fail_count=$(grep -i -c "Failed password" "$log_file")
    
     if [ "$fail_count" -gt 15 ]
     then
        echo "Possible Brute force attack"
     else
        echo "System Staus Normal"
     fi
}

# call the functions
failed_logins
count_failed_logins
successful_logins
security_status
