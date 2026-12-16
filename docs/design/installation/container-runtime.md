# Container Runtime (containerd)

Install containerd on all nodes. kubelet talks to containerd through the CRI, so every node needs a running runtime before `kubeadm init` or `kubeadm join`.

```bash
sudo apt-get update
sudo apt-get install -y containerd

sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml

# Use the systemd cgroup driver, which kubelet expects
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/' /etc/containerd/config.toml

sudo systemctl restart containerd
sudo systemctl enable containerd
```

For more information, see the Kubernetes documentation on [container runtimes](https://kubernetes.io/docs/setup/production-environment/container-runtimes/).

## CKA Scenario: Install cri-dockerd from a Local Package

### Question

As an administrator, prepare `node01` to install Kubernetes. Install the `cri-docker_0.3.16.3-0.debian.deb` package located in `/root`, and ensure that the `cri-docker` service is running and enabled to start on boot.

### Answer

Connect to `node01`, install the local Debian package, then enable and start the service:

```bash
ssh node01
sudo dpkg -i /root/cri-docker_0.3.16.3-0.debian.deb
sudo systemctl enable --now cri-docker
```

Verify the package and service:

```bash
dpkg -s cri-dockerd
systemctl is-active cri-docker
systemctl is-enabled cri-docker
```

The service checks should return `active` and `enabled`.

## Next

Continue with [kubeadm, kubelet, and kubectl](kubeadm-kubelet-kubectl.md).
