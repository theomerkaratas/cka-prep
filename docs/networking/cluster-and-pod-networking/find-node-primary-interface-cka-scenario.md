# Find a Node's Primary Interface

## Exam Task

Find the IP address and subnet prefix assigned to the primary interface of `node01`.

## Answer

Connect to the node:

```bash
ssh node01
```

Find the interface used by the default route:

```bash
ip route show default
```

For example:

```text
default via 192.168.1.1 dev eth0 proto dhcp metric 100
```

Here, `eth0` is the primary interface. Inspect its address:

```bash
ip address show eth0
```

Example output:

```text
inet 192.168.1.10/24 brd 192.168.1.255 scope global eth0
```

The IP address is `192.168.1.10` and the subnet prefix is `/24`.
