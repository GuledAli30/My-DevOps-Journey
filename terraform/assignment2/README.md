# NGINX Web Server on AWS with Terraform and cloud-init

Deploys an NGINX web server on AWS using Terraform. The server configures itself on first boot with cloud-init, so there is no need to log in and set it up by hand.

## Architecture

```mermaid
flowchart LR
    U[Browser] -->|HTTP :80| IGW[Internet gateway]
    subgraph VPC [VPC 10.0.0.0/16]
        subgraph SN [Public subnet 10.0.1.0/24]
            EC2[EC2 instance<br/>Ubuntu 24.04 + NGINX]
        end
    end
    IGW --> EC2
```

- **Network:** custom VPC with a public subnet, internet gateway and route table
- **Security group:** allows HTTP in from anywhere. SSH is not open
- **Server:** EC2 `t3.micro` running the latest Ubuntu 24.04 image, looked up automatically
- **Setup:** cloud-init installs NGINX, writes the web page and starts the service

## Project structure

| File | Purpose |
|---|---|
| `providers.tf` | Terraform and AWS provider versions, region |
| `network.tf` | VPC, subnet, internet gateway and routing |
| `main.tf` | Security group, AMI lookup and EC2 instance |
| `variables.tf` | Input variables and defaults |
| `terraform.tfvars` | Values used for this deployment |
| `outputs.tf` | Public IP and website URL |
| `cloud-init/web.yaml` | Server setup on first boot |

## How to deploy

**You need:** Terraform 1.5 or later, and AWS credentials set up with `aws configure`.

```bash
terraform init
terraform plan
terraform apply
```

Wait a minute or two for cloud-init to finish, then open the `website_url` output in your browser.

Remove everything when you're done, to avoid charges:

```bash
terraform destroy
```

## Inputs

| Variable | Default | Description |
|---|---|---|
| `aws_region` | `eu-west-2` | AWS region to deploy into |
| `instance_type` | `t3.micro` | EC2 instance size |
| `project_name` | `assignment-2` | Used to name and tag resources |

## Design choices

- **AMI lookup:** Terraform finds the latest Ubuntu image, so there is no AMI ID to keep up to date.
- **Replace on change:** `user_data_replace_on_change` is on, so editing the cloud-init file builds a new server instead of leaving the old setup running.

## Possible improvements

- Add HTTPS with a domain, an ACM certificate and a load balancer
- Store Terraform state remotely in S3 with locking
- Move the server to a private subnet behind the load balancer
