# Upgrade

Upgrade both packages together, the way you installed them:

```sh
sudo apt update && sudo apt upgrade
```

Or upgrade from the browser, in **Settings**, **Updates**: it lists the
updates each host offers, Perseid's own packages included, and installs them. The page waits while the agent and the
controller restart, and shows the result. When an update needs a reboot, it
says so and offers **Reboot now** or **Later**.

> [!WARNING]
> Nothing rolls back on its own, and downgrades are not supported. Keep the
> package files of the release you upgrade from.
