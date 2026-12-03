# Assignment 2: ALB + Two EC2 Instances

- Region: eu-west-2
- VPC: a2-vpc (10.0.0.0/16), 2 public subnets in eu-west-2a and eu-west-2b
- Security groups: a2-alb-sg (HTTP from anywhere), a2-ec2-sg (HTTP from a2-alb-sg only)
- Note: EC2s are in public subnets for simplicity; production would use private subnets + NAT