# Test Service Connectivity

Start a temporary debug Pod to test a Service from inside the cluster:

```bash
kubectl run test-pod \
  --image=busybox:1.28 \
  --rm -it \
  --restart=Never \
  -- sh
```

From the shell inside the Pod, test using the Service ClusterIP:

```sh
wget -O- <service-cluster-ip>:<port>
```

Or test using the Service DNS name:

```sh
wget -O- <service-name>.<namespace>.svc.cluster.local:<port>
wget -O- <service-name>:<port>
```

The short DNS name works when the debug Pod and Service are in the same namespace.
