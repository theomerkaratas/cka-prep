# Identify Service and Pod CIDR Ranges

## Exam Task

Find the IP range configured for Services and the range configured for Pods in the cluster.

## Answer

Check the `kube-apiserver` manifest on the control plane node for the Service CIDR:

```bash
grep service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml
```

Example:

```text
- --service-cluster-ip-range=10.96.0.0/12
```

The Service CIDR in this example is `10.96.0.0/12`.

Check the `kube-controller-manager` manifest for the Pod CIDR:

```bash
grep cluster-cidr /etc/kubernetes/manifests/kube-controller-manager.yaml
```

Example:

```text
- --cluster-cidr=10.244.0.0/16
```

The Pod CIDR in this example is `10.244.0.0/16`.

If you do not have direct access to the control plane manifest, inspect the `kube-proxy` ConfigMap:

```bash
kubectl describe configmap kube-proxy -n kube-system | grep clusterCIDR
```

To check the Pod CIDR assigned to an individual node:

```bash
kubectl get node <node-name> -o jsonpath='{.spec.podCIDR}'
```
