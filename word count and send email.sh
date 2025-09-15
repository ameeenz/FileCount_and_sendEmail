#!/bin/bash

RECIPIENT_EMAIL="your_email@example.com"

TARGET_DIR="/"

# log tag in order to search logs easily
LOG_TAG="FileCountScript"

echo "starting script: $(date)"
# wc -l for for counting lines & ls -A for counting all items except . and ..
FILE_COUNT=$(ls -A "$TARGET_DIR" | wc -l)

# if counting was succesful
if [ $? -ne 0 ]; then
    # if counting faced an error, log it and quit
    echo "error in counting $TARGET_DIR"
    logger -t "$LOG_TAG" -p user.error "Failed to count files in $TARGET_DIR."
    exit 1
fi

# preparing email content
HOSTNAME=$(hostname)
SUBJECT="files count report $HOSTNAME - $(date +'%Y-%m-%d')"
BODY="automatically generated.

total count of files and directories on '$TARGET_DIR' in '$HOSTNAME' is: $FILE_COUNT
"

# send email and log it
echo -e "$BODY" | mail -s "$SUBJECT" "$RECIPIENT_EMAIL"

if [ $? -eq 0 ]; then
    # if email sent successfully
    echo "email sent successfully to $RECIPIENT_EMAIL ."
    logger -t "$LOG_TAG" "Script executed successfully. File count ($FILE_COUNT) sent to $RECIPIENT_EMAIL."
else
    # if sending email faced an error
    echo "error in sending email."
    logger -t "$LOG_TAG" -p user.error "Failed to send email to $RECIPIENT_EMAIL."
fi

echo "script has been finished: $(date)"
