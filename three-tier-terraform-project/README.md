# ☁️ 3-Tier Infrastructure Deployment Using Terraform Modules

<p align="center">

**🚀 Automated AWS Infrastructure | Infrastructure as Code | Cloud Architecture**

A scalable and secure 3-Tier Web Application Infrastructure deployed on Amazon Web Services (AWS) using reusable Terraform Modules.

</p>

<p align="center">

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-Application-777BB4?style=for-the-badge&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

</p>

---

## 📌 About The Project

This project demonstrates the design and deployment of a **3-Tier Cloud Infrastructure on AWS** using Terraform.

The infrastructure follows a modular architecture that separates the application into three independent layers:

- 🌐 **Web Tier:** Handles incoming HTTP requests using Nginx.
- ⚙️ **Application Tier:** Processes user requests using PHP and PHP-FPM.
- 🗄️ **Database Tier:** Stores application data using Amazon RDS MySQL.

The primary goal is to implement a secure, modular, and maintainable cloud infrastructure using Infrastructure as Code (IaC).

## 🏗️ Architecture Overview

The application follows a three-layer architecture:

```text
                    🌍 Internet
                         |
                  Internet Gateway
                         |
                  Public Subnet
                         |
                  🌐 Web Tier
                  EC2 + Nginx
                         |
                   HTTP Request
                         |
                  Private Subnet
                         |
                ⚙️ Application Tier
                EC2 + PHP + PHP-FPM
                         |
                   MySQL Connection
                         |
                  Private Subnet
                         |
                 🗄️ Database Tier
                  Amazon RDS
                     MySQL
```

### 🔹 Infrastructure Components

| Component | Description |
|---|---|
| Amazon VPC | Isolated cloud network |
| Public Subnets | Host the Web Server |
| Private Subnets | Host App Server and RDS |
| Internet Gateway | Internet connectivity |
| NAT Gateway | Outbound internet access for private resources |
| Route Tables | Control network traffic |
| Security Groups | Control communication between tiers |
| Amazon EC2 | Hosts Web and Application Servers |
| Amazon RDS | Managed MySQL database |

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS | Cloud Infrastructure |
| Amazon EC2 | Compute Instances |
| Amazon VPC | Network Isolation |
| Amazon RDS | Managed Database |
| Nginx | Web Server |
| PHP | Backend Application |
| PHP-FPM | PHP Processing |
| MySQL | Relational Database |
| Linux | Server Operating System |
| Git & GitHub | Version Control |
| VS Code | Development Environment |

## 📂 Project Structure

```text
three-tier-terraform-project/
│
├── 📁 modules/
│   ├── 📁 vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── 📁 ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── 📁 rds/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── 📁 security/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── 📁 scripts/
│   ├── web-setup.sh
│   └── app-setup.sh
│
├── 📁 web/
│   └── index.html
│
├── 📁 app/
│   ├── db.php
│   └── submit.php
│
├── 📁 screenshots/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── .gitignore
├── terraform.tfvars
└── README.md
```

## 🔄 Application Workflow

1. 👤 User accesses the registration form through the public Web Server.
2. 🌐 Nginx receives the HTTP request.
3. ⚙️ The request is forwarded to the private Application Server.
4. 🔍 PHP validates the submitted name and email.
5. 🔗 PHP establishes a connection with Amazon RDS MySQL.
6. 💾 Registration details are inserted into the database.
7. ✅ A registration success message is displayed to the user.

## 🔐 Security Implementation

- 🔒 Web, Application, and Database tiers are separated.
- 🛡️ Application Server is deployed in a private subnet.
- 🗄️ RDS database is configured as non-public.
- 🔑 Security Groups restrict access between infrastructure layers.
- 🌐 NAT Gateway provides outbound internet connectivity to private resources.
- 🔐 Sensitive Terraform variables and credentials are excluded from Git using `.gitignore`.

## 🚀 Deployment Workflow

The infrastructure is managed through Terraform.

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Format Terraform files
terraform fmt -recursive

# Review infrastructure changes
terraform plan

# Deploy AWS infrastructure
terraform apply
```

> **Note:** Configure AWS credentials and required variables before deployment. Keep `terraform.tfvars` and sensitive credentials private.

## 🧪 Testing & Verification

The following tests were successfully performed:

- ✅ Web Server accessible through public IP.
- ✅ Application Server processes registration requests.
- ✅ PHP successfully connects to RDS MySQL.
- ✅ Registration form accepts user input.
- ✅ Registration data is stored in MySQL.
- ✅ Database records verified using SQL SELECT query.

## 📸 Project Screenshots

The `screenshots/` directory contains visual evidence of the deployed infrastructure and application.

| No. | Screenshot |
|---|---|
| 01 | VPC Dashboard |
| 02 | Public and Private Subnets |
| 03 | Internet Gateway and NAT Gateway |
| 04 | Route Tables |
| 05 | Security Groups |
| 06 | EC2 Instances |
| 07 | RDS MySQL Database |
| 08 | Registration Form |
| 09 | Registration Success |
| 10 | Database Records |

## 🎯 Key Learning Outcomes

Through this project, I gained practical experience in:

- ☁️ Designing AWS 3-Tier Architecture.
- 🏗️ Building reusable Terraform Modules.
- 🔧 Automating cloud infrastructure using IaC.
- 🌐 Configuring VPC networking and routing.
- 🛡️ Implementing network-level security.
- 🖥️ Deploying Nginx and PHP applications.
- 🗄️ Integrating PHP with Amazon RDS MySQL.
- 📦 Managing project code using Git and GitHub.

## 👩‍💻 Author

**Tanmay Hatgoankar**

**Cloud & DevOps Infrastructure Project**

Built with ❤️ using AWS, Terraform, PHP, and MySQL.

---

<p align="center">

⭐ **If you find this project useful, consider giving it a star!**

</p>