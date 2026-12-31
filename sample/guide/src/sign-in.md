# Sign in and users

You sign in with the user name and password of an operating system user on the
controller's host.

{{#include snippets/who-can-sign-in.md}}

A refused sign in never says which rule failed. Repeated failures from one
address slow that address down.

## Add and remove a user

```sh
sudo usermod -aG libvirt <user>     # give access
sudo gpasswd -d <user> libvirt      # take it away
```

The group is checked at each sign in, so a change applies from the next one.

## Two-factor login

In the user menu at the bottom of the sidebar, choose **Preferences**, then
**Set up** under **Two-factor login**. Scan the QR code with an authenticator
app and enter the code it shows. Save the 10 recovery codes: they are shown
once, and each one signs in once in place of a code.

If a user loses both the app and the recovery codes, turn it off for them on
the controller's host:

```sh
sudo hypervisor-controller --config /etc/hypervisor/controller.toml reset-2fa <user>
```
