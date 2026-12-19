# Phase 01 – Automated Java Application Deployment on Azure

A hands-on DevOps project demonstrating automated deployment of a Java web application to an Azure Virtual Machine using Jenkins, Maven, SSH, and Apache Tomcat.

The phase focuses on infrastructure provisioning, server configuration, CI/CD automation, secure deployment, and incremental validation.

## Project Overview

This phase provisions two independent Azure Virtual Machines:

- **Jenkins VM:** Hosts Jenkins and runs the CI/CD pipeline.
- **Tomcat VM:** Hosts Apache Tomcat and runs the deployed Java web application.

The application is packaged as a WAR file using Maven, transferred from Jenkins to Tomcat over private-network SSH, and deployed through a restricted remote deployment script.

## Architecture

### Infrastructure Architecture

```mermaid
flowchart TB
    DEV["Developer"]
    TF["Terraform"]
    AZ["Azure"]
    
    subgraph VNET["Azure Virtual Network – 10.0.1.0/24"]
        subgraph SUBNET["Application Subnet – 10.0.1.0/24"]
            JENKINS["Jenkins VM<br/>10.0.1.5"]
            TOMCAT["Tomcat VM<br/>10.0.1.4"]
        end
    end

    DEV --> TF
    TF --> AZ
    AZ --> JENKINS
    AZ --> TOMCAT
    JENKINS -->|"Private SSH / SCP"| TOMCAT
```

### CI/CD Pipeline

```mermaid
flowchart TD
    A["GitHub Repository"] --> B["Jenkins Pipeline"]
    B --> C["Checkout Source Code"]
    C --> D["Maven Build"]
    D --> E["Generate WAR Artifact"]
    E --> F["Transfer WAR using SCP"]
    F --> G["Execute Remote Deployment Script"]
    G --> H["Install WAR in Tomcat"]
    H --> I["Restart Tomcat"]
    I --> J["Validate Deployment"]
```

## Technology Stack

| Category | Technology |
|---|---|
| Cloud Provider | Microsoft Azure |
| Infrastructure as Code | Terraform |
| Operating System | Ubuntu Server 22.04 |
| CI/CD | Jenkins |
| Build Tool | Apache Maven |
| Application | Java JSP Web Application |
| Application Server | Apache Tomcat 9 |
| Remote Communication | SSH / SCP |
| Version Control | Git / GitHub |
| Pipeline Definition | Jenkinsfile |
| Jenkins Configuration | Configuration as Code (JCasC) |
| Job Automation | Jenkins Job DSL |

## Infrastructure

The infrastructure is provisioned using Terraform.

| Resource | Name |
|---|---|
| Resource Group | `rg-appdeploy-tomcat` |
| Virtual Network | `vnet-appdeploy-tomcat` |
| Subnet | `snet-appdeploy-tomcat` |
| Network Security Group | `nsg-appdeploy-tomcat` |
| Jenkins VM | `vm-jenkins` |
| Tomcat VM | `vm-tomcat` |

Both virtual machines are deployed in the same virtual network and subnet.

### Network Security

The NSG controls inbound traffic using dedicated rules:

| Port | Purpose | Access |
|---|---|---|
| 22 | SSH administration | Restricted to administrator public IP |
| 8080 | Jenkins Web Interface | Restricted to administrator public IP |
| 8081 | Tomcat Application | Restricted to administrator public IP |
| 22 | Jenkins-to-Tomcat SSH | Jenkins private IP to Tomcat private IP |

The deployment process uses the private IP of the Tomcat VM instead of its public IP.

## Application

The application is a simple Java JSP web application packaged as:

`starry-hello.war`

The interface displays:

**Hello from Aliaa!**

*Building things, one star at a time.*

The application is intentionally lightweight so the phase can focus on deployment automation rather than application complexity.

## Project Structure

```text
phase-01-tomcat-deployment/
│
├── terraform/
│   ├── main.tf
│   ├── network.tf
│   ├── security.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── ...
│
├── jenkins/
│   ├── jenkins.yaml
│   └── plugins.txt
│
├── scripts/
│   └── configure-tomcat.sh
│
├── screenshots/
│   ├── 01-application-running.png
│   └── 02-jenkins-pipeline-success.png
│
├── Jenkinsfile
└── README.md
```

The application source code is maintained separately in the repository's root-level `application/` directory so it can be reused by future phases.

## CI/CD Implementation

The Jenkins pipeline is defined in:

`Jenkinsfile`

It consists of three main stages.

### 1. Checkout

Jenkins retrieves the application source code from GitHub.

### 2. Build

Maven builds the application and generates the WAR artifact.

```bash
mvn -B -f application/pom.xml clean package
```

The pipeline validates that the generated artifact exists:

```bash
test -s application/target/starry-hello.war
```

### 3. Deploy

Jenkins transfers the WAR artifact to the Tomcat VM using SCP.

The remote deployment script is then executed through SSH.

The deployment script:

1. Validates that the WAR file exists.
2. Removes the previous exploded application directory.
3. Installs the new WAR with the appropriate ownership and permissions.
4. Restarts the Tomcat service.
5. Verifies that Tomcat is active.

The deployment script is located at:

`/usr/local/bin/deploy-starry-hello`

## Security Considerations

The deployment process follows several security practices:

- Jenkins and Tomcat run on separate virtual machines.
- Server-to-server communication uses private IP addresses.
- SSH access is controlled through NSG rules.
- A dedicated `tomcat-deploy` Linux user is used for deployment.
- SSH key-based authentication is configured between Jenkins and Tomcat.
- Passwordless sudo is restricted to the deployment script only.
- The deployment process does not require direct root SSH access.
- Terraform state files and sensitive variable files are excluded from Git.

## Prerequisites

Install the following tools on your local machine:

- Git
- Azure CLI
- Terraform
- SSH client

You also need an Azure subscription with permission to provision the required resources.

## Deployment and Management Commands

All infrastructure commands should be executed from the Terraform directory.

### 1. Authenticate with Azure

```bash
az login
```

Check the active subscription:

```bash
az account show --output table
```

### 2. Initialize Terraform

```bash
cd phase-01-tomcat-deployment/terraform

terraform init
```

### 3. Validate the Configuration

```bash
terraform fmt -recursive
terraform validate
```

### 4. Review the Infrastructure Plan

```bash
terraform plan
```

### 5. Provision the Infrastructure

```bash
terraform apply
```

Review the plan and confirm the changes before applying.

### 6. Connect to the Virtual Machines

Connect to Jenkins:

```bash
ssh azureuser@<JENKINS_PUBLIC_IP>
```

Connect to Tomcat:

```bash
ssh azureuser@<TOMCAT_PUBLIC_IP>
```

### 7. Verify the Services

On the Jenkins VM:

```bash
sudo systemctl is-active jenkins
```

On the Tomcat VM:

```bash
sudo systemctl is-active tomcat9
```

### 8. Verify Jenkins-to-Tomcat Connectivity

From the Jenkins VM:

```bash
sudo -u jenkins ssh \
  -i /var/lib/jenkins/.ssh/id_ed25519 \
  -o StrictHostKeyChecking=yes \
  tomcat-deploy@10.0.1.4 \
  'hostname'
```

Expected output:

```text
vm-tomcat
```

### 9. Verify the Deployed Application

From your local machine:

```bash
curl -I http://<TOMCAT_PUBLIC_IP>:8081/starry-hello/
```

Expected HTTP response:

```text
HTTP/1.1 200
```

Open the application in your browser:

```text
http://<TOMCAT_PUBLIC_IP>:8081/starry-hello/
```

### 10. Inspect the Jenkins Pipeline

Check the Jenkins service:

```bash
sudo systemctl status jenkins
```

Check the latest build through Jenkins:

```text
http://<JENKINS_PUBLIC_IP>:8080/job/phase-01-tomcat-deployment/
```

### 11. Destroy the Infrastructure

When the phase is no longer needed, remove the provisioned resources:

```bash
cd phase-01-tomcat-deployment/terraform

terraform destroy
```

Review the destruction plan before confirming.

**Important:** Terraform state must be preserved until infrastructure destruction is complete.

## Deployment Evidence

### Application Running

The deployed Java application running on the Azure Tomcat VM.

![Starry Hello Application](screenshots/01-application-running.png)

### Jenkins Pipeline – Successful Deployment

The Jenkins pipeline successfully completed the checkout, build, and deployment stages.

![Jenkins Pipeline Success](screenshots/02-jenkins-pipeline-success.png)

## Implementation Results

- Provisioned two independent Azure Virtual Machines using Terraform.
- Configured Jenkins and Apache Tomcat on separate servers.
- Automated Jenkins configuration using Configuration as Code and Job DSL.
- Built the Java application using Maven.
- Configured private SSH communication between the two servers.
- Implemented restricted remote deployment permissions.
- Automated WAR transfer and Tomcat deployment.
- Successfully executed the complete Jenkins CI/CD pipeline.
- Verified the deployed application through HTTP.

## Key Takeaways

This phase demonstrates how infrastructure provisioning, configuration management, build automation, and application deployment can be connected into a repeatable CI/CD workflow.

The implementation follows an incremental and version-controlled approach, with infrastructure and application deployment responsibilities separated into independent components.

---

**Phase Status:** Successfully implemented and deployed on Microsoft Azure.
