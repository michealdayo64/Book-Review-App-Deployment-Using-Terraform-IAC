# AWS Compute Module

This module creates two fixed-size, two-instance Auto Scaling Groups. Each
group spans both supplied subnets and registers with its existing ALB target
group:

- Web instances use the public Web subnets and the public ALB target group on
  port 3000. Nginx listens on 3000; PM2 runs the production Next.js server on
  loopback port 3001. Browser API calls use `/api`, which Nginx proxies to the
  internal ALB.
- Application instances use private App subnets and the internal ALB target
  group on port 3001. The systemd service explicitly sets `PORT=3001` and runs
  Express with `pm2-runtime`.

The Web instances receive public IPv4 addresses for package/bootstrap
downloads, but their security group only permits inbound port 3000 from the
public subnet CIDRs; there is no SSH ingress. App instances have no public
address. The App ASG requires a NAT gateway for repository/package downloads
and Secrets Manager access.

Both tiers use EC2 instance profiles with Systems Manager access. Only the App
role can call `secretsmanager:GetSecretValue`, and only for the RDS master
secret ARN and the separately provisioned JWT secret ARN. User data contains
the ARNs, not the secret values. At service startup, the App helper retrieves
both secrets, exports the database username/password and `JWT_SECRET` to the
process environment, and starts PM2. The secret values are not written to user
data or an environment file. The supplied JWT secret ARN must point to a
pre-created Secrets Manager secret whose `SecretString` is the signing secret.

The frontend is built with `NEXT_PUBLIC_API_URL=/api` so browser requests stay
on the public origin; Nginx proxies them to the private internal ALB. The
backend CORS allowlist uses the public ALB DNS name.
