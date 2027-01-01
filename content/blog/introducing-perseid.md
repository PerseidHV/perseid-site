+++
title = "Introducing Perseid"
date = 2026-12-31
description = "Virtual machines and containers for the home lab, on the Linux you already run."
+++

Perseid manages KVM virtual machines and Docker or Podman containers from one
web interface, for home labs and small offices.

- **It installs on your own Linux.** Perseid is a few packages on a Linux
  server you set up, not an operating system you have to adopt. You keep upgrading the
  host yourself.
- **Machines stay standard.** Every virtual machine is a libvirt domain with
  qcow2 disks, so it moves to and from any other KVM host.
- **Hosts are loosely coupled.** One controller talks to a small agent on each
  host. There is no cluster file system and no quorum to keep, so the other
  hosts keep running while one is off.

The first release, 2027.1.0, is in preparation. The
[documentation](/docs/) shows how it installs and what it does.
