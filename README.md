# Application Deployment Patterns

A hands-on DevOps project exploring different application deployment patterns through practical, incremental implementations.

## About the Project

This repository explores how applications can be deployed, automated, and operated across different environments and deployment architectures.

The goal is to gain practical experience with the complete application delivery lifecycle, from infrastructure provisioning and server configuration to CI/CD automation and deployment validation.

The project is organized into independent phases. Each phase focuses on a particular deployment pattern, introducing the infrastructure, tools, and automation required to implement it.

## Project Approach

The implementation follows these principles:

- **Plan before implementation:** Design and document the architecture before provisioning resources.
- **Infrastructure as Code:** Manage infrastructure through code instead of manual GUI configuration.
- **Incremental implementation:** Build and validate one component at a time.
- **Version control:** Track changes through small, meaningful Git commits.
- **Automation:** Reduce repetitive manual tasks using scripts and CI/CD pipelines.
- **Validation:** Verify each implementation step before proceeding.
- **Reusability:** Separate shared application code from phase-specific configurations.

## Deployment Roadmap

The repository is planned to explore multiple application deployment patterns, including:

| Phase | Deployment Pattern | Status |
|---|---|---|
| Phase 01 | Java application deployment using Jenkins and Apache Tomcat on Azure VMs | Completed |
| Phase 02 | Automated deployment using alternative CI/CD and application delivery approaches | Planned |
| Phase 03 | Containerized application deployment using Docker | Planned |
| Phase 04 | Container orchestration and deployment using Kubernetes | Planned |
| Phase 05 | Cloud-native deployment and managed application platforms | Planned |

*The roadmap is subject to change as the project evolves. Planned phases are not yet implemented.*

## Repository Structure

```text
application-deployment-patterns/
│
├── application/
│   └── Shared application source code
│
├── phase-01-tomcat-deployment/
│   ├── terraform/
│   ├── jenkins/
│   ├── scripts/
│   ├── screenshots/
│   ├── Jenkinsfile
│   └── README.md
│
└── README.md
```

Each phase will have its own directory containing its infrastructure definitions, configuration files, automation scripts, documentation, and implementation evidence.

The shared `application/` directory keeps application source code separate from deployment-specific implementations.

## Technologies

Depending on the deployment pattern, the project may explore:

- **Cloud Platforms:** Microsoft Azure and other cloud environments.
- **Infrastructure as Code:** Terraform.
- **Operating Systems:** Linux.
- **Version Control:** Git and GitHub.
- **CI/CD:** Jenkins and other automation tools.
- **Build Automation:** Maven.
- **Application Servers:** Apache Tomcat.
- **Containerization:** Docker.
- **Container Orchestration:** Kubernetes.
- **Scripting:** Bash.
- **Cloud-Native Services:** Managed cloud infrastructure and application platforms.

These technologies represent the project's learning and implementation scope, not necessarily completed integrations.

## Current Implementation

### Phase 01 – Automated Java Application Deployment

**Status: Completed**

Implemented an automated deployment workflow using:

- Azure Virtual Machines.
- Terraform for infrastructure provisioning.
- Jenkins for CI/CD automation.
- Maven for Java application packaging.
- Apache Tomcat for application hosting.
- SSH and SCP for secure server-to-server deployment.
- Jenkins Configuration as Code and Job DSL for automation.

The pipeline successfully builds the application, transfers the WAR artifact to the Tomcat server, and deploys it automatically.

See [Phase 01 Documentation](phase-01-tomcat-deployment/README.md).

## Project Philosophy

The objective is not simply to make an application run. It is to understand the engineering decisions behind different deployment approaches, compare their architectures, automate their workflows, and validate their behavior.

**Design → Provision → Configure → Build → Deploy → Validate**

Each phase is implemented independently, documented, version-controlled, and validated before moving to the next.

---

*Building the bridge between software and the systems that run it.*