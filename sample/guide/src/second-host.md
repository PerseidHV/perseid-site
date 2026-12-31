# Add a second host

Install only the `hypervisor-agent` package on the new machine. It waits to be
paired.

The install makes a pairing code. Read it on the new host:

```sh
sudo cat /var/lib/hypervisor/pairing-code
```

Then, on the **Hosts** page, choose **Add host** and give the new host's
address with port `50051` and the code. The controller checks that the machine
at that address holds the code, and refuses a typo or the wrong machine. The
two hosts' clocks must be within 5 minutes of each other.

Once paired, the agent takes commands only from your controller, and the new
host can run Instances.

An NFS Storage can be shared by several hosts: tick them when you add it.
