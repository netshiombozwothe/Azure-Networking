# Azure Network Deployment and Connectivity Testing Using Terraform

## 1. Project Overview

This project focuses on deploying Azure network infrastructure using Terraform and configuring network security rules through the Azure Portal.

My objective was to gain practical experience with Infrastructure as Code, Azure Network Security Groups, network segmentation and private network communication between Windows Virtual Machines.

## 2. Project Objectives

- Deploy Azure infrastructure using Terraform.
- Create a Virtual Network with two separate subnets.
- Deploy two Windows Server Virtual Machines.
- Configure Network Security Groups through the Azure Portal.
- Enable ICMP communication from Webserver 2 to Webserver 1.
- Establish an RDP connection from Webserver 1 to Webserver 2 using private IP addressing.
- Understand how Azure NSGs and Windows Firewall work together to control network traffic.

## 3. Technologies Used

- Microsoft Azure
- Terraform
- AzureRM Provider
- Windows Server 2022
- Network Security Groups
- Remote Desktop Protocol (RDP)
- ICMP

## 4. Infrastructure Architecture

My infrastructure consists of a Virtual Network containing two subnets.
Each subnet hosts a Windows Server Virtual Machine through a dedicated Network Interface.
Each workload has an associated Network Security Group, configured to control network traffic.

## 5. Implementation

### 5.1 Infrastructure Deployment Using Terraform

i used Terraform to provision the Resource Group, Virtual Network, subnets, Network Security Groups, Network Interfaces and Windows Virtual Machines.

### 5.2 Network Security Configuration Using Azure Portal

After infrastructure deployment, i configured inbound & outbound security rules manually through the Azure Portal.

### 5.3 ICMP Connectivity Testing

Tested ICMP communication from Webserver 2 to Webserver 1 using the ping command and verify that Echo Requests and Replies are successfully exchanged.

### 5.4 Remote Desktop Connectivity Testing

Initiated an RDP connection from Webserver 1 to Webserver 2 using its private IP address.
Verify that the connection can be established successfully.

## 6. Testing and Results

## 7. Challenges Encountered

Document configuration issues, troubleshooting steps and their resolutions.

## 8. Lessons Learned

Azure networking, NSG rules, Windows Firewall, ICMP and RDP.

## 9. Future Improvements

Explore automating NSG configuration using Terraform and implementing additional network security controls.
