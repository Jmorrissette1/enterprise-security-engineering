# Windows Firewall Management

## Allow scoped ICMPv4 traffic

### Purpose

Permit diagnostic connectivity without disabling
the host firewall.

### Implementation

```powershell
New-NetFirewallRule `
    -DisplayName "SEC-LAB - Allow ICMPv4 Echo" `
    -Direction Inbound `
    -Protocol ICMPv4 `
    -IcmpType 8 `
    -Action Allow `
    -RemoteAddress 10.50.10.0/24 `
    -LocalAddress 10.50.10.1 `
    -InterfaceAlias "VMware Network Adapter VMnet2" `
    -Profile Any
```

### Validation

```powershell
Get-NetFirewallRule `
    -DisplayName "SEC-LAB - Allow ICMPv4 Echo"
```

From DC01:

```powershell
Test-Connection 10.50.10.1 -Count 4
```

### Rollback

```powershell
Remove-NetFirewallRule `
    -DisplayName "SEC-LAB - Allow ICMPv4 Echo"
```
