# -Terraform-Based-Azure-Load-Balancer-Deployment-Using-Reusable-Modules

## Project Overview

This project demonstrates how to provision Azure infrastructure using **Terraform with a modular approach**.

The infrastructure is created using reusable Terraform modules to maintain a clean, organized, and scalable structure. It includes an Azure Resource Group, Virtual Network, Subnet, Public IP, Network Interfaces, Virtual Machines, and Azure Load Balancer.

## Architecture

The project deploys the following Azure resources:

- Azure Resource Group
- Azure Virtual Network (VNet)
- Subnet
- Public IP Address
- Network Interface Cards (NICs)
- Azure Virtual Machines (VMs)
- Azure Load Balancer
- Load Balancer Backend Address Pool
- Load Balancer Rules

## Technologies Used

- Microsoft Azure
- Terraform
- HCL (HashiCorp Configuration Language)
- Ubuntu Linux
- Azure Virtual Machines
- Azure Load Balancer

## Project Structure

```text
Terraform-Azure-LoadBalancer/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
│
└── modules/
    ├── Rg/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── network/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── PIP/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── NIC/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── VM/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── ALB/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Implementation Steps

1. Configure the Azure provider.
2. Create an Azure Resource Group.
3. Create a Virtual Network and Subnet.
4. Provision Public IP addresses.
5. Create Network Interface Cards.
6. Deploy multiple Ubuntu Virtual Machines.
7. Create an Azure Load Balancer.
8. Configure the backend address pool.
9. Associate VM network interfaces with the backend pool.
10. Configure Load Balancing Rules.

## Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Format Terraform files:

```bash
terraform fmt -recursive
```

Preview infrastructure changes:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

## Key Learning Outcomes

- Understanding Terraform modules.
- Creating reusable infrastructure components.
- Deploying Azure Virtual Machines using Terraform.
- Configuring Azure Virtual Networks and Subnets.
- Understanding NIC and Public IP associations.
- Implementing Azure Load Balancer.
- Managing infrastructure using Infrastructure as Code (IaC).

## Conclusion

Successfully implemented an Azure Load Balancer infrastructure using Terraform modules. This project helped me understand modular infrastructure design, resource dependencies, and automated Azure resource provisioning using Infrastructure as Code.

---

**Author:** Neelam Akhila

**Cloud Platform:** Microsoft Azure

**Infrastructure as Code:** Terraform
