# Stakeholder Communication Exercises

## Purpose

Develop the ability to communicate technical knowledge,
engineering decisions, organizational risk, and business
outcomes to stakeholders and leadership.

## Assessment Criteria

- Technical accuracy: 20 points
- Organizational risk: 20 points
- Engineering judgment: 20 points
- Business alignment: 20 points
- Communication clarity: 20 points

---

## Quest 001 - Vulnerability Management Fundamentals

Date: 2026-12-10
Score: 85/100
Status: Completed

### Stakeholder Question

Why do we need a formal vulnerability management
program when we're already regularly patching our systems?

### My Original Response

Vulnerability management goes beyond simply patching
systems. Its about mapping the entire organization,
finding what vulnerabilities exist beyond patching.
This could be security groups, network configuration,
firewalls, and legacy systems. You cannot protect
what you don't know.

### Refined Response

Vulnerability management goes beyond simply patching
systems. It's about establishing visibility across the
entire organization and identifying weaknesses that
patching alone cannot address.

These could include excessive permissions within
security groups, network misconfigurations, firewall
rules, unsupported operating systems and legacy
infrastructure.

You cannot protect what you don't know exists.

A formal vulnerability management program allows us
to identify those weaknesses, prioritize them based
on organizational risk, establish ownership and
verify that remediation is effective.

Ultimately, the objective is to reduce organizational
risk, protect sensitive information and maintain
business continuity.

### Strengths

- Distinguished vulnerability management from patching.
- Recognized the importance of organizational visibility.
- Identified security weaknesses beyond software CVEs.
- Considered multiple infrastructure domains.
- Remained vendor-neutral.

### Areas for Improvement

- Establish business outcomes.
- Explain remediation accountability.
- Include verification and measurement.
- Connect technical weaknesses to organizational risk.

### Engineering Vocabulary

- Vulnerability management
- Patch management
- Security posture
- Risk-based prioritization
- Security misconfiguration
- Business continuity
- Remediation verification

### Review Objectives

- [ ] Explain without referencing notes.
- [ ] Explain to technical stakeholders.
- [ ] Explain to executive leadership.
- [ ] Demonstrate through laboratory implementation.

---

## Quest 002A - Asset Discovery

Date: 2026-12-10
Score: 84/100
Status: Completed

### Stakeholder Question

We've been operating for years without a comprehensive
asset inventory. How would you establish one?

### My Original Response

For network discovery I would use arp/dhcp renewals
to find out what devices where connected to the network.
Id also use active directory to see what computers we
joined to our domain.

Networking infrastructure would require a physical
map and a network diagram, with all IDF/MDF locations
identied and marked, All Vlans, Vnets, and subnets in use.

Cloud infrastructure I would catalog/inventory all
of our Reasource groups, NSGs, etc.

### Refined Response

I would begin by establishing organizational visibility
through multiple complementary asset discovery methods.

For network infrastructure, I would review ARP tables,
DHCP lease records, DNS records, switch MAC address
tables and authorized network discovery results.

For endpoints and servers, I would leverage directory
services, endpoint management platforms and
virtualization inventories.

I would document physical and logical infrastructure,
including MDF and IDF locations, network topology,
VLANs, subnets and security boundaries.

For cloud environments, I would inventory resources,
virtual networks, security groups and associated
infrastructure across all authorized accounts and
subscriptions.

I would then normalize and reconcile these discovery
sources into a centralized asset inventory, establish
ownership and classify assets by business criticality.

This provides the foundation for understanding our
security coverage, identifying unknown assets and
prioritizing organizational risk.

### Strengths

- Strong network engineering methodology.
- Considered physical and logical infrastructure.
- Identified multiple discovery sources.
- Included on-premises and cloud environments.
- Recognized the importance of infrastructure documentation.

### Areas for Improvement

- Explain the limitations of each discovery source.
- Include unmanaged and non-domain assets.
- Establish asset reconciliation.
- Define ownership and business criticality.
- Explain the organizational benefits.

### Engineering Vocabulary

- Asset discovery
- Asset reconciliation
- Asset classification
- Shadow IT
- Authoritative data source
- Network topology
- Configuration management database (CMDB)
- Data normalization

### Toolkit Opportunities

- Network discovery adapters
- Directory services inventory adapter
- Cloud resource inventory adapter
- Standardized asset schema
- Asset reconciliation engine
- Infrastructure documentation templates

### Review Objectives

- [ ] Explain without referencing notes.
- [ ] Identify discovery method limitations.
- [ ] Design an asset discovery architecture.
- [ ] Implement discovery adapters.
- [ ] Validate inventory accuracy.

---

## Quest 002B - Continuous Asset Inventory

Date: 2026-12-10
Score: 84/100
Status: Completed

### Stakeholder Question

How do we ensure this inventory doesn't become
another outdated spreadsheet? How can we trust
the information six months from now?

### My Original Response

Implmentation of asset lifecycle management and
continuous discovery along with detailed processes
to follow will ensure that the inventory stays
updated rather than becoming stale.

### Refined Response

The implementation of asset lifecycle management
and continuous discovery, supported by documented
operational processes, would ensure that our
inventory remains current rather than becoming stale.

I would integrate asset management into our
procurement, deployment, change management and
decommissioning processes.

Automated discovery and periodic reconciliation
would help identify discrepancies, while defined
asset ownership would establish accountability.

We would measure inventory coverage and accuracy
through regular audits, providing leadership with
confidence that we understand what assets exist
and whether they're adequately protected.

### Personal Engineering Notes

A potential toolkit capability would be an internal
asset management platform that combines physical
barcode tracking with automated network and cloud
discovery.

Existing organizational capabilities should be
evaluated before recommending a custom solution.

### Strengths

- Identified asset lifecycle management.
- Identified continuous discovery.
- Recognized the importance of documented processes.
- Applied engineering vocabulary appropriately.
- Remained vendor-neutral.

### Areas for Improvement

- Establish measurable outcomes.
- Explain accountability and ownership.
- Include periodic reconciliation.
- Define inventory assurance processes.
- Connect technical solutions to business value.

### Engineering Vocabulary

- Asset lifecycle management
- Continuous discovery
- Inventory assurance
- Inventory coverage
- Data freshness
- Asset attestation
- Decommissioning
- Change management

### Toolkit Opportunities

- Barcode-based asset tracking
- Automated discovery engine
- Inventory reconciliation scripts
- Asset lifecycle workflows
- Inventory accuracy dashboard

### Review Objectives

- [ ] Explain without referencing notes.
- [ ] Design a continuous discovery process.
- [ ] Establish inventory assurance metrics.
- [ ] Implement automated reconciliation.
- [ ] Communicate inventory accuracy to leadership.

---

## Quest 003 - Asset Classification and Ownership

Status: Pending

### Stakeholder Question

Now that we know what assets we have, how do we
determine which systems are most important to protect,
and who should be responsible for them?

### My Original Response

### Refined Response

### Strengths

### Areas for Improvement

### Engineering Vocabulary

### Toolkit Opportunities

---

## Quest 003 - Asset Classification and Ownership

Date: 2026-12-10
Initial Score: 70/100
Practical Score: 89/100
Status: Completed - Communication Exercise

### Stakeholder Question

Now that we know what assets we have, how do we
determine which systems are most important to
protect, and who should be responsible for them?

### My Original Response

Now that we have our asset map we need to identify
organizational critical systems. After we identify
them, we can assign proper ownership depending on
the owners of the lane.

### Practical Assessment

| Asset    | My Rating | Assessment Notes                                      |
| -------- | --------- | ----------------------------------------------------- |
| DC01     | High      | Authentication, policy and domain dependencies        |
| WS014    | Medium    | Criticality depends on user access and privileges     |
| SQL01    | Critical  | Sensitive membership information and PII              |
| WEB01    | High      | External exposure and potential database dependencies |
| FW01     | Critical  | Network security and unauthorized access prevention   |
| DEV01    | Medium    | Intellectual property and potential data exposure     |
| LEGACY01 | Medium    | Potential critical business dependencies              |
| BACKUP01 | Critical  | Recovery operations and business continuity           |

### Refined Response

Once we have established our asset inventory, I would
conduct an asset criticality assessment based on
business dependencies, data sensitivity, availability
requirements and recovery capabilities.

I would collaborate with departmental stakeholders
to understand how each system supports organizational
operations and what the consequences would be if that
system became unavailable or compromised.

From there, I would establish both business and
technical ownership to ensure accountability.

These classifications would inform vulnerability
prioritization, remediation timelines and resource
allocation, ensuring that we focus our efforts where
they provide the greatest reduction in organizational risk.

### Strengths

- Recognized infrastructure dependencies.
- Considered identity privileges and attack surfaces.
- Identified sensitive data and confidentiality risks.
- Recognized uncertainty in asset classification.
- Considered legacy system isolation and retirement.
- Connected backup infrastructure to business continuity.

### Areas for Improvement

- Distinguish asset criticality from vulnerability risk.
- Consider the blast radius of identity infrastructure.
- Evaluate development environments for supply chain risk.
- Mark unknown criticality as undetermined.
- Validate classifications with business stakeholders.
- Distinguish business, technical and risk ownership.

### Engineering Vocabulary

- Asset criticality
- Business ownership
- Technical ownership
- Risk ownership
- Dependency mapping
- Blast radius
- Compensating controls
- Software supply chain
- Business continuity
- Risk-based resource allocation

### Toolkit Opportunities

- Asset criticality assessment template
- Asset ownership register
- Standardized asset classification schema
- Dependency mapping framework
- Responsibility assignment matrix
- Legacy infrastructure assessment runbook

### Review Objectives

- [ ] Explain asset criticality without notes.
- [ ] Distinguish asset criticality from vulnerability risk.
- [ ] Explain business and technical ownership.
- [ ] Develop an asset classification methodology.
- [ ] Implement classification in the asset inventory.
- [ ] Validate classifications with stakeholders.

## Progress Tracker

| Quest | Topic                                 | Score  | Status    |
| ----- | ------------------------------------- | ------ | --------- |
| 001   | Vulnerability management fundamentals | 85/100 | Completed |
| 002A  | Asset discovery                       | 84/100 | Completed |
| 002B  | Continuous asset inventory            | 84/100 | Completed |
| 003   | Asset classification and ownership    | 89/100 | Completed |
| 004   | Vulnerability assessment              | TBD    | Pending   |
| 005   | Risk-based prioritization             | TBD    | Pending   |
| 006   | Remediation and SLAs                  | TBD    | Pending   |
| 007   | Risk acceptance and exceptions        | TBD    | Pending   |
| 008   | Verification and assurance            | TBD    | Pending   |
| 009   | Executive reporting                   | TBD    | Pending   |
| 010   | Program maturity                      | TBD    | Pending   |

## Quest 003 - Asset Classification and Ownership

Date: 2026-12-10
Initial Score: 70/100
Practical Score: 89/100
Status: Completed - Communication Exercise

### Stakeholder Question

Now that we know what assets we have, how do we
determine which systems are most important to
protect, and who should be responsible for them?

### My Original Response

Now that we have our asset map we need to identify
organizational critical systems. After we identify
them, we can assign proper ownership depending on
the owners of the lane.

### Practical Assessment

| Asset    | My Rating | Assessment Notes                                      |
| -------- | --------- | ----------------------------------------------------- |
| DC01     | High      | Authentication, policy and domain dependencies        |
| WS014    | Medium    | Criticality depends on user access and privileges     |
| SQL01    | Critical  | Sensitive membership information and PII              |
| WEB01    | High      | External exposure and potential database dependencies |
| FW01     | Critical  | Network security and unauthorized access prevention   |
| DEV01    | Medium    | Intellectual property and potential data exposure     |
| LEGACY01 | Medium    | Potential critical business dependencies              |
| BACKUP01 | Critical  | Recovery operations and business continuity           |

### Refined Response

Once we have established our asset inventory, I would
conduct an asset criticality assessment based on
business dependencies, data sensitivity, availability
requirements and recovery capabilities.

I would collaborate with departmental stakeholders
to understand how each system supports organizational
operations and what the consequences would be if that
system became unavailable or compromised.

From there, I would establish both business and
technical ownership to ensure accountability.

These classifications would inform vulnerability
prioritization, remediation timelines and resource
allocation, ensuring that we focus our efforts where
they provide the greatest reduction in organizational risk.

### Strengths

- Recognized infrastructure dependencies.
- Considered identity privileges and attack surfaces.
- Identified sensitive data and confidentiality risks.
- Recognized uncertainty in asset classification.
- Considered legacy system isolation and retirement.
- Connected backup infrastructure to business continuity.

### Areas for Improvement

- Distinguish asset criticality from vulnerability risk.
- Consider the blast radius of identity infrastructure.
- Evaluate development environments for supply chain risk.
- Mark unknown criticality as undetermined.
- Validate classifications with business stakeholders.
- Distinguish business, technical and risk ownership.

### Engineering Vocabulary

- Asset criticality
- Business ownership
- Technical ownership
- Risk ownership
- Dependency mapping
- Blast radius
- Compensating controls
- Software supply chain
- Business continuity
- Risk-based resource allocation

### Toolkit Opportunities

- Asset criticality assessment template
- Asset ownership register
- Standardized asset classification schema
- Dependency mapping framework
- Responsibility assignment matrix
- Legacy infrastructure assessment runbook

### Review Objectives

- [ ] Explain asset criticality without notes.
- [ ] Distinguish asset criticality from vulnerability risk.
- [ ] Explain business and technical ownership.
- [ ] Develop an asset classification methodology.
- [ ] Implement classification in the asset inventory.
- [ ] Validate classifications with stakeholders.
