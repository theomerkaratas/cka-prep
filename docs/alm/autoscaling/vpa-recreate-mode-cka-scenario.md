# VPA Recreate Mode CKA Scenario

## Question

Create a Vertical Pod Autoscaler (VPA) named `analytics-vpa` for the `analytics-deployment` Deployment in the `default` namespace. The VPA should automatically adjust the CPU and memory requests of the Pods to optimize resource utilization. Configure it to use `Recreate` mode so that it can evict and recreate Pods with updated resource requests as needed.

## Answer

Create the VPA manifest:

```yaml
apiVersion: autoscaling.k8s.io/v1
kind: VerticalPodAutoscaler
metadata:
  name: analytics-vpa
  namespace: default
spec:
  targetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: analytics-deployment
  updatePolicy:
    updateMode: Recreate
  resourcePolicy:
    containerPolicies:
      - containerName: "*"
        controlledResources:
          - cpu
          - memory
```

Save it as `analytics-vpa.yaml` and apply it:

```bash
kubectl apply -f analytics-vpa.yaml
```

Verify the VPA and its recommendations:

```bash
kubectl get vpa analytics-vpa -n default
kubectl describe vpa analytics-vpa -n default
```

`Recreate` mode allows the VPA updater to evict Pods when their resource requests need updating. The workload controller recreates the Pods with the recommended requests. The VPA components and their CRDs must already be installed in the cluster.
