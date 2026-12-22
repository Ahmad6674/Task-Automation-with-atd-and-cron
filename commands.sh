#!/bin/bash

# Task 1: Check atd
rpm -q at
sudo systemctl status atd

# Task 2: Schedule one-time job
echo 'date >> /tmp/at-test. txt; uptime >> /tmp/at-test. txt; uname -a >> /tmp/at-test. txt' | at now + 2 minutes

# Task 3: Check pending jobs
atq

# Task 4: Cancel a job
# Replace JOB_ID with the actual job number
# atrm 9

# Task 5: Check cron service
sudo systemctl status crond

# Task 6: Recurring task
# * * * * * date >> /tmp/cron-test.txt

# Task 8: Daily maintenance
# 0 2 * * * echo "Off-Peak Daily Schedules" >> /tmp/daily-task.txt
