#!/bin/bash
log_file="classwork_fn.log"

#Function 1: show failed login attempts
failed_logins() {
     echo "=== Failed Logins==="
     grep -i "failed password" "$log_file"
    fail_count=$(grep -i -c "failed password" "$log_file")
     echo "Total Failed Login Attempts: $fail_count"
     echo " "
}

#Function 2: show successful login attempts
successful_logins() {
     echo "=== Successful Login Attempts ==="
     grep -i "accepted password" "$log_file" | awk '{print $8, $10}'
}
#Function 3: check security status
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
successful_logins
security_status
