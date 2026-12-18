# KubeDrill Lab

Reading is not enough for the CKA: the exam is performance-based, so you have to type the commands under time pressure. **KubeDrill** is the hands-on lab that goes with this guide. It runs on your own machine, and every task is checked automatically.

!!! tip "Get it"
    Use the **kubedrill** button in the top bar to download the installer, then follow [Install](#install) below.

## What you get

- **A real cluster and a web terminal.** Each task starts in a fresh Kubernetes cluster, so you can break things and nothing is shared between tasks.
- **Automatic checks.** Every scenario has a task, a hint and a full solution. Press check and you see which requirements pass and which fail.
- **CKA scenarios** for the topics in this guide: etcd, kubeadm, certificates, RBAC, scheduling, storage, networking, Helm, Kustomize and more.
- **CKA exam simulators.** Twelve exams with 17 tasks each, on one screen, with a timer.
- **Other exams too:** CKAD and SC104 (Developing Helm Charts) scenarios, and multiple-choice practice for KCNA, PCA, CNPA and KCSA, with a timed KCSA exam simulator.
- **Accounts.** Sign up to keep your progress between sessions.

## How to use it with this guide

1. Read a topic here, for example [Network Policies](../security/workload-and-platform-security/network-policies.md).
2. Open the lab and practice the matching scenarios until you can solve them without looking at the solution.
3. Close to the exam, do the simulators under the timer and review the tasks you missed.

## Install

You only need **Docker** (Docker Desktop on macOS, Docker Engine on Linux). The first start downloads about 1 GB.

1. Click the **kubedrill** button in the top bar. It downloads `install-kubedrill.sh`.
2. Make sure Docker is running, then run this in a terminal:

    ```bash
    bash ~/Downloads/install-kubedrill.sh
    ```

3. When it says the lab is ready, open [http://localhost:8080](http://localhost:8080).

The installer saves the lab files in `~/.kubedrill`. It runs the lab as Docker containers, and one of them is privileged because it runs Kubernetes inside Docker.

### Everyday commands

```bash
bash ~/.kubedrill/stop.sh      # stop it, your cluster and accounts are kept
bash ~/.kubedrill/start.sh     # start it again
bash ~/.kubedrill/update.sh    # get the latest version and restart
bash ~/.kubedrill/start.sh status
bash ~/.kubedrill/start.sh logs
bash ~/.kubedrill/start.sh destroy   # remove everything, including your accounts
```

Another port: `LAB_PORT=9000 bash ~/.kubedrill/start.sh`.

### Without the installer

If you prefer, clone the repository and use Docker Compose:

```bash
git clone https://github.com/theomerkaratas/kubedrill.git
cd kubedrill
docker compose up -d
```

The source, the scenarios and how to add your own are in the [kubedrill repository](https://github.com/theomerkaratas/kubedrill).
