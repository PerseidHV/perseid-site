# Install

Perseid is two packages: `hypervisor-controller` and `hypervisor-agent`. Install
both on the first host. Every other host needs only the agent.

Supported systems: Ubuntu 26.04 LTS and Debian 13, on amd64. Installing the
packages never changes the host's network.

## Install the packages

> [!NOTE]
> The address of the apt repository is published with the first release.

Add the Perseid apt repository, then install both packages together. They pull
in libvirt and QEMU:

```sh
sudo apt update
sudo apt install hypervisor-agent hypervisor-controller
```

The agent pairs itself with the controller on the same host. The controller
serves the web interface over HTTPS on port `8647`, with a self-signed
certificate.

## Sign in for the first time

Perseid has no user list of its own: you sign in with an operating system user
of the host. Give one access first:

```sh
sudo usermod -aG libvirt <user>
```

{{#include snippets/who-can-sign-in.md}}

Open `https://<host address>:8647/`. The browser warns about the self-signed
certificate the first time; accept it for this address. You can upload your own
certificate later under **Settings**, **General**.

Once you are in, the **Hosts** page shows the host as connected.

## Optional: containers

Stacks need Docker or Podman, which Perseid does not install. Install one on
each host that should run Stacks; Perseid finds it within a couple of minutes.

## Next

- [Connect Instances to your network](networking.md)
- [Add a second host](second-host.md)
