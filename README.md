# Automated Web Server Deployment using Terraform & Ansible on AWS

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)

---

## Project Overview

This project automates the **complete deployment of a web server on AWS** using two industry-standard DevOps tools:

- **Terraform** — Provisions the cloud infrastructure (EC2 instance + Security Group)
- **Ansible** — Configures the server, installs Nginx, and deploys a static HTML page

> No manual server setup. No clicking on AWS Console. Everything is **code-driven and repeatable.**

---

## Architecture Flow

```
┌─────────────────────────────────────────────────────────┐
│                    Developer Machine                    │
│                                                         │
│  1. terraform apply  ──────►  AWS EC2 (Ubuntu)          │
│                               + Security Group          │
│                               (Port 22, 80 open)        │
│                                     │                   │
│  2. ansible-playbook  ─────────────►│                   │
│     - Install Nginx                 │                   │
│     - Copy index.html               │                   │
│     - Start Nginx service           │                   │
└─────────────────────────────────────┼───────────────────┘
                                      ▼
                            http://13.233.33.36
                          (HTML Page Live in Browser)
```

---

## Tech Stack

| Tool | Purpose |
|------|---------|
| **Terraform (HCL)** | Infrastructure provisioning on AWS |
| **AWS EC2** | Ubuntu cloud server to host the website |
| **AWS Security Group** | Firewall rules — allow HTTP (80) & SSH (22) |
| **Ansible** | Server configuration & application deployment |
| **Ansible Roles** | Organized, reusable playbook structure |
| **Nginx** | Web server to serve the static HTML page |
| **HTML** | Static web page deployed on the server |

---

## Project Structure

```
devops-project/
│
├── terraform/
│   ├── main.tf             # AWS provider, EC2 instance, Security Group
│   ├── variables.tf        # Input variables (region, AMI ID, instance type)
│   ├── terraform.tfvars    # Actual values for variables
│   └── outputs.tf          # Outputs EC2 public IP after apply
│
└── ansible/
    ├── inventory.ini           # Target server IP (EC2 public IP)
    ├── playbook.yml            # Main playbook — calls webserver role
    └── roles/
        └── webserver/
            ├── tasks/
            │   └── main.yml    # Install Nginx, copy HTML, enable service
            └── files/
                └── index.html  # Static HTML page to be deployed
```

---


## Step-by-Step Deployment

### Step 1 — Clone the Repository

```bash
git clone https://github.com/akash-ahirwar02/terraform-ansible-html-pg.git
cd terraform-ansible-html-pg
```

### Step 2 — Provision AWS Infrastructure with Terraform

```bash
cd terraform/

# Initialize Terraform (downloads AWS provider)
terraform init

# Preview what resources will be created
terraform plan

# Create EC2 instance + Security Group on AWS
terraform apply -auto-approve
```


### Step 3 — Update Ansible Inventory

Copy the EC2 public IP from Terraform output and update:

```ini
# ansible/inventory.ini
[webservers]
13.233.33.36 ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/your-key.pem
```

### Step 4 — Configure Server & Deploy with Ansible

```bash
cd ../ansible/

# Run the playbook
ansible-playbook -i inventory.ini playbook.yml
```

Ansible will automatically:
- Install **Nginx** on the EC2 server
- Copy `index.html` to Nginx's web root (`/var/www/html/`)
- Start and enable the **Nginx service**

---


## Screenshots

### 1. Terraform — EC2 Created Successfully
<img width="1116" height="136" alt="Screenshot_7" src="https://github.com/user-attachments/assets/2af488ff-f5d6-45ad-b878-0afce4d398be" />

### 2. Ansible Playbook — All Tasks Passed
<img width="1136" height="527" alt="Screenshot_5" src="https://github.com/user-attachments/assets/dda591d1-6730-4f99-a3bb-408f8fc9d943" />

### 3. HTML Page Live in Browser via Nginx
<img width="1130" height="489" alt="Screenshot_8" src="https://github.com/user-attachments/assets/6c1c9d8e-d628-462f-b182-38c6019fd89f" />

---

## Key Concepts Implemented

### Why Terraform?
Terraform lets us define AWS infrastructure as code. Instead of manually creating EC2 and Security Groups on AWS Console, we write `.tf` files which are **version-controlled, repeatable, and team-friendly.**

### Why Ansible?
Ansible automates server configuration. After Terraform creates the server, Ansible SSHes into it and runs tasks — no manual commands needed on the server.

### Why Ansible Roles?
Roles keep the playbook **organized and reusable**. The `webserver` role contains all tasks related to Nginx setup, making it easy to reuse in other projects.

### Why Nginx?
Nginx is a **lightweight, high-performance web server** widely used in production. It is more efficient than Apache for serving static content and handles concurrent connections better.

### What does the Security Group do?
The Security Group acts as a **virtual firewall** for the EC2 instance:
- **Port 22 (SSH)** — Allows Ansible to connect and configure the server
- **Port 80 (HTTP)** — Allows users to access the web page in browser

---

## Interview Questions This Project Covers

| Question | Answer covered in this project |
|----------|-------------------------------|
| What is IaC? | Terraform provisions infra from code |
| Terraform vs Ansible? | Terraform = infra provisioning, Ansible = config management |
| What is idempotency? | Ansible tasks are safe to run multiple times |
| What is an Ansible Role? | Structured, reusable way to organize playbooks |
| How does Nginx work? | Serves static HTML on port 80 |
| What is a Security Group? | AWS firewall controlling inbound/outbound traffic |

---

## 🧹 Destroy Infrastructure (Avoid AWS Charges)

```bash
cd terraform/
terraform destroy -auto-approve
```


## What I Learned

- Provisioning AWS infrastructure using **Terraform HCL**
- Writing **Ansible playbooks and roles** for server configuration
- Deploying and managing **Nginx web server** on Linux
- Connecting Terraform and Ansible for a **complete DevOps pipeline**
- Understanding **AWS EC2, Security Groups, and SSH-based access**

---


**Akash Ahirwar**
🔗 [GitHub Profile](https://github.com/akash-ahirwar02/terraform-ansible-html-pg)

---

