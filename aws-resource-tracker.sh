#!/bin/bash

	
########################################
# Script Name : AWS-Resource-Tracker.sh
# Description : Tracks AWS resource usage (EC2, S3, IAM, Lambda)
# Author      : Sai Prathyusha Danthuluri
# Created On  : 27-Feb-2026
# Version     : v1.0
# Use       : ./AWS-Resource-Tracker.sh
#######################################

set -x

#AWS EC2
#AWS S3
#AWS Lambda
#AWS IAM users


#list ec2 instances
echo "print list of ec2 instances"
aws ec2 describe-instances | jq '.Reservations[] .Instances[] .InstanceId[]' > resource_tracker.txt

#list s3 buckets
echo "print list of s3 buckets"
aws s3 ls >> resource_tracker.txt



#list lambda functions
echo "print list of lambda functions"
aws lambda list-functions >>  resource_tracker.txt



#list IAM users
echo "print list of iam users"
aws iam list-users >> resource_tracker.txt
