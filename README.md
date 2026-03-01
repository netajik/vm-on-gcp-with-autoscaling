## vm-on-gcp-with-autoscaling
Set up a virtual machine in a Cloud Platform, implement auto-scaling policies based on workload, and configure security measures like firewall rules and IAM.


## VM setup on Google Cloud Platform

### Objective

This project demonstrates how to:

- Create a Virtual Machine (VM) on Google Cloud Platform
- Configure auto-scaling based on CPU usage
- Set up a Load Balancer
- Apply security using IAM and Firewall rules


### 1. Virtual Machine Setup

- Created an instance template
- Installed Apache using a startup script
- Created a Managed Instance Group


### 2. Auto-Scaling

Auto-scaling settings:

- Minimum instances: 1
- Maximum instances: 3
- Target CPU utilization: 60%

If CPU usage increases above 60%, a new VM is created automatically.  
If CPU usage decreases, extra VMs are removed.


### 3. Load Balancer

- Created an External Application Load Balancer
- Connected it to the Managed Instance Group
- Configured health checks
- Public IP used to access the application


### 4. Security Configuration

#### IAM

- Owner → Full access
- Viewer → Read-only access

Viewer users cannot create or delete resources.

#### Firewall Rules

- Allowed HTTP (Port 80)
- Allowed SSH (Port 22)
- Allowed Load Balancer health checks

Firewall controls network access to the VMs.