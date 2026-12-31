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

The agent starts on `127.0.0.1:50051` and pairs itself with the controller on
the same host. The controller serves the web interface over HTTPS on port
`8647`, with a self-signed certificate it makes for itself.

## Sign in for the first time

Perseid has no user list of its own: you sign in with an operating system user
of the host, checked through PAM. The package adds no user, so give one access
first:

```sh
sudo usermod -aG libvirt <user>
```

{{#include snippets/who-can-sign-in.md}}

Open `https://<host address>:8647/`. The browser warns about the self-signed
certificate the first time; accept it for this address. You can upload your own
certificate later under **Settings**, **General**.

## Check the install

- `systemctl is-active hypervisor-agent hypervisor-controller hypervisor-helper.socket`
  prints `active` three times.
- You can sign in, and the **Hosts** page shows the host as connected.

## Optional: containers

Stacks need Docker or Podman, which Perseid does not install. Install one on
each host that should run Stacks. The agent finds it within about 90 seconds,
with no restart.

## Next

- [Connect Instances to your network](networking.md)
- [Add a second host](second-host.md)
