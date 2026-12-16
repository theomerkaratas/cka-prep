# Find VerticalPodAutoscaler CRDs

## Question

On the `controlplane` node, identify all CustomResourceDefinitions (CRDs) related to VerticalPodAutoscaler and save their names in `/root/vpa-crds.txt`.

## Answer

A CRD registers a custom resource type with the Kubernetes API. VPA installs its own CRDs, whose names include `verticalpodautoscaler`. List the registered CRDs, filter for that name, and save only the names:

```bash
kubectl get crds -o custom-columns=NAME:.metadata.name --no-headers \
  | grep -i verticalpodautoscaler \
  > /root/vpa-crds.txt
```

Verify the file:

```bash
cat /root/vpa-crds.txt
```

Each output line should be the full CRD name, such as `verticalpodautoscalers.autoscaling.k8s.io`. The exact list depends on which VPA CRDs are installed in the cluster.
