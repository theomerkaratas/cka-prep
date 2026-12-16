# Expose a Pod with a ClusterIP Service

## Question

Create a Service named `messaging-service` to expose the `messaging` Pod in the `default` namespace on port `6379`. Use imperative commands. The Service must be of type `ClusterIP` and use the Pod's labels as its selector.

## Answer

`kubectl expose pod` creates a Service using the Pod's labels as its selector. Since the Pod is in the `default` namespace, no namespace option is needed:

```bash
kubectl expose pod messaging \
  --name=messaging-service \
  --port=6379 \
  --target-port=6379 \
  --type=ClusterIP
```

Verify the Service, selector, and endpoints:

```bash
kubectl get service messaging-service
kubectl describe service messaging-service
kubectl get endpoints messaging-service
```

### YAML Alternative

First, check the Pod's labels and use matching key-value pairs in `spec.selector`:

```bash
kubectl get pod messaging --show-labels
```

For example, if the Pod has the label `app=messaging`, this manifest creates the equivalent Service:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: messaging-service
  namespace: default
spec:
  type: ClusterIP
  selector:
    app: messaging
  ports:
    - protocol: TCP
      port: 6379
      targetPort: 6379
```

Save it as `messaging-service.yaml` and apply it:

```bash
kubectl apply -f messaging-service.yaml
```

Replace `app: messaging` with the actual label selector if the Pod uses different labels.
