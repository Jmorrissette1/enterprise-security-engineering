# Enterprise Lab — Network Deployment

**Date:** December 10, 2026  
**Engineer:** Jason Morrissette  
**Status:** In progress

## Objective

Establish an isolated virtual network to support enterprise infrastructure and vulnerability management testing.

## Environment

- Hypervisor: VMware Workstation Pro
- Operating system: Windows Server 2022
- Network: VMnet2 (Host-only)
- Subnet: 10.50.10.0/24
- Host address: 10.50.10.1
- DC01 address: 10.50.10.10
- Default gateway: None

## Issue 001 — Incorrect interface alias

**Symptom:** PowerShell returned ObjectNotFound and Windows System Error 1168.

**Root cause:** The commands referenced Ethernet instead of Ethernet0.

**Resolution:** Identified the correct interface using Get-NetAdapter and updated the configuration commands.

**Lesson learned:** Discover and validate interface names before applying configuration changes.

## Issue 002 — Host ICMP connectivity failure

**Symptom:** DC01 could ping its own address but could not ping the VMware host.

### Investigation

- Verified local TCP/IP connectivity.
- Verified subnet addressing.
- Inspected the IPv4 routing table.
- Confirmed absence of a default route.
- Inspected the ARP neighbor table.
- Confirmed the host MAC address was reachable.

### Suspected root cause

Windows Firewall filtering inbound ICMP echo requests on the physical host.

### Root cause

Evidence supports host-side Windows Firewall
filtering of inbound ICMPv4 echo requests.

### Proposed remediation

Create a narrowly scoped inbound ICMPv4 firewall rule restricted to the lab subnet and VMware VMnet2 interface.

### Validation

Pending successful connectivity test following remediation.

## Lessons learned

- Follow a structured troubleshooting methodology.
- Validate assumptions before changing configurations.
- Distinguish Layer 2 connectivity from Layer 3 connectivity.
- Prefer narrowly scoped firewall exceptions over disabling security controls.
- Document remediation and rollback procedures.

### Root cause issue 2

Evidence supports host-side Windows Firewall
filtering of inbound ICMPv4 echo requests.

### Remediation

Implemented a scoped inbound firewall rule
restricted to the VMnet2 interface and lab subnet.

### Validation issue 2

- Source: DC01 (10.50.10.10)
- Destination: VMware host (10.50.10.1)
- Packets sent: 4
- Packets received: 4
- Packet loss: 0%
- Status: Resolved

### Security impact

Windows Firewall remains enabled.
No unrestricted inbound access was introduced.
