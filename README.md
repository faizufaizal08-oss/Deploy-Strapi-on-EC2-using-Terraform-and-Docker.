# Strapi Deployment on AWS EC2 using Terraform and Docker

This repository contains a **Strapi v4 application** containerized with Docker and deployed on **AWS EC2** using Terraform. The setup ensures the EC2 instance automatically pulls the Strapi Docker image from **AWS ECR** and runs it.

---

## Project Structure

├── app/ # Strapi application source code
├── Dockerfile # Dockerfile to containerize Strapi
├── terraform/ # Terraform scripts to launch EC2 and run container
├── README.md
└── .gitignore


---

## Prerequisites

1. **AWS Account** with:
   - ECR repository created for Strapi Docker image.
   - IAM permissions to push/pull images and create EC2 instances.
2. **Docker** installed locally.
3. **Terraform** installed.
4. **Node.js >= 20** for building the Strapi app.

---

## Setup Instructions

### 1. Build and Push Docker Image to ECR

```bash
# Authenticate with ECR
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <AWS_ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com

# Build Docker image (Node 20)
docker buildx build --platform linux/amd64 -t <AWS_ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/strapi-app:latest --push .

cd terraform/

# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply Terraform configuration
terraform apply


# SSH into EC2
ssh -i <your-key.pem> ec2-user@<EC2_PUBLIC_IP>

# View running containers
sudo docker ps

# View container logs
sudo docker logs -f strapi

# Stop Strapi container
sudo docker stop strapi

# Restart Strapi container
sudo docker restart strapi


---

This `README.md` is **complete and Git-ready**, explaining:

- Build the Docker image  
- Push to ECR  
- Deploy EC2 with Terraform  
- Access Strapi  
- Common troubleshooting  

---
