# Troubleshoot a Service targetPort Mismatch

A Service may not reach its backend if its `targetPort` does not match the port on which the application is listening.

## Inspect the Service

```bash
kubectl describe service <service-name>
```

For example, the Service might show:

```text
Port:          80/TCP
TargetPort:    8080/TCP
```

## Check the Pod's Container Ports

```bash
kubectl describe pod <pod-name> | grep -i port
```

If the application listens on port `80` while the Service targets port `8080`, update the Service's `targetPort` to match the application.

```bash
kubectl edit service <service-name>
```
