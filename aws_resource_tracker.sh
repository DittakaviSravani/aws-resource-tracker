#!/bin/bash
#
#Author:Sravani
#Date:19/03/2026
#
#
#Version:v1
#
#This script will report the aws usage

#AWS S3
#Aws EC2
#AWs Lambda
#AWS IAM USERS

set -x


OUTPUT_FILE="resourceTracker"

echo "===== AWS RESOURCE REPORT =====" > $OUTPUT_FILE
#List s3 buckets
echo "print list of s3 buckets"
aws s3 ls >> $OUTPUT_FILE

# List EC2 instances
echo "print list of ec2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> $OUTPUT_FILE

#List of lambda
echo "print list of lambda"
aws lambda list-functions >> $OUTPUT_FILE

#List iam users
echo "print list of iam users"
aws iam list-users >> $OUTPUT_FILE

echo "Report generated: $OUTPUT_FILE"
MAIL_ID="sravanidittakavi@gmail.com"

mail -s "AWS Daily Resource Report" $MAIL_ID < resourceTracker

msmtp sravanidittakavi@gmail.com < resourceTracker

echo -e "Subject: AWS Daily Report\n\n$(cat resourceTracker)" | msmtp sravanidittakavi@gmail.com
export PATH=/usr/local/bin:/usr/bin:/bin

