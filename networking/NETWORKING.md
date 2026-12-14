# Networking Project — Cisco Packet Tracer

## Included project file

- `cisco1.pkt` — Packet Tracer project supplied for this networking task. The binary is included unchanged.
- SHA-256: `e715118d1a305b9a8796b61c7822eddf90240e433e03abb6739311b393b075ae`

## Opening the project

1. Download `cisco1.pkt` from this folder in the repository.
2. Open Cisco Packet Tracer and use **File → Open** to select the downloaded file.
3. If Packet Tracer reports a version compatibility prompt, follow the prompt and save a separate working copy if conversion is required. Keep the original file unchanged.
4. Inspect the topology in the Logical and, where relevant, Physical workspace.
5. Review device configurations and test connectivity before documenting observed results.

## Network inspection checklist

Record the values from the actual Packet Tracer project; do not assume or invent them.

| Item to document | Observed value |
|---|---|
| Packet Tracer version used | Fill in after opening |
| Devices and models | Inspect the workspace |
| Links and interface endpoints | Inspect the topology |
| VLANs and port assignments, if present | Verify on switches |
| IPv4/IPv6 addressing and masks, if present | Verify on device interfaces/configuration |
| Default gateways and routing, if present | Verify on hosts and routers |
| DHCP/DNS services, if present | Verify in the project |
| Connectivity test and result | Run and record actual results |

## Useful Cisco IOS verification commands

Use only commands supported by the device and lab scenario. These commands inspect device state; they do not configure or change it.

```text
enable
show ip interface brief
show running-config
show vlan brief
show interfaces status
show ip route
show version
```

From a host or device CLI, test only addresses observed in the project:

```text
ping <observed-destination-IP>
```

Replace the placeholder with an address verified in the project. A successful ping confirms reachability for that test; a failed ping alone does not identify the cause.

## Notes

The `.pkt` file is a proprietary binary project format. Its internal topology and configuration were not parsed in this environment, so this guide intentionally does not claim specific devices, IP addresses, VLANs, routes, passwords, or test results. Complete the inventory and testing record after opening the file in Cisco Packet Tracer.
