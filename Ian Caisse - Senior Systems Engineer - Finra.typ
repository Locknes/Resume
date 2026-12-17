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
  #text(size: 12pt)[*Senior Systems Administrator / Engineer*] \
  #v(0.2em)
  #link("mailto:Ian.P.Caisse@gmail.com")[Ian.P.Caisse\@gmail.com] |
  #link("https://www.linkedin.com/in/icaisse/")[linkedin.com/in/icaisse] | Mobile: Available on Request
]
#v(1em)

// --- Summary ---

#section-header("Summary")
Senior Systems Administrator/Engineer with over 10 years of progressive IT experience combining traditional systems administration with modern DevOps practices. Proven expertise in designing, implementing, and maintaining enterprise Windows infrastructure, VMware virtualization, and multi-cloud platforms (AWS/Azure). Expert in eliminating operational toil through advanced PowerShell scripting, automated CI/CD pipelines (Git), and utilizing AI-powered tools to drive operational excellence, predictive maintenance, and stringent infrastructure security. 

// --- CORE COMPETENCIES ---

#section-header("Core Competencies")
- *Windows & Virtualization:* Windows Server (2016-2025), VMware (vSphere, vSAN, vROps), Hyper-V, Storage Spaces Direct
- *Cloud Infrastructure:* AWS (EC2, Multi-site Datacenter Ops), Azure (Virtual Desktop, Entra ID, Landing Zones)
- *Automation & DevOps:* PowerShell, GitLab CI, Jenkins, Packer, Artifactory, Docker, Git, CI/CD, Terraform, Ansible, Bicep, Bash
- *AI & Observability:* AI Inference (Ollama), Copilot, Gemini, Splunk, vROps, Predictive Maintenance & Telemetry
- *Operational Frameworks:* ITIL & ISO:9000 principles, Incident/Change Management, DR/BCP Testing
- *Networking & Security:* Zero Trust Architecture, RBAC, WireGuard, Hybrid Cloud Networking, Active Directory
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
  - Developed and executed comprehensive PowerShell and Bash scripting for Infrastructure-as-Code (IaC) implementations, automating Windows OS patching, Gold Image hardening, and continuous optimization across hybrid environments.
  - Architected enterprise Azure infrastructure and enforced Zero Trust security boundaries using custom RBAC, Entra ID, and Conditional Access to strictly prevent unauthorized access to cloud resources.
  - Ensured sustained Reliability, Availability, and Serviceability (RAS) metrics by utilizing VMware Aria Operations (vROps) telemetry for AI-enhanced observability and predictive maintenance, reducing MTTR for hardware degradation by 60%.
  - Leveraged AI tools (Gemini, Copilot) to enhance personal and team productivity, accelerating code generation, automated metric reporting, and the synthesis of complex technical documentation.
  - Applied ITIL framework principles to streamline incident, problem, and change management, collaborating across security and DevOps teams to deliver solutions that met joint requirements.
]

#job-entry(
  "TekSynap, USNRC",
  "System Security Engineer, Splunk",
  "May 2022 - September 2022",
)[
  - Administered enterprise logging and observability infrastructure (Splunk, Cribl) to meet strict federal TIC 3.0 cybersecurity requirements and ensure delivery requirements were met across hybrid environments.
  - Executed endpoint security management, vulnerability remediation, and AI-driven automated incident response workflows.
]

#job-entry(
  "TekSynap, USNRC",
  "VMware / VDI Administrator",
  "March 2020 - May 2022",
)[
  - Architected and managed virtualized infrastructure, implementing automated Splunk alerts to achieve optimum performance levels and streamline VM provisioning within enterprise VMware clusters.
  - Deployed, scaled, and supported secure edge-to-cloud infrastructure on Azure Virtual Desktop, ensuring high availability and secure remote access for enterprise users.
]

#job-entry(
  "Apex Systems, USNRC",
  "System Analyst",
  "October 2019 - March 2020",
)[
  - Provided Tier 2/3 technical escalation support for approximately 4,500 enterprise users, managing identity, access, and security controls via Active Directory and secure VPN tunneling.
  - Engineered automated weekly KPI reporting to provide leadership with actionable metrics on system performance.
]

#job-entry(
  "Amazon Web Services",
  "Datacenter Technician",
  "May 2019 - October 2019",
)[
  - Performed field-level hardware repairs, upgrades, and large-scale hardware lifecycles for physical servers across multi-site, on-premises AWS datacenter environments.
  - Coordinated cloud infrastructure scaling operations and bare-metal provisioning, consistently operating 15% below targeted MTTR by proactively acting on critical system alerts and anomalies.
]

#job-entry(
  "Consulting",
  "Independent IT Consultant",
  "September 2014 - April 2020",
)[
  - Designed, deployed, and maintained physical Windows workstations, servers, and network configurations.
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
  "Montgomery College - Computer Science (Rockville, MD)",
  "2015 - 2017",
)[
  - Course work focused on C++ programming, problem-solving, and foundational IT Support.
]

// --- TECHNICAL PROJECTS ---
#section-header("Technical Projects")

#project-entry(
  "Hyperconverged Edge, CI/CD & AI Automation",
  "2013 - Present",
)[
  - Hosted local AI inference endpoints (Ollama) utilizing an NVIDIA RTX 3090 and deployed Model Context Protocol (MCP) servers to drive AI-assisted code generation, complex log analysis, and automated troubleshooting.
  - Established end-to-end CI/CD pipelines via GitHub Actions and Ansible for automated machine deployment, ensuring stringent Git version control and configuration management.
  - Engineered a high-availability, two-node hyperconverged Windows Server 2025 Datacenter cluster utilizing Storage Spaces Direct (S2D) on AMD EPYC 7302P hardware to simulate highly resilient edge environments.
  - Leveraged Gemini for rapid infrastructure research and Retrieval-Augmented Generation (RAG) to build automated documentation tools and Kubernetes manifests.
]