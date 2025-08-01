# 🏗️ prod-vpc — Modular Production-Ready VPC on AWS using Terraform

This project provisions a secure, scalable, and production-grade **Virtual Private Cloud (VPC)** on AWS using **Terraform**. Designed with modularity and best practices in mind, it serves as a foundational infrastructure layer for launching applications, EC2 instances, EKS clusters, or database services like RDS.

---

## 🚀 Features

- ✅ **Custom VPC** with user-defined CIDR block
- ✅ **Public & Private Subnets** across multiple Availability Zones
- ✅ **Internet Gateway (IGW)** for public subnet access
- ✅ **NAT Gateway** for secure outbound access from private subnets
- ✅ **Route Tables** with dynamic associations
- ✅ **Modular Security Groups** supporting HTTP and SSH
- ✅ **Fully Modular Codebase** for easy reuse and scalability

---

## 🗂️ Project Structure

```
prod-vpc/
├── main.tf             # Root module calling submodules
├── variables.tf        # Input variables
├── outputs.tf          # Exported values (VPC ID, Subnets, etc.)
├── modules/
│   ├── vpc/            # VPC, Subnets, IGW, NAT, Routes
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── sg/             # Security Groups
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
```

---

## 📦 Prerequisites

- AWS account with IAM user/role access
- AWS CLI configured (or provide `access_key` & `secret_key`)
- Terraform v1.0+

---

## ⚙️ Usage

### 1. Clone the Repo

```bash
git clone https://github.com/yourusername/prod-vpc.git
cd prod-vpc
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Plan Infrastructure

```bash
terraform plan
```

### 4. Deploy Infrastructure

```bash
terraform apply
```

---

## 📤 Outputs

After deployment, Terraform will display:

- `vpc_id`
- `public_subnet_ids`
- `private_subnet_ids`
- `nat_gateway_id`

These can be used as inputs for EC2, EKS, or RDS modules.

---

## 🔒 Security Practices

- SSH access is limited to your IP (default: `/32`)
- HTTP access is allowed from anywhere (configurable)
- `.gitignore` excludes sensitive Terraform files like state and tfvars

---

## 🧩 Designed for Extensibility

You can plug this VPC into:

- EC2 deployments with Bastion architecture
- Managed Kubernetes clusters (EKS)
- Auto-scaling web services behind ALBs
- Multi-tier RDS databases in private subnets

---

## 👨‍💻 Author

**Imran Gillani**  
DevOps Engineer | Cloud Infrastructure | Terraform & AWS Automation  
[GitHub](https://github.com/igillani) · [LinkedIn](https://www.linkedin.com/in/imran-gillani-0b7947195/)

---

## 📜 License

This project is licensed under the MIT License.