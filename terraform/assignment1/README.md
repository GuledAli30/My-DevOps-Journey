# WordPress on AWS with Terraform

Deploys a complete WordPress stack on AWS using Terraform, with networking, security and server bootstrapping all defined as code.

[live Site] <img width="1913" height="1036" alt="wp-visit site" src="https://github.com/user-attachments/assets/7ad9e255-0c09-4c9c-ae25-c062b3ef91bb" />



## Architecture
- Custom VPC with a public subnet, internet gateway and route table
- Security group: HTTP open to the world, SSH restricted to my IP
- EC2 (Ubuntu 22.04, t3.micro) bootstrapped with user data: Apache, MySQL, PHP and WordPress
- Latest Ubuntu AMI looked up dynamically; all resources tagged

## Project structure
| File | Purpose |
|---|---|
| main.tf | Provider, VPC, security group, EC2 |
| variables.tf | Inputs (region, instance type, DB settings) |
| outputs.tf | Instance ID, public IP, WordPress URL |
| user_data.sh | Installs the LAMP stack and WordPress on first boot |

## How to deploy
1. Create terraform.tfvars with my_ip and db_password
2. terraform init
3. terraform plan
4. terraform apply
5. Wait 3 to 5 minutes, then open the wordpress_url output
6. terraform destroy when finished

## Screenshots
### AWS CLI configured
[aws-cli] <img width="1218" height="391" alt="aws-configure" src="https://github.com/user-attachments/assets/02fcf2b3-703e-41a6-9f4d-cf374f20a07c" />

### Init and validate
[init-validate] <img width="1221" height="396" alt="terraform-init   validate" src="https://github.com/user-attachments/assets/eff055a9-48f4-403e-a7dc-9ff01aa88cf0" />

### Plan
[IMG 03-plan]
### Apply and outputs
[IMG 04-apply]
### WordPress setup
[IMG 05-wp-setup]
### Dashboard
[IMG 06-dashboard]

## What I learned
- The Terraform workflow: init, plan, apply, destroy
- Building AWS networking from scratch and what makes a subnet public
- Passing variables into user data with templatefile()
- Keeping secrets out of Git with sensitive variables and .gitignore

## Next improvements
- Remote state in S3 with locking
- Move MySQL to RDS and the password to Secrets Manager
- HTTPS with a domain, ACM and a load balancer
- Replace SSH with SSM Session Manager
- CI/CD with GitHub Actions running fmt, validate and plan on pull requests
