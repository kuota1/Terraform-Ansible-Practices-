# Terraform & Ansible Practices

This repository contains my hands-on practices and projects using **Terraform** and **Ansible**.  
The goal is to strengthen my skills in **Infrastructure as Code (IaC)**, automation, and cloud provisioning with AWS services.  

---

## 📂 Repository Structure

- **ECS/**  
  Terraform modules and configurations to deploy Amazon ECS clusters, services, and supporting infrastructure.  
  - `e1-ecs-module.tf` → ECS module definition.  
  - `e2-ecs-service.tf` → ECS service deployment.  
  - `s1-sg.tf` → Security Group definitions.  
  - `v1-vpc-variables.tf` → VPC variables.  
  - `v2-vpc-module.tf` → VPC module.  

- **EKS/**  
  Terraform modules for Amazon EKS (Elastic Kubernetes Service) with supporting infrastructure and secrets.  
  - `e1-eks-module.tf` → EKS module definition.  
  - `r1-modulo_rds.tf` → RDS module (for DB integration).  
  - `s1-sg.tf` → Security Group definitions.  
  - `s1-secret-rds.tf` → RDS secrets.  
  - `secrets.tfvars` → Sensitive variables (excluded from git if containing credentials).  
  - `v1-vpc-variables.tf` → VPC variables.  
  - `v2-vpc-module.tf` → VPC module.  
  - `init y validate.png` → Screenshot from `terraform init` and `terraform validate`.

- **README.md**  
  This file. Main documentation for the repository.

---

## 🚀 How to Use

1. Clone this repository:  
   ```bash
   git clone https://github.com/your-username/terraform_and_ansible.git
   cd terraform_and_ansible
Navigate into the desired folder (ECS/ or EKS/).

Initialize Terraform:

bash
Copy
Edit
terraform init
Validate the configuration:

bash
Copy
Edit
terraform validate
Apply the configuration:

bash
Copy
Edit
terraform apply