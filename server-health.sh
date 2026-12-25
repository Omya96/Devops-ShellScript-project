#!/bin/bash


THRESHOLD=80

DISK=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}' )

	echo "Disk Usage: ${DISK}%"

	if [ "$DISK" -ge "$THRESHOLD" ]; then
		echo "Warning: Disk usage is high!"
			else
		echo "Disk usage is normal."
	fi




MEMORY=$(free | awk '/^Mem:/ {printf "%.0f", ($2-$7)/$2*100}')
	
	echo "Memory Usage: ${MEMORY}%"

	if [ "$MEMORY" -ge 80 ]; then
    		echo "WARNING: Memory usage is high!"
	else
    		echo "Memory usage is normal."
	fi



	CPU=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
    for (i=1; i<=NF; i++) {
        if ($i ~ /id/) {
            gsub(/[^0-9.]/,"",$i)
            print 100-$i
            exit
        }
    }
}')


	if awk -v cpu="$CPU" 'BEGIN {exit !(cpu >= 80)}'; then
    		echo "WARNING: CPU usage is high!"
	else
    echo "CPU usage is normal."
fi



SERVICES=("ssh" "nginx" "cron")
echo "Checking Services..."

	for SERVICE in "${SERVICES[@]}"
	do
		if systemctl is-active --quiet "$SERVICE"; then
			echo "$SERVICE: RUNNING"
	else
			echo "$SERVICE: STOPPED"
		fi
	done
