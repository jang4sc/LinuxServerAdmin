#!/bin/bash

# 출력 포맷 상단 구분선
echo "----------------------------------------"

awk -F: '$3 >= 1000 && $3 <= 60000 {print $1}' /etc/passwd | while read -r USER
do
		GROUP_LIST=$(groups $USER)
    printf "%-20s : %s\n" "$USER" "$GROUP_LIST"
done

# 출력 포맷 하단 구분선
echo "----------------------------------------"
