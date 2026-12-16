# Find the kube-proxy Mode

## Exam Task

Determine which proxy mode (`iptables` or `ipvs`) `kube-proxy` is configured to use.

## Answer

Check the `kube-proxy` logs:

```bash
kubectl logs -n kube-system -l k8s-app=kube-proxy | grep -i using
```

The output identifies the mode, for example:

```text
Using iptables Proxier.
```

Alternatively, inspect the ConfigMap:

```bash
kubectl describe configmap kube-proxy -n kube-system | grep -i mode
```

If the ConfigMap's `mode` value is empty, `kube-proxy` uses its default mode, `iptables`.

To inspect an individual Pod's logs:

```bash
kubectl get pods -n kube-system | grep kube-proxy
kubectl logs -n kube-system <kube-proxy-pod-name> | grep -i using
```
