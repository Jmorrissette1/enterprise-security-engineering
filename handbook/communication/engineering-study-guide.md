# Enterprise Security Engineering — Personal Reference Handbook

**Version:** 0.1 | **Date:** December 10, 2026 | **Status:** Living study guide

Purpose: prepare for senior infrastructure/security engineering responsibilities, document the reasoning behind the lab, and retain knowledge for real-world work. This is a personal learning reference, not an approved enterprise policy. All proposed targets are illustrative; all lab results must be independently verified.

## 1. Vulnerability management foundations

| Term | Meaning / why it matters |
|---|---|
| Asset | A system, service, device, workload or other resource requiring protection. |
| Vulnerability | A weakness that could be exploited or otherwise lead to harm. |
| Threat | A potential cause of harm, including malicious actors or events. |
| Exposure | How reachable or susceptible an asset is to a threat. |
| Risk | Potential impact and likelihood of harm in the organization's context. |
| CVE | Common identifier for a publicly disclosed vulnerability; not a severity score. |
| CWE | Category of software or hardware weakness; not the same as an individual CVE. |
| CVSS | Standardized vulnerability severity score; record the version and vector as well as score. Not by itself business risk. |
| EPSS | Estimated probability of observed exploitation activity in the wild over the next 30 days, not the probability a particular company will be breached. |
| CISA KEV | Catalog of vulnerabilities with evidence of exploitation in the wild; absence from the catalog does not prove safety. |
| Zero-day | Vulnerability newly known or exploited before an effective fix is available or before defenders have had an opportunity to address it; usage varies. |
| False positive | Finding that does not accurately represent an actual weakness in the assessed asset. |
| Compensating control | Alternative protection that reduces risk when a preferred control or fix cannot be implemented. |

**Lifecycle:** Discover → Assess → Validate → Prioritize → Assign → Remediate or mitigate → Verify → Report → Repeat.

A scanner generates observations. A vulnerability management program turns those observations into accountable, verified risk reduction.

**Practice:** Explain why an exposed, known-exploited CVSS 8.1 finding might take priority over an isolated CVSS 9.8 finding. What facts would change your answer?

## 2. Governance and program design

- Policy: mandatory outcomes, scope, accountability and rules.
- Standard: measurable requirements supporting policy (e.g., assessment frequency).
- Procedure/runbook: repeatable execution steps.
- Evidence: records showing a control or action actually worked.
- SLA: agreed deadline or service target; internal remediation targets may also be called SLOs.
- RACI: Responsible (does work), Accountable (owns outcome), Consulted, Informed.
- Risk acceptance: a documented, authorized decision to tolerate residual risk for a defined period. It is not the same as remediation.
- Exception: a time-bound deviation with rationale, compensating controls, accountable approver, expiry and review.

### Proposed lab remediation targets

| Priority | Target |
|---|---|
| Emergency | Containment or mitigation within 24 hours; permanent remediation target within 72 hours, or escalated exception |
| Critical | 7 calendar days |
| High | 14 calendar days |
| Medium | 30 calendar days |
| Low | 90 calendar days |

These are example targets, not mandated industry deadlines. Start the clock at initial discovery of a finding, track validation separately, and preserve original age across rescans. An exception does not erase risk or age. Confirm legally or contractually required deadlines, business availability and approval authority before adoption.

**Practice:** A critical patch would disrupt an essential service. Identify the owner, mitigation, approval path, rollback plan, exception expiry and verification evidence.

## 3. Inventory, assessment and validation

Inventory fields: stable asset ID, hostname, IP, environment, OS/version, business service, asset owner, technical owner, criticality, exposure, lifecycle status, last successful assessment and source of truth.

- Discovery identifies assets and services; scanning assesses weaknesses. Reconcile inventory against multiple authorized sources; IP alone is not a stable identity.
- Unauthenticated scanning observes accessible services; credentialed scanning can inspect local patch and configuration state. A completed scan is not necessarily a successful authenticated assessment.
- Review scanner evidence, software version, vendor advisories and actual applicability before closing false positives.
- Windows credentialed scanning often requires elevated permissions. Scope a dedicated account to authorized targets, secure and monitor credentials, restrict source network and avoid standing domain-admin access. Follow vendor-specific requirements without broadly disabling security controls.
- Plan safe windows, target allowlists, scanner capacity, sensitive system exceptions and plugin freshness. Confirm license permits required exports.
- Baseline proposed cadence: weekly internal assessments, more frequent review of internet-facing/high-risk assets, reassessment after significant changes and targeted scans after fixes. Adapt to the organization and applicable standards.

**Practice:** Design a scan for SRV01 and identify evidence that local checks succeeded. Explain what you would do if half the hosts fail authentication.

## 4. Risk-based prioritization and automation

A finding record needs asset ID, vulnerability/plugin ID, CVE where applicable, first/last seen, severity, CVSS version, EPSS timestamp, KEV status, exposure, criticality, owner, mitigation, due date, status and evidence.

Decision order for the first lab engine:
1. Validate applicability and data quality. Unknown values remain unknown rather than silently becoming zero risk.
2. Escalate known exploitation or evidence of compromise; involve incident response when indicated.
3. Evaluate exposure, asset impact, CVSS, EPSS and compensating controls. Avoid treating EPSS as organization-specific probability.
4. Assign priority, due date, owner and human-readable rationale; allow reviewed overrides.
5. Deduplicate by stable asset/finding identity and preserve historical dates. Log rules version and source timestamps.

Python concepts to practice: dictionaries, dataclasses or typed records, CSV/JSON parsing, functions, sorting, date arithmetic, validation, exceptions, logging, unit tests and idempotency. Start with explicit decision rules, not opaque weighted scores. Test unknown fields, KEV overrides, duplicate findings, invalid scores and overdue cases.

**Deliverable:** synthetic findings in, deterministic prioritized queue out. Integrate authorized real lab scan data later.

## 5. Remediation, patching and hardening

- Remediation removes the weakness; mitigation reduces exposure or impact; patching is one remediation technique.
- Change control: assess impact, test, approve, schedule, deploy, verify functionality, rescan and document. Define rollback and recovery before deployment.
- Emergency patching accelerates normal processes without eliminating accountability or recovery planning.
- Configuration baseline: approved security settings for a class of assets. Configuration drift: departure from baseline.
- CIS Benchmarks and DISA STIGs provide hardening guidance; tailor and test changes against operational requirements rather than blindly applying every setting.
- PowerShell concepts: inventory, structured output, error handling, logging, detection before change, WhatIf where supported, idempotent remediation, post-change validation.
- Verification: obtain successful reassessment of the same finding and confirm application health. A failed/unreachable rescan does not prove remediation. Store before/after evidence and reopen recurring findings.

**Practice:** On the isolated member server, identify a real patch or configuration finding, document approval and rollback, correct it, and verify both security and service functionality. Never deliberately expose vulnerable machines to public networks.

## 6. Microsoft infrastructure and hybrid security

| Topic | What to remember |
|---|---|
| AD DS | On-prem directory, domain authentication, computer/user objects and group management. |
| DNS | Name resolution and AD service discovery; domain clients use appropriate AD DNS servers. |
| Kerberos / NTLM | Authentication mechanisms; prefer Kerberos where supported and assess legacy dependencies before restricting NTLM. |
| LDAP | Directory access protocol; protect directory traffic and review signing/channel binding. |
| GPO | Central configuration via site/domain/OU scope; verify resultant policy and inheritance. |
| OU | Administrative organization and policy targeting; not inherently a security boundary. |
| Security group | Assign permissions through roles/groups rather than individual users where practical. |
| Entra ID | Cloud identity service; not a direct replacement for every AD DS function. |
| Conditional Access | Policy-driven access decisions based on user, application, device and risk signals, subject to licensing. |
| PIM | Time-limited and governed activation of privileged roles, subject to licensing. |
| Azure RBAC | Controls Azure resource permissions at management group, subscription, resource group or resource scope. Distinguish from Entra directory roles. |
| Azure Arc | Extends Azure management capabilities to supported non-Azure machines. |
| Azure Update Manager | Assessment and orchestration of supported server updates, including Arc-enabled servers; assess licensing/cost. |
| Azure Policy | Evaluates and can enforce or remediate selected resource configuration rules, depending on effects and permissions. |
| Defender for Cloud | Cloud security posture and workload protection capabilities, depending on plans. |
| Intune / WSUS | Different endpoint/server management and update mechanisms; select based on platform and existing environment. |
| Network segmentation / NSG | Limit unnecessary network paths; NSGs filter traffic for Azure subnets or interfaces. |

Lab proposal: Hyper-V internal switch, controlled outbound NAT, 10.50.10.0/24 if non-overlapping, DC01 (.10), SRV01 (.20), WS01 (.30), domain corp.example.test. Use the host scanner for the initial lab only; verify isolation, firewall rules and no public ingress. Build the member server first if time is short. Check available storage, Windows edition, virtualization and licensing. Hybrid cloud is optional phase 2, not required for initial demonstration.

**Troubleshooting sequence:** define symptom → establish scope → review recent changes → verify connectivity/DNS/time → inspect authentication, permissions and logs → test hypothesis → resolve → verify and document.

## 7. Cybersecurity operations and threat hunting

- SIEM: central security event collection, correlation, investigation and alerting.
- EDR: endpoint telemetry and response capabilities.
- Microsoft Sentinel: SIEM and security operations platform; KQL is used to query supported telemetry.
- Threat hunting: hypothesis-driven investigation, not simply reacting to alerts. Identify required telemetry and data gaps, query, pivot, document, and propose detections.
- Incident response: prepare; detect/analyze; contain; eradicate; recover; learn. Preserve evidence and coordinate actions with authorized incident leaders.
- Identity compromise: investigate sign-ins, privilege changes, active sessions and persistence; contain affected identities and rotate/revoke credentials or sessions as appropriate; validate recovery.
- KQL practice: where, project, summarize, count, bin, join and time filtering. Verify actual table schema and log ingestion before trusting query results.

**Practice:** Explain how you would respond if a KEV finding is discovered on an internet-facing system and logs suggest exploitation. Separate vulnerability remediation from incident response.

## 8. Reporting and executive communication

| Metric | Suggested calculation / interpretation |
|---|---|
| Assessment coverage | Successfully assessed in-scope assets within required interval / eligible known assets. Report unknown/unreachable separately. |
| Credentialed coverage | Successfully credentialed assessments / assets requiring credentialed assessment. |
| Open findings | Unresolved unique asset/finding pairs, segmented by priority and age. |
| Overdue findings | Open findings past their applicable due dates; separately identify accepted exceptions. |
| SLA compliance | Findings due during a stated period verified resolved within target / all findings due in that period. State how exceptions are handled. |
| Time to remediate | Elapsed time from discovery to verified closure for closed findings; report median and percentile by priority. |
| Recurrence | Reopened findings / a clearly defined set of previously closed findings over a stated window. |
| KEV exposure | Applicable unresolved KEV findings and affected assets, with exposure and age. |

A falling count can result from poor scan coverage, inventory changes or real remediation. Report these together. Always label simulated data, describe denominator/time window, and disclose limitations. Distinguish operational metrics for engineers from leadership risk and decisions.

## 9. First 90 days — proposed approach

| Period | Work | Evidence of progress |
|---|---|---|
| Days 1–30 | Discovery, stakeholder interviews, existing inventory/tooling, access, risk and business-service mapping; baseline current coverage | Current-state assessment, prioritized gaps, draft operating model |
| Days 31–60 | Pilot scanning and remediation, review SLAs and ownership, test patch process, define exceptions and escalation | Pilot scan evidence, accountable backlog, approved or reviewed procedures |
| Days 61–90 | Expand validated coverage, track metrics, tune workflow, integrate ticketing and selective automation | Verified closure records, repeatable reports, next-quarter roadmap |

Adapt milestones to procurement, access, staffing and business constraints. Do not assume an organization's existing controls, obligations, products or authority before discovery.

## 10. Interview and leadership reference

Prepare real STAR examples (Situation, Task, Action, Result) for Microsoft troubleshooting, vulnerability remediation, patch/hardening, automation, cross-team communication and incident investigation. Be precise about what you personally owned, what was team work, and what was lab work. Do not invent metrics or production experience.

Key answer: I have owned components of vulnerability remediation and infrastructure operations; the reference project demonstrates how I would connect these into a governed program. I would validate the approach against the employer's environment before rollout.

Leadership principles: earn trust; understand service continuity; agree on ownership; explain technical risk in plain language; coordinate with business owners; avoid blame; verify outcomes. Explain personal caregiving experience and why the mission matters in your own words; keep private interview notes out of public repositories.

## 11. Study and evidence log (append after every session)

Use one entry per topic:

```markdown
### YYYY-MM-DD — Topic
- What it is:
- Why it matters:
- How it works:
- Tradeoffs / failure modes:
- How I would implement it in an enterprise:
- Lab exercise and actual result:
- Evidence path (sanitized):
- Interview question and my answer:
- Source / version / date checked:
- Open questions:
- Status: Introduced / Can explain / Implemented / Verified
```

### Initial learning backlog

- [ ] Explain the lifecycle and distinguish policy, standard, procedure and evidence.
- [ ] Draft policy, risk classification, SLA, acceptance, ownership and scanning standard.
- [ ] Design inventory and synthetic dataset; implement and test prioritization.
- [ ] Deploy isolated lab and verify credentialed scan coverage.
- [ ] Complete one real scan → fix → rescan lifecycle.
- [ ] Build report with explicit denominators and verified evidence.
- [ ] Refresh Microsoft systems, AD DS, Entra ID and hybrid troubleshooting.
- [ ] Review Sentinel/KQL investigation and incident response examples.
- [ ] Prepare five evidence-based interview stories and the 30/60/90 plan.
- [ ] Later: cloud security, IAM, agent identity, AI governance, permission boundaries, audit and human approvals.

## Authoritative references

- NIST SP 800-40 Rev. 4, Enterprise Patch Management: https://csrc.nist.gov/pubs/sp/800/40/r4/final
- CIS Control 7, Continuous Vulnerability Management: https://www.cisecurity.org/controls/continuous-vulnerability-management
- FIRST CVSS: https://www.first.org/cvss/
- FIRST EPSS: https://www.first.org/epss/faq.html
- CISA Known Exploited Vulnerabilities Catalog: https://www.cisa.gov/known-exploited-vulnerabilities-catalog (catalog page could not be fetched during preparation; confirm live entries directly before operational use)
- Tenable Windows credentialed checks: https://docs.tenable.com/nessus/Content/CredentialedChecksOnWindows.htm
- Microsoft AD DS overview: https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/active-directory-domain-services
- Microsoft Windows Server management: https://learn.microsoft.com/en-us/windows-server/administration/overview
- Microsoft Sentinel hunting: https://learn.microsoft.com/en-us/azure/sentinel/hunting

Do not store secrets, real employer findings, private interview notes, or proprietary configurations in a public repo. This initial handbook is a reference, not evidence of completed implementations.
