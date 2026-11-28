# AWS Security Module

This module creates security groups for the three application tiers and their
load balancers:

- Public load balancer: allows HTTP and HTTPS from the internet; allows TCP
  3000 egress only to the public Web subnet CIDRs.
- Web: allows TCP 3000 ingress only from the public LB subnet CIDRs, TCP 3001
  egress only to the private Application subnet CIDRs, and HTTPS egress for
  instance bootstrap and package downloads.
- Internal load balancer: allows TCP 3001 ingress only from the public Web
  subnet CIDRs and TCP 3001 egress only to the private Application subnet CIDRs.
- Application: allows TCP 3001 ingress only from the Application subnet CIDRs
  (where the internal load balancer resides), TCP 3306 egress only to the
  Database subnet CIDRs, and HTTPS egress for bootstrap and AWS service access.
- Database: allows TCP 3306 ingress only from the Application security group.

All other ingress and egress are denied. Security groups are stateful, so
responses to permitted connections do not need separate egress rules. The
public load balancer's HTTP/HTTPS ingress is the intentional internet-facing
exception; Web targets, port 3001, and MySQL port 3306 are not directly exposed
to the internet.

The root module passes the VPC and subnet CIDRs from the network module, and
exports the tier and load balancer security group IDs for use by the
load-balancing, compute, and database modules.
