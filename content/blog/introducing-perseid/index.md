+++
title = "Introducing Perseid HV"
date = 2027-01-01
description = "A free, open-source hypervisor that runs virtual machines and Docker Compose stacks side by side, on one server or many."

[extra]
image = "overview.png"
+++

Perseid HV is a new hypervisor for home labs, small offices and small businesses.
It runs virtual machines and Docker Compose stacks side by side, on one server
or many, and you manage all of it from one web interface. Perseid is free and
open source under the AGPL-3.0.

![The Overview page: health, running instances, CPU, memory and storage in use, and each host's uptime over the last 30 days](/blog/introducing-perseid/overview.png)

## Who it is for

Perseid is for people who run their own servers: the home labber with a rack in
the basement, the office that keeps its files and services in house, and the
small business that wants a few servers without a per-core license. Many of
them run Proxmox or VMware today.

## VMs and apps on the same footing

Most home labs now mix virtual machines with apps that ship as containers.
Elsewhere, those containers end up inside a VM or an LXC container set up just
to run Docker, managed with a second tool. In Perseid, a Stack is an Instance
just like a VM. Both sit on the same board, join the same networks and live in
the same pools. From a Stack's page you can edit its Compose file, follow its
logs, open a shell in a container and pull new images. Perseid works with
Docker or Podman, whichever the host has.

![The Instances board: apps and VMs grouped into pools, each with its host and state](/blog/introducing-perseid/instances.png)

![A Stack's Logs tab, following its web service](/blog/introducing-perseid/stack-logs.png)

## A Marketplace to start from

The Marketplace brings together third-party catalogs. The Runtipi App Store
adds more than 250 self-hosted apps, from password managers to media servers.
The official Ubuntu, Debian and Fedora cloud images become VM templates, set up
by cloud-init with your SSH keys. Each app lists what it needs from the host
before you install it, and Perseid warns you when an app asks for more access
than most.

![The Marketplace, with apps and VM templates sorted into categories](/blog/introducing-perseid/marketplace.png)

## It runs on your own Linux

Perseid installs as packages on Ubuntu 26.04 LTS. You keep your operating
system, your kernel and your update schedule. One controller talks to a small
agent on each host, and there is no quorum to keep. Shut a host down for a
week, or add another with a pairing code, and the rest carry on.

With several hosts you can share NFS or SMB storage between them, and a VM
whose disks are on shared storage moves to another host while it runs. ZFS
and LVM storage work too. Networks come from bridges, VLANs
and private subnets, with DHCP and DNS built in.

## The everyday work, built in

- **Backups** run on a schedule, as snapshots or incremental backups, and
  restore as a new VM or over the original.
- **Imports** bring in VMs from Proxmox or from an OVA package.
- **Alerts** go to email, Slack, Discord, Mattermost, Google Chat, PagerDuty,
  Prometheus Alertmanager or any webhook.
- **The API** covers everything the web interface does, with API keys for your
  scripts.
- **Sign-in** uses the Linux accounts on the controller's host, with optional
  two-factor login.

## An interface you can make your own

Pick one of nine color themes, let it follow your system's light and dark mode,
or choose your own colors and add your own CSS. Perseid's own code is written in
Rust, down to the web interface, which runs in your browser as WebAssembly.

## What comes next

Perseid 2027.1.0 will be the first release. Until then, the
[user guide](/docs/latest/guide/) shows how Perseid installs and what it does,
page by page, and the [API reference](/docs/latest/api/) lists every call.
