+++
title = "Perseid"

[extra]
tagline = "Your instances, in one place."

[[extra.showcase]]
title = "Virtual machines and containers, side by side"
text = "KVM virtual machines and Docker or Podman Stacks are both Instances: one board, grouped by pool, host or type, with the same start, stop and backup for each."
image = "screens/instances.png"
alt = "The Instances board: virtual machines and an App grouped into pools, each card with its host, state and size."

[[extra.showcase]]
title = "Use the storage you already have"
text = "A folder, an NFS or CIFS share, a ZFS dataset or an LVM volume group. Choose what each Storage may hold, set a quota for each host, and browse its files."
image = "screens/storage.png"
alt = "The Storage page: capacity totals, a usage bar by content type, and a quota for each host."

[[extra.showcase]]
title = "Backups and snapshots on a schedule"
text = "Schedules take snapshots or backups, live or with the machine stopped, and keep as many as you say. Restore as a new Instance or over the original."
image = "screens/backups.png"
alt = "The Schedules tab of Settings: an hourly snapshot schedule, a nightly backup schedule, and the last backup run with its restore buttons."

[[extra.showcase]]
title = "Consoles in the browser"
text = "VNC and SPICE with a shared clipboard, the serial console, a shell in any container and a shell on the host, all in the browser."
image = "screens/stack-shell.png"
alt = "A Stack's Shell tab: a terminal connected to a container."
+++

### Standard KVM machines

Machines are libvirt domains with qcow2 disks, so they move to and from any
other KVM host.

### Runs on Ubuntu and Debian

Perseid is a few packages on your own Ubuntu or Debian host, not an appliance
operating system. You upgrade the host the way you always have.

### Loosely coupled hosts

One controller and a small agent on each host. Pair a host with a one-time
code, and switch one off for weeks while the others keep running.

### Templates and cloud-init

Make Instances from templates with full or linked clones, and set the size,
network and SSH keys as you go. Ubuntu, Debian and Fedora cloud images are in
the Marketplace.

### Import

Import disk images, and virtual machines from Proxmox: Perseid reads the
machine's config and shows what it changed and what it left out.

### Networking

Put Instances on your LAN, with or without a VLAN tag, or on a private network
with Perseid's own DHCP and DNS. Limit a network card's rate or filter its
traffic.

### Monitoring and alerts

Live charts for the last hour, 30 days of availability for every Instance and
host, and events sent to a webhook, chat, email, Alertmanager or PagerDuty.
Prometheus can scrape the controller.

### Themes

Built-in themes, your own colors, and a stylesheet of your own on top.

### Sign-in and API keys

Sign in as a user of the host, add an authenticator app for two-factor login,
and give programs API keys of their own. The web interface is served over
HTTPS.
