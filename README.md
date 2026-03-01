# GCP VM Auto-scaling & Security Lab

## Objective
A scalable and secure virtual machine environment on Google Cloud Platform (GCP) using Managed Instance Groups (MIGs), IAM roles, and custom Firewall rules.

## Features
- **Auto-scaling:** CPU-based scaling (Target: 60%) that scales from 1 to 3 instances.
- **Security:** Custom VPC firewall rule allowing only HTTP (Port 80) traffic.
- **IAM:** Least-privilege Service Account with Monitoring & Logging roles.
- **Infrastructure:** E2-micro instances running Debian 12.

## Deployment Steps
1. **Firewall:** Created `allow-http-web` to permit Ingress traffic on TCP:80.
2. **Template:** Created an Instance Template with a startup script to install Apache and `stress`.
3. **MIG:** Configured a Managed Instance Group to handle scaling logic.
4. **Testing:** Used the `stress` tool to trigger an scale-out event.

## How to Run the Stress Test
To reproduce the auto-scaling event, SSH into the instance and run:
```bash
sudo apt install stress -y
stress --cpu 1 --timeout 300