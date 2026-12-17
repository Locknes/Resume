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
  #text(size: 12pt)[*Senior Systems Engineer*] \
  #v(0.2em)
  #link("mailto:Ian.P.Caisse@gmail.com")[Ian.P.Caisse\@gmail.com] |
  #link("https://www.linkedin.com/in/icaisse/")[linkedin.com/in/icaisse] | Mobile: Available on Request
]
#v(1em)

// --- Summary ---

#section-header("Summary")
Senior Systems Engineer with over 10 years of progressive IT experience, specializing in Windows Server administration, VMware virtualization, and cloud infrastructure. Engineered enterprise Azure Landing Zones, automated legacy infrastructure migrations to modern HCI environments, and implemented end-to-end CI/CD pipelines using Git. Eliminated operational toil through robust PowerShell automation and AI-driven workflows, significantly enhancing team productivity and system observability.

// --- CORE COMPETENCIES ---

#section-header("Core Competencies")
- *Windows & Virtualization:* Windows Server (2016/2022/2025), VMware (vSphere, vSAN, vROps), VxRail, Hyper-V, Storage Spaces Direct (S2D)
- *Cloud Infrastructure:* Azure (Virtual Desktop, Entra ID/Azure AD, ALZ), AWS (Multi-site Datacenter Operations)
- *Automation & CI/CD:* PowerShell, GitLab CI, Jenkins, Packer, Artifactory, Docker, Git, Terraform, Ansible, Bicep, Bash, Azure DevOps, GitHub Actions
- *AI & Observability:* AI Inference (Ollama), Copilot, Gemini, Splunk, vROps, Predictive Maintenance & Telemetry
- *Service Management:* ITIL Framework
- *Networking & Security:* Zero Trust Architecture, RBAC, WireGuard, VPCs/VPNs
- *Clearance & OS:* Previously held U.S. Federal Public Trust; Red Hat, Ubuntu, Arch Linux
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
  "Senior Systems Engineer",
  "September 2022 - April 2026",
)[
  - Engineered fully automated CI/CD infrastructure deployment pipelines utilizing Ansible, Bicep, and Git version control, reducing end-to-end delivery time from 40+ hours to under 30 minutes while enforcing 98% baseline compliance.
  - Developed and executed comprehensive PowerShell, Bash, and azcli scripting for infrastructure-as-code implementations, automating Gold Image hardening and eliminating configuration drift across hybrid Windows environments.
  - Architected enterprise Azure infrastructure solutions and established Zero Trust boundaries using custom RBAC, Entra ID (Azure AD), and Conditional Access to strictly enforce security guidelines.
  - Automated the tracking of critical uptime KPIs and applied system telemetry within VMware Aria Operations (vROps) to predict hardware degradation, reducing Mean Time to Resolution (MTTR) by 60%.
  - Applied ITIL framework principles to streamline change management, reducing deployment friction while maintaining strict operational compliance and high service availability.
  - Enhanced engineering productivity and operational efficiency by utilizing AI assistants (Gemini, Copilot) to accelerate infrastructure research, iterate on technical designs, and synthesize complex stakeholder communications into comprehensive technical documentation.
]

#job-entry(
  "TekSynap, USNRC",
  "System Security Engineer, Splunk",
  "May 2022 - September 2022",
)[
  - Administered enterprise logging and observability infrastructure (Splunk, Cribl, Varonis) to meet strict federal TIC 3.0 cybersecurity and data-flow requirements across classified and unclassified networks.
  - Executed endpoint security management, vulnerability remediation, and automated incident response workflows.
]

#job-entry(
  "TekSynap, USNRC",
  "VMware/VDI Administrator",
  "March 2020 - May 2022",
)[
  - Implemented and monitored infrastructure alerts utilizing Splunk to achieve optimum performance levels and automate provisioning workflows within enterprise VMware clusters.
  - Deployed, scaled, and supported secure edge-to-cloud infrastructure on Azure Virtual Desktop, ensuring high availability and secure remote access.
]

#job-entry(
  "Apex Systems, USNRC",
  "System Analyst",
  "October 2019 - March 2020",
)[
  - Provided Tier 2/3 technical escalation support for approximately 4,500 enterprise users, managing identity and access via Active Directory and secure VPN tunneling.
  - Engineered automated weekly KPI reporting to provide leadership with actionable service-desk analytics.
  - Utilized ITIL best practices for incident, problem, and change management to maintain high service availability and improve resolution times.
]

#job-entry(
  "Consulting",
  "Independent IT Consultant",
  "September 2014 - April 2020",
)[
  - Built, deployed, and maintained workstations, servers, and network appliances.
  - Configured monitoring and alerting with RMM software to automate vulnerability patching and health tracking.
]

#job-entry(
  "Amazon Web Services",
  "Datacenter Technician",
  "May 2019 - October 2019",
)[
  - Executed large-scale hardware lifecycles, bare-metal provisioning, and physical infrastructure scaling operations across multi-site AWS datacenter environments.
  - Streamlined hardware troubleshooting workflows and improved Serviceability (RAS) metrics, consistently operating 15% below targeted Mean Time to Resolution (MTTR) by proactively acting on critical system alerts.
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
  "Hyperconverged Edge, CI/CD & AI Automation",
  "2013 - Present",
)[
  - Hosted local AI inference endpoints (Ollama) utilizing an NVIDIA RTX 3090 and deployed Model Context Protocol (MCP) servers to drive AI-assisted productivity, increase observability, and automate log analysis.
  - Established end-to-end CI/CD pipelines via GitHub Actions and Ansible for automated machine deployment, ensuring stringent version control and configuration management.
  - Leveraged Gemini for rapid infrastructure research, Retrieval-Augmented Generation (RAG) against a knowledge base of existing infrastructure, and accelerated development of custom tools and Kubernetes manifests.
  - Engineered a high-availability, two-node hyperconverged Windows Server 2025 Datacenter cluster utilizing Storage Spaces Direct (S2D) on AMD EPYC 7302P hardware to simulate highly resilient edge storage environments.
  - Deployed a production-grade, hybrid physical/virtual Kubernetes (K3s) edge cluster utilizing embedded ETCD for state management and high availability.
  - Architected declarative Infrastructure-as-Code (IaC) pipelines utilizing Terraform and Packer to build hardened VM images and provision resources, reducing node deployment time to under 10 minutes.
]