# Terraform-Based Azure Network Infrastructure

## 1. Project Overview

I built an Azure network infrastructure using Terraform (Infrastructure as Code).

The project provisions an Azure Resource Group, Virtual Network, multiple subnets, Network Security Groups (NSGs), Network Interfaces and Windows Virtual Machines.

The objective is to demonstrate how Azure infrastructure can be provisioned, organised and managed programmatically rather than manually through the Azure Portal.

## 2. Project Objectives

- Automate Azure infrastructure provisioning using Terraform.
- Implement network segmentation using Virtual Networks and subnets.
- Configure static private IP addressing.
- Implement network security using NSGs.
- Deploy and connect Windows Virtual Machines to the network.
- Understand Terraform resource dependencies and references.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| AzureRM Provider | Terraform-to-Azure integration |
| Windows Server 2022 | Virtual machine operating system |
| PowerShell | Deployment and management |

## 4. Architecture

The infrastructure consists of:

- One Azure Resource Group.
- One Virtual Network.
- Two subnets.
- Two Network Security Groups.
- Two Network Interfaces.
- Two Windows Virtual Machines.

Each virtual machine is connected to a separate subnet through its own Network Interface.

## 5. Implementation

Terraform is used to define the infrastructure declaratively.

Resources reference one another through Terraform expressions, allowing dependencies to be established automatically.

For example, the Virtual Network references the Resource Group, while each subnet references the Virtual Network.

## 6. Future Improvements

- Configure inbound and outbound NSG rules.
- Deploy IIS on both Windows servers.
- Implement an Azure Load Balancer.
- Introduce reusable Terraform modules.
- Configure remote Terraform state.
- Implement automated deployment using GitHub Actions.
