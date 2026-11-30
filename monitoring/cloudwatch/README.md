# AWS CloudWatch Monitoring

## Overview
Amazon CloudWatch monitors the EC2 instance hosting the React E-commerce application.

## EC2 Monitoring
- Region: ap-south-1 (Mumbai)
- Instance: React-Ecommerce-DevOps-Server
- Metric: CPUUtilization
- Statistic: Average
- Period: 5 minutes

## CloudWatch Alarm
- Alarm Name: React-Ecommerce-EC2-High-CPU
- Condition: CPU utilization greater than 80%
- Evaluation: 1 out of 1 datapoints
- Missing data: Treat as missing

## Notifications
Amazon SNS sends email notifications when the CloudWatch alarm enters the ALARM state.

SNS Topic: react-ecommerce-alerts

Email subscription: Confirmed

## Monitoring Architecture

EC2 Instance
    |
    v
CloudWatch CPU Metric
    |
    v
CloudWatch Alarm
    |
    v
Amazon SNS
    |
    v
Email Notification
