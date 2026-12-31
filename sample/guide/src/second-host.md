# Add a second host

Install only the `hypervisor-agent` package on the new machine. With no
controller on it, the agent listens on port `50051` and waits to be paired.

The install makes a pairing code. Read it on the new host:

```sh
sudo cat /var/lib/hypervisor/pairing-code
```

Then, on the **Hosts** page, choose **Add host** and give the new host's
address with port `50051` and the code. The controller checks that the machine
at that address holds the code, so a typo or the wrong machine is refused with
the reason. The two hosts' clocks must be within 5 minutes of each other.

Once paired, the code is gone and the agent talks only to your controller. The
new host appears in the **Host** choice of the create and import dialogs.

An NFS Storage can be shared by several hosts: tick them when you add it.
