# HPA Scale-Down Stabilization CKA Scenario

## Question

Create a Horizontal Pod Autoscaler (HPA) named `webapp-hpa` for the `kkapp-deploy` Deployment in the `default` namespace. Save the manifest as `/root/webapp-hpa.yaml`. Configure the HPA to target an average CPU utilization of 50% across the Pods and set a 300-second scale-down stabilization window.

## Answer

Create `/root/webapp-hpa.yaml` with the following manifest:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: webapp-hpa
  namespace: default
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: kkapp-deploy
  minReplicas: 1
  maxReplicas: 10
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 50
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 300
```

Apply the manifest and verify the HPA:

```bash
kubectl apply -f /root/webapp-hpa.yaml
kubectl get hpa webapp-hpa -n default
kubectl describe hpa webapp-hpa -n default
```

The manifest uses `minReplicas: 1` and `maxReplicas: 10` as scaling bounds; adjust them if the task specifies different limits. CPU utilization targets require CPU requests to be set on the Deployment's containers.
