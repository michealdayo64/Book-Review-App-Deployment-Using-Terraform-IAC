# AWS Load Balancing Module

This module creates:

- An internet-facing Application Load Balancer in the public Web subnets, with
  an HTTP listener on port 80 forwarding to the Web target group on port 3000.
- An internal Application Load Balancer in the private Application subnets,
  with an HTTP listener on port 3001 forwarding to the backend target group on
  port 3001.
- HTTP health checks on `/` for both target groups, expecting status codes
  200-399.

Each ALB uses its corresponding security group output from the security module.
The security module remains independent of this module: its ALB egress rules are
scoped to the relevant subnet CIDRs rather than referencing ALB security groups.

Target groups use `instance` target type and are intentionally not attached to
instances here; the later compute module can register instances or associate
the target groups with Auto Scaling Groups. Until targets are registered, the
target groups will have no healthy targets.

The public listener is HTTP-only because this phase has no ACM certificate
input. Configure an HTTPS listener and HTTP-to-HTTPS redirect before using the
public endpoint for production traffic.
