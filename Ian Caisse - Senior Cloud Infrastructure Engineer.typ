#set document(title: "Ian Caisse - Resume", author: "Ian Caisse")
#set page(margin: (x: 0.5in, y: 0.5in))
#set text(font: "New Computer Modern", size: 10pt)
#show link: set text(fill: rgb("#0055CC"))
#show link: underline
// --- FORMATTING FUNCTIONS ---

#let section-header(title) = block(width: 100%, below: 1em)[
  #set text(size: 14pt, weight: "bold")
  #title
  #v(-0.6em)
  #line(length: 100%, stroke: 0.5pt)
]

#let job-entry(company, title, dates, body) = block(width: 100%, below: 1.2em, breakable: false)[
  #strong(company) #h(1fr) #strong(dates) \
  #emph(title) \
  #set text(size: 9.5pt)
  #body
]

#let project-entry(title, dates, body) = block(width: 100%, below: 1.2em)[
  #strong(title) #h(1fr) #strong(dates) \
  #set text(size: 9.5pt)
  #body
]

// --- RESUME HEADER ---

#align(center)[
  #text(size: 24pt, weight: "bold")[IAN CAISSE] \
  #v(0.2em)
  #text(size: 12pt)[*Senior Cloud Infrastructure Engineer*] \
  #v(0.2em)
  #link("mailto:Ian.P.Caisse@gmail.com")[Ian.P.Caisse\@gmail.com] | #link("https://www.linkedin.com/in/icaisse/")[linkedin.com/in/icaisse] | Mobile: Available on Request
]
#v(1em)

// --- Summary ---

#section-header("Summary")
Senior Cloud Infrastructure Engineer with over 10 years of progressive IT experience, specializing in Azure Cloud Architecture, Edge Compute, and advanced Automation. Proven track record of engineering enterprise Landing Zones, automating legacy infrastructure migrations to modern HCI (VxRail), and deploying high-availability Kubernetes (K3s) edge clusters. Expert in establishing Zero Trust identity architectures and eliminating operational toil by implementing end-to-end CI/CD pipelines that reduce deployment times from hours to minutes, utilizing Terraform, Ansible, and Packer.

// --- CORE COMPETENCIES ---

#section-header("Core Competencies")
- *Cloud & Identity:* Azure, AWS, Entra ID, Active Directory, Zero Trust Architecture
- *Virtualization & Edge Compute:* Kubernetes (K3s), VMware (vSphere, vSAN, vRops), VxRail, Azure Local, HyperV, Storage Spaces Direct (S2D)
- *Infrastructure as Code & Automation:* Terraform, Packer, Ansible, Bicep, GitLab CI, Jenkins, Artifactory, Docker, PowerShell, Bash, Git, Azure DevOps
- *Networking & Security:* WireGuard, Tailscale, VPCs/VPNs, RBAC, Dual-Stack IPv4/IPv6
- *Clearance & OS:* Previously held U.S. Federal Public Trust; Red Hat, Ubuntu, Arch Linux, Windows Server (2016/2022/2025)
#v(1em)

// --- PROFESSIONAL EXPERIENCE ---
#section-header("Professional Experience")

#job-entry(
  "FINRA",
  "Lead Platform Engineer, Windows (Contract)",
  "May 2026 - Present",
)[
  - Refactored and maintained multicloud (AWS and Azure) Windows image and AMI pipelines utilizing Packer, Jenkins, Docker, PowerShell, and Artifactory. Decomposed a brittle monolithic build stage into a modular loader architecture, improving pipeline resilience and artifact provenance.
  - Automated immutable replacement of enterprise Power BI On-Premises Data Gateways via Jenkins, eliminating pipeline brittleness and cross-restore collision risks. Reduced gateway rotation from 16 hours of active manual work to a 4.5-hour unattended run gated only by post-validation cleanup.
  - Spearheaded the migration of legacy Jenkins and Groovy image and gateway pipelines to modular, multi-trigger GitLab CI workflows on minimal containerized PowerShell runners.
  - Supported and maintained hardened VMware vCenter infrastructure under strict regulatory compliance, automating baseline security audits and drift remediation.
  - Built reusable PowerShell, Groovy, and Shell modules to standardize self-service platform workflows across engineering teams.
]

#job-entry(
  "Public Company Accounting and Oversight Board",
  "Senior Cloud Infrastructure Engineer",
  "September 2022 - April 2026",
)[
  - Engineered fully automated infrastructure deployment and lifecycle patching pipelines utilizing Ansible, Bicep, and Red Hat Satellite. Replaced manual provisioning workflows, reducing end-to-end infrastructure delivery time from 40+ hours to under 30 minutes while enforcing 98% baseline compliance.
  - Architected enterprise Azure Landing Zones (ALZ) and established Zero Trust boundaries using custom Role-Based Access Control (RBAC), Azure Privileged Identity Management (PIM), and Conditional Access. Converted standing permissions to Just-In-Time (JIT) access and automated quarterly role eligibility reviews, eliminating 40+ hours of manual compliance auditing quarterly.
  - Leveraged VMware Aria Operations (vROps) to architect proactive health and compliance dashboards across a hyper-converged VxRail environment. Automated the tracking of critical uptime KPIs, reducing time-to-resolution for hardware degradation by 60% and preventing unplanned service disruptions.
  - Architected and led the migration and lifecycle management of legacy platforms to a hyper-converged VxRail environment, standardizing automated firmware upgrades that decreased quarterly maintenance windows by 40+ hours.
  - Developed custom PowerShell, Bash, and azcli tooling to automate Gold Image hardening and eliminate configuration drift across distributed hybrid cloud environments.
]

#job-entry(
  "TekSynap, USNRC",
  "System Security Engineer, Splunk",
  "May 2022 - September 2022",
)[
  - Administered enterprise logging and observability infrastructure (Splunk, Cribl, Varonis) to meet strict federal TIC 3.0 cybersecurity and data-flow requirements across classified and unclassified networks.
  - Assisted with endpoint security management, vulnerability remediation, and automated incident response workflows.
]

#job-entry(
  "TekSynap, USNRC",
  "VMware/VDI Administrator",
  "March 2020 - May 2022",
)[
  - Monitored infrastructure alerts using Splunk and drove process optimization for VM provisioning and cluster monitoring.
  - Deployed and supported secure edge-to-cloud access via Azure Virtual Desktop and Citrix environments.
]

#job-entry(
  "Apex Systems, USNRC",
  "System Analyst",
  "October 2019 - March 2020",
)[
  - Provided Tier 2/3 technical escalation support for roughly 4,500 enterprise users, managing identity and access via Active Directory and secure VPN tunneling.
  - Managed ticket queue and supported management via weekly automated KPI reporting.
]

#job-entry(
  "Consulting",
  "Independent IT Consultant",
  "September 2014 - April 2020",
)[
  - Built, deployed, and maintained workstations, servers, and network appliances. Configured monitoring and alerting with RMM software to automate vulnerability patching and health tracking.
]

#job-entry(
  "Amazon Web Services",
  "Datacenter Technician",
  "May 2019 - October 2019",
)[
  - Executed complex, large-scale hardware lifecycles and bare-metal provisioning for Intel and AMD servers across multi-site AWS datacenter environments.
  - Streamlined hardware troubleshooting and ticketing workflows, consistently operating 15% below targeted Mean Time to Resolution (MTTR) by acting on critical system alerts.
]

// --- EDUCATION & CERTIFICATIONS ---
#section-header("Education & Certifications")

#project-entry(
  "Self-Study - Edge Compute, IaC, Storage",
  "2013 - Present",
)[
  - Architect and maintain a production-grade homelab serving as an enterprise test bed for IaC pipelines and edge compute.
]

#project-entry(
  "Montgomery College - Computer Science",
  "2015 - 2017",
)[
  - Course work focused on C++ programming and IT Support.
]

// --- TECHNICAL PROJECTS ---
#section-header("Technical Projects")

#project-entry(
  "Hyperconverged Edge & Kubernetes (K3s) Automation",
  "2013 - Present",
)[
  - Engineered a high-availability, two-node hyperconverged Windows Server 2025 Datacenter cluster utilizing Storage Spaces Direct (S2D) to simulate highly resilient edge storage environments.
  - Deployed a production-grade, hybrid physical/virtual Kubernetes (K3s) edge cluster utilizing embedded ETCD for state management and high availability.
  - Architected declarative Infrastructure-as-Code (IaC) pipelines utilizing Terraform and Packer to build hardened VM images and provision resources, reducing node deployment time to under 10 minutes.
  - Designed secure mesh networking and remote access topologies utilizing WireGuard and Tailscale, with active development on Gluetun containerization and dual-stack IPv4/IPv6 capabilities for K3s.
  - Hosted local AI inference endpoints (Ollama) and deployed Model Context Protocol (MCP) servers to increase observability, telemetry, and integration across local infrastructure.
  - Established end-to-end CI/CD pipelines via GitHub Actions and Ansible for automated machine deployment, configuration management, and core service ingress (Rancher, Nginx, Cloudflare).
]