# Expose a Deployment with a NodePort Service

## Question

Expose the `hr-web-app` created in the previous task as a Service named `hr-web-app-service`, accessible on port `30082` on the cluster nodes. The web application listens on port `8080`.

## Answer

Create a NodePort Service targeting port `8080` on the Deployment's Pods:

```bash
kubectl expose deployment hr-web-app \
  --name=hr-web-app-service \
  --type=NodePort \
  --port=8080 \
  --target-port=8080
```

Set the requested node port:

```bash
kubectl patch service hr-web-app-service \
  --type='json' \
  -p='[{"op":"add","path":"/spec/ports/0/nodePort","value":30082}]'
```

Verify the Service and its endpoints:

```bash
kubectl get service hr-web-app-service
kubectl get endpoints hr-web-app-service
```

The Service should show type `NodePort`, Service port `8080`, and NodePort `30082`. Its selector is taken from the Deployment's Pod template.

### YAML Alternative

Check the Deployment's selector so the Service targets its Pods:

```bash
kubectl get deployment hr-web-app -o jsonpath='{.spec.selector.matchLabels}'
```

Use the returned key-value pairs in `spec.selector`. For example, if the selector is `app=hr-web-app`:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: hr-web-app-service
spec:
  type: NodePort
  selector:
    app: hr-web-app
  ports:
    - protocol: TCP
      port: 8080
      targetPort: 8080
      nodePort: 30082
```

Save it as `hr-web-app-service.yaml` and create the Service:

```bash
kubectl apply -f hr-web-app-service.yaml
```

Replace `app: hr-web-app` with the actual Deployment selector if it differs.
