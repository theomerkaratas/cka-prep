# Create an NGINX Gateway CKA Scenario

## Question

Create a Kubernetes Gateway resource with the following specifications:

- Name: `web-gateway`
- Namespace: `nginx-gateway`
- GatewayClass: `nginx`
- Listener protocol: `HTTP`
- Listener port: `80`
- Listener name: `http`

## Answer

Create the namespace if it does not already exist:

```bash
kubectl create namespace nginx-gateway --dry-run=client -o yaml | kubectl apply -f -
```

Create `web-gateway.yaml`:

```yaml
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata:
  name: web-gateway
  namespace: nginx-gateway
spec:
  gatewayClassName: nginx
  listeners:
    - name: http
      protocol: HTTP
      port: 80
```

Apply the manifest and verify the Gateway:

```bash
kubectl apply -f web-gateway.yaml
kubectl get gateway web-gateway -n nginx-gateway
kubectl describe gateway web-gateway -n nginx-gateway
```

The `nginx` GatewayClass and a compatible Gateway controller must already be installed in the cluster for the Gateway to be accepted and programmed.
