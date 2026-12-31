# Introduction

Perseid runs virtual machines and containers on the Linux hosts you already
have, and manages them from one web interface.

> [!NOTE]
> This guide is a preview, written before the first release. Details may change
> before 2027.1.0 ships.

## How it fits together

- The **controller** holds all configuration, serves the web interface and the
  API, and sends commands to the agents. You run one.
- An **agent** runs on each **host** and carries out the controller's commands
  there. It knows nothing about the rest of the cluster.
- An **Instance** is one workload: a KVM virtual machine, or a **Stack** of
  containers described by a compose file and run by Docker or Podman.
- A **Network** is what an Instance's network card joins: your own LAN
  (Bridged), or a private subnet with Perseid's gateway, DHCP and DNS (Virtual).
- A **Storage** is where disks and ISO images are kept: a folder, an NFS or CIFS
  share, a ZFS dataset or an LVM volume group.

The controller dials each agent over mutual TLS; agents never dial back. Each
host keeps working when another one is down, and you can switch a host off for
weeks without upsetting the rest.

Virtual machines are standard libvirt domains with qcow2 disks, so they move to
and from any other KVM host.
