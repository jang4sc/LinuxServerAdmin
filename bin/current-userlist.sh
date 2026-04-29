#!/bin/bash
# 출력 포맷
# ----------------------------------------
# user1: user1, docker, sshgroups
# user2: user2, docker
# user3: ....
# ----------------------------------------

set -e

# Variable
PASSWD=/etc/passwd

# TMP File
mkdir -p /root/bin/temp
TMP1=/root/bin/temp/userlist.txt

# Code
awk -F: '$3 >= 1000 && $3 <= 60000 {print $1}' "$PASSWD" > $TMP1

cat $TMP1 | while read USER
do

cat <<EOF
$(groups $USER)
EOF

done


