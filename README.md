# My DevOps Journey

<div style="display: flex; justify-content: space-around;">

<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linux/linux-original.svg" alt="Linux" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg" alt="Git" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bash/bash-original.svg" alt="Bash" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg" alt="Docker" width="100"/>
<img src="https://upload.wikimedia.org/wikipedia/commons/9/93/Amazon_Web_Services_Logo.svg" alt="AWS" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg" alt="Terraform" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/githubactions/githubactions-original.svg" alt="GitHub Actions" width="100"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-original.svg" alt="Kubernetes" width="100"/>

</div>


Welcome to **My DevOps Journey** repository! This is where I document my progress, challenges, and learnings as I work through various DevOps concepts, tools, and projects. Below is a breakdown of what's inside the repository, what's been completed, and what's in progress.

## 🚀 Current Progress

| Stage         | Status                |
|---------------|-----------------------|
| **Linux/Bash**      | ✅ Completed        |
| **Git**             | ✅ Completed        |
| **Networking Module**| ✅ Completed        |
| **Docker**          | ✅ Completed        |
| **AWS**             | ✅ Completed        |
| **Terraform**       | ✅ Completed        |
| **CI/CD**           | ✅ Completed        |
| **Kubernetes**      | 🚧 In Progress      |

---

## 📂 Repository Structure

- **[bash/](bash)** and **[challenges/](challenges)**  
  Bash scripts I've written as part of my learning process, covering common automation tasks, file handling, and condition checks, plus my Bash Battle Arena solutions.

- **[linux/](linux)**  
  My notes from the OverTheWire Bandit command-line challenges.

- **[networking/](networking)**  
  Screenshots from my networking assignment, including setting up an EC2 instance with NGINX and configuring DNS records with Cloudflare.

- **[Docker/](Docker)**  
  Docker-related projects, including my **[multi-container Flask and Redis app](Docker/counter-flask)**, Dockerfiles, and `docker-compose` configurations.

- **[aws/](aws)**  
  AWS assignments, including a custom VPC with public and private subnets, and an **[Application Load Balancer](aws/assignment-2-alb)** in front of two EC2 instances.

- **[terraform/](terraform)**  
  AWS infrastructure as code: a **[WordPress deployment](terraform/assignment1)** and an **[NGINX web server set up with cloud-init](terraform/assignment2)**.

- **[cicd/](cicd)**  
  CI/CD exercises, including YAML syntax.

- **[kubernetes/](kubernetes)**  
  A multi-node `kind` cluster configuration and my first pod manifest.

---

## 🌟 Highlights

### Bash Scripting
- Automated tasks using scripts to manage directories, handle files, and perform system checks.

### Docker
- Built a **multi-container Flask + Redis** app with Docker Compose, using **NGINX** to load balance across multiple Flask containers and a volume to keep data between restarts.

### AWS
- Launched EC2 instances and configured them to serve web applications with **NGINX** on a custom domain.
- Built a VPC with public and private subnets, an internet gateway, and a NAT gateway.
- Set up an **Application Load Balancer** across two Availability Zones, with servers that only accept web traffic from the load balancer.

### Terraform
- Deployed **WordPress** on AWS in a custom VPC, installed automatically on first boot.
- Deployed an **NGINX** web server configured with **cloud-init**.

---

## 🔄 In Progress

- Learning **Kubernetes**, starting with a local multi-node cluster using `kind`.

---

## 🔧 Tools & Technologies

- **Linux**
- **Git**
- **Bash**
- **Docker**
- **AWS**
- **Terraform**
- **GitHub Actions**
- **Kubernetes**

---

Stay tuned as I continue to document more of my DevOps journey!
