# Connect Instances to your network

Every install starts with a Virtual network named NAT: Instances on it reach
the Internet through the host, on a private subnet. To put Instances on your
own LAN, so they get addresses from your router like any other machine, use a
Bridged network.

## Make a bridge

A Bridged network uses a bridge on each host. On a host with one network card,
the host's own address must move to the bridge first. Perseid's **Create
bridge** does this on hosts that use ifupdown or netplan. It keeps the host's
address, and if the host cannot reach the controller afterwards, it puts the
old settings back on its own within 2 minutes.

For now, Create bridge is an API call (see the [API reference](../api/index.html));
the button in **Networking** follows.

> [!WARNING]
> Create bridge refuses hosts managed by NetworkManager, and DHCP setups whose
> identity it cannot keep. Make the bridge by hand there, from the host's
> console rather than over SSH.

A bridge that already exists on the host, with a physical Ethernet port, shows
up in **Networking** on its own. Perseid never edits or deletes a bridge it did
not make, so it cannot cut a host off its own network.

## Add the network

1. Open **Networking**, then **Add network**.
2. Choose **Bridged**, with or without a VLAN tag, and set it up on each host
   with the card it should use.
3. Choose the network for an Instance's network card. When the Instance
   starts, it asks your network for an address.
