# terraform-aws-web-stack

A classic three-tier web setup on AWS, written in Terraform: a load balancer, web servers that scale, and a private PostgreSQL database, spread over two data centres.

```mermaid
flowchart TB
    Internet --> LB[Load balancer]
    subgraph VPC
      subgraph Public subnets
        LB --> W1[Web server, zone A] & W2[Web server, zone B]
      end
      subgraph Private subnets
        W1 & W2 --> DB[(PostgreSQL on RDS)]
      end
    end
```

| Module | Creates |
|---|---|
| [network](modules/network/main.tf) | VPC, public and private subnets in two zones, routing |
| [web](modules/web/main.tf) | Load balancer, auto scaling group, security groups, IAM role |
| [database](modules/database/main.tf) | Encrypted RDS instance that only the web servers can reach |

## Choices

- **Security groups point at each other, not at IP ranges.** Internet to load balancer, load balancer to servers, servers to database. Nothing skips a step.
- **No SSH.** Shell access goes through AWS Session Manager, so no port is open and there are no keys to lose.
- **No password in the code.** RDS makes one and stores it in Secrets Manager.
- **Web servers sit in public subnets** to avoid paying for a NAT gateway. They still accept traffic only from the load balancer. In production I would move them to private subnets behind NAT.

## Use it

This creates resources that cost money by the hour, mainly the load balancer, the servers and the database. Destroy it when you're done.

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Settings are in [variables.tf](variables.tf).

## Status and limits

CI checks formatting and validity on every push. The stack hasn't been applied to a live AWS account yet. It serves plain HTTP (HTTPS needs a domain and certificate), the database runs in one zone, and state is stored locally.
