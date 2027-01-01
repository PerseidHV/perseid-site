+++
title = "Perseid HV"

[extra]
tagline = "The modern hypervisor for virtual machines and apps."
lede = "Run both side by side, on one server or many, from a single pane of glass. Free and open source, on the Linux you already run."

[[extra.showcase]]
title = "Your whole lab on one screen"
text = "See at a glance what is running, what needs your attention and how much room is left, across every host."
image = "screens/overview.png"
alt = "The Overview page: health, running instances, CPU, memory and storage in use, the hosts with 30 days of uptime, a chart of the last hour."

[[extra.showcase]]
title = "VMs and apps, side by side"
text = "Virtual machines and Docker Compose stacks sit on the same board, join the same networks and get the same backups. No LXC container just to run Docker, and no Portainer on the side."
image = "screens/instances.png"
alt = "The Instances board: virtual machines and a Docker stack grouped into pools, each showing its host and state."

[[extra.showcase]]
title = "Hundreds of apps, one click away"
text = "The Marketplace brings together third-party catalogs, such as the Runtipi app store and the official Ubuntu, Debian and Fedora cloud images. Install a password manager, a media server or a fresh VM in a click. Perseid warns you when an app asks for more access than it should."
image = "screens/marketplace.png"
alt = "The Marketplace: 270 apps in categories such as utilities, media and security, each with an Install button."

[[extra.showcase]]
title = "Know what every VM is doing"
text = "Live CPU, memory, network and disk charts for every VM, with a month of uptime at a glance. Spot the noisy neighbor before it slows everything else down."
image = "screens/vm-detail.png"
alt = "A VM's Summary tab in a dark theme: its status, a 30-day availability strip, and live CPU, memory, network and disk charts."

[[extra.showcase]]
title = "Compose stacks, first class"
text = "Paste your own Compose file, or install an app from the Marketplace. Follow its logs, open a shell in a container and pull new images, right next to your VMs."
image = "screens/stack-logs.png"
alt = "A Compose stack's Logs tab, following the output of its web service."

[[extra.showcase]]
title = "Networking you can see"
text = "Bridges, VLANs, NAT and private networks, each host's network cards and what they carry, all in one place. Containers join the same networks as your VMs. Private networks that span hosts, over VXLAN, are on the way."
image = "screens/networking.png"
alt = "The Networking page: a bridged LAN, a VLAN for IoT devices and a NAT network, above the host's bridges and network cards."

[[extra.showcase]]
title = "Make it yours"
text = "Pick one of nine color themes, let it follow your system's light and dark mode, or choose your own colors. Want more? Layer your own CSS on top."
image = "screens/themes.png"
alt = "The color theme picker in the light Catppuccin theme: nine themes, several with Light, Dark and Auto, and a Custom theme."
+++

<section class="compare">

## Coming from Proxmox?

<div class="features">

### No subscription required

Perseid is free and open source under the AGPL. There is no enterprise tier,
and no subscription warning every time you sign in.

### Docker or Podman, your choice

Run your containers on Docker or Podman. Deploy your own Compose stacks, or
install apps from the Marketplace in one click, with no Docker-inside-LXC
workarounds.

### Hosts that come and go

Each host runs a small agent. Shut one down for a week, or add another with
a pairing code, and the rest carry on: there is no quorum to keep happy.

### Your OS, your kernel

Perseid installs as packages on a Linux server you set up yourself. You choose
the kernel and when to update.

### Bring your VMs with you

Import VMs from Proxmox or from OVA packages, or start from common cloud
images. For a Proxmox VM, Perseid shows what it changed before the first
boot.

### A UI you can make your own

A modern web interface that is fully themeable: pick from a selection of color
themes with automatic light and dark mode, or layer your own CSS on top.

</div>

</section>

## And everything else you expect

<div class="features">

### Hardware passthrough

Give a VM a GPU, a disk controller or a USB device of the host.

### Live migration

Move a running VM between hosts with shared storage, or empty a host before
maintenance.

### Backups that run themselves

Schedule snapshots and incremental backups, and restore a VM as a new machine
or over the original.

### Local disks or shared storage

Use the drives in each host, or NFS, SMB, ZFS and LVM shared between hosts.

### Ready-made OS templates

Start a VM from an Ubuntu, Debian or Fedora cloud image, set up by cloud-init.
Clone your own templates, full or linked.

### Alerts where you look

Send events to a webhook, Slack, Discord, Mattermost, email, Alertmanager or
PagerDuty.

### An API for everything

Everything the UI does goes through a documented REST API, with API keys for
your scripts and integrations.

</div>

<section class="matrix">

## How Perseid HV compares

<div class="matrix">
<table>
<thead><tr><th scope="col">Feature</th><th scope="col">Perseid HV</th><th scope="col">Proxmox VE</th><th scope="col">XCP-ng</th><th scope="col">Incus</th><th scope="col">VMware vSphere</th></tr></thead>
<tbody>
<tr><th scope="row">Free and open source</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
<tr><th scope="row">Virtual machines</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Docker containers, built in</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Tech preview</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="part">Early support</span></td><td><span class="part">Via Kubernetes</span></td></tr>
<tr><th scope="row">Compose stacks from the UI</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
<tr><th scope="row">One-click app catalog</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
<tr><th scope="row">Installs on your own Linux</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Debian only</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
<tr><th scope="row">Several hosts, one UI</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Hosts leave without quorum</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Live migration</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Scheduled backups</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Snapshots only</span></td><td><span class="part">Third-party</span></td></tr>
<tr><th scope="row">Incremental backups</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Separate product</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Manual</span></td><td><span class="part">Third-party</span></td></tr>
<tr><th scope="row">GPU, PCI and USB passthrough</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">VLANs</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Automation API</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Alerts to Slack, Discord, PagerDuty and more</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="part">Email, Gotify, webhook</span></td><td><span class="part">Email, Slack, webhook</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="part">Email, SNMP</span></td></tr>
<tr><th scope="row">Dark mode</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="yes" aria-label="Yes">✓</span></td></tr>
<tr><th scope="row">Color themes</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
<tr><th scope="row">Custom colors and CSS</th><td><span class="yes" aria-label="Yes">✓</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td><td><span class="no" aria-label="No">✗</span></td></tr>
</tbody>
</table>
</div>

<p class="matrix-note">Checked against each vendor's documentation in December 2026: Proxmox VE 9.3, XCP-ng 8.3 with Xen Orchestra built from source, Incus with its web UI, and VMware vSphere with vCenter. Proxmox VE takes incremental backups with Proxmox Backup Server, a separate free product.</p>

</section>

<section class="rust">

## Built in Rust, top to bottom

</section>
