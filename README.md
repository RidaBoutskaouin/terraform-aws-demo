# Terraform AWS Infrastructure Demo

Automated AWS infrastructure deployment using Infrastructure as Code (IaC) principles.

## 🏗️ What This Creates

- **EC2 Instance**: t3.micro Ubuntu server (free tier)
- **Security Group**: Firewall allowing SSH (22) and HTTP (80)
- **Nginx Web Server**: Automatically installed and running
- **Region**: Paris (eu-west-3)

## 📋 Prerequisites

- AWS Account (free tier)
- Terraform installed
- AWS credentials (Access Key + Secret Key)

## 🚀 Usage

### 1. Initialize Terraform
```bash
terraform init
```
Downloads AWS provider and sets up environment.

### 2. Preview Changes
```bash
terraform plan
```
Shows what will be created WITHOUT actually creating it.

### 3. Create Infrastructure
```bash
terraform apply
```
Type `yes` to confirm. Creates all resources in AWS.

### 4. Get Outputs
```bash
terraform output
```
Shows server IP address and URL.

### 5. Destroy Everything
```bash
terraform destroy
```
Type `yes` to confirm. Deletes all resources (important to avoid charges!).

## 📊 What You'll See

After `terraform apply`:
- Instance ID
- Public IP address
- URL to access web server

Visit the URL in browser → See "Server created by Terraform!"

## 🔒 Security Notes

- **NEVER** commit `terraform.tfvars` to GitHub
- **NEVER** commit `.tfstate` files
- `.gitignore` protects these files

## 🧪 Testing
```bash
# Check server is running
curl http://<your-public-ip>

# SSH into server (if you added key)
ssh ubuntu@<your-public-ip>
```

## 💰 Cost

**FREE** - All resources use AWS free tier:
- t3.micro: 750 hours/month free
- Security groups: Free

## 👨‍💻 Author

**Rida** - DevOps & Cloud Engineering Student

## 📚 What This Demonstrates

✓ Infrastructure as Code (IaC)  
✓ AWS cloud platform knowledge  
✓ Terraform automation  
✓ Security best practices  
✓ Resource lifecycle management