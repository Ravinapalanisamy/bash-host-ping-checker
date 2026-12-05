#!/bin/bash

# List of hosts to check
hosts=("127.0.0.1" "8.8.8.8" "example.com")

# Create result file
output="ping_results.txt"

echo "Host Ping Check Results" > "$output"
echo "-----------------------" >> "$output"

# Check each host
for host in "${hosts[@]}"
do
    if ping -c 1 -W 2 "$host" > /dev/null 2>&1
    then
        echo "$host is reachable" | tee -a "$output"
    else
        echo "$host is not reachable" | tee -a "$output"
    fi
done

echo "Results saved in $output"
