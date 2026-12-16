# Update a Helm Repository and Upgrade a Chart

## Question

A coworker deployed an NGINX Helm chart as the release `kk-mock1` in the `kk-ns` namespace. The chart repository has a new update. Refresh the Helm repository information, then upgrade the release to chart version `18.1.15`.

## Answer

Refresh the local cache for all configured Helm repositories:

```bash
helm repo update
```

Find the release and confirm its chart:

```bash
helm list -n kk-ns
helm repo list
```

Upgrade the existing release to chart version `18.1.15`. In this example, the repository alias is `bitnami`:

```bash
helm upgrade kk-mock1 bitnami/nginx \
  --version 18.1.15 \
  --reuse-values \
  -n kk-ns
```

Use the actual repository alias shown by `helm repo list` if it is not `bitnami`. `--reuse-values` preserves any values previously set on the release.

Verify the release's chart version and status:

```bash
helm list -n kk-ns
helm history kk-mock1 -n kk-ns
```

The `CHART` column should show `nginx-18.1.15`, and the release should have status `deployed`.
