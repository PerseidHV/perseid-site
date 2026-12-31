A user can sign in when all of these hold:

- The password is right.
- The user is in the `libvirt` group.
- The user's shell is in `/etc/shells`, so `nologin` and `false` do not count.
- The user is not `root`.
