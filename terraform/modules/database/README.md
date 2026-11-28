# AWS Database Module

This module creates a DB subnet group from the two private database subnets,
a private MySQL primary, and a private read replica.

The primary has Multi-AZ enabled. RDS maintains a synchronous standby and can
fail over automatically; the standby is not a read endpoint. The separate read
replica uses asynchronous replication, can serve read traffic, and is not an
automatic failover target. It must be promoted if used as a replacement for the
primary.

Both instances are placed in the DB subnet group, have public accessibility
disabled, and use only the Database security group. That group accepts TCP
3306 only from the Application security group.

`manage_master_user_password = true` lets RDS generate and manage the master
password in AWS Secrets Manager. No password is declared in Terraform or
returned by module outputs. The secret ARN is available as a sensitive output.
The application should retrieve the secret at runtime through an appropriately
scoped IAM role in the compute phase.

The primary uses encrypted gp3 storage and a seven-day backup retention period.
Deletion protection and final snapshots are enabled to reduce accidental data
loss. Instance class and MySQL engine version are inputs because supported
classes/versions and cost vary by AWS region and environment.
