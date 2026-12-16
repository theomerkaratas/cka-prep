# Troubleshoot a Service with No Endpoints

A Service with no endpoints cannot route traffic to backend Pods. Check that the Service selector matches the Pod labels.

## Check the Service and Endpoints

```bash
kubectl get service <service-name>
kubectl get endpoints <service-name>
```

If the endpoints show `<none>`, the Service has not selected any Pods.

## Compare the Service Selector and Pod Labels

Inspect the selector:

```bash
kubectl describe service <service-name> | grep -i selector
```

Inspect the Pod labels:

```bash
kubectl get pods --show-labels
```

For example, `app=web-app` does not match a Pod label of `app=webapp`.

## Fix and Verify

Edit the Service selector so it matches the Pod labels:

```bash
kubectl edit service <service-name>
```

Then verify that the endpoints are populated:

```bash
kubectl get endpoints <service-name>
```
