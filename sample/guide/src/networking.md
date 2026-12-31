# Connect Instances to your network

Every install starts with a Virtual network named NAT: Instances on it reach
the Internet through the host, on a private subnet. To put Instances on your
own LAN, so they get addresses from your router like any other machine, use a
Bridged network.

## Make a bridge

A Bridged network rides a bridge on each host. On a host with one network
card, the host's own address must move to the bridge first. Perseid does that
with **Create bridge**, on hosts that use ifupdown or netplan. For now it is an
API call; the button in **Networking** follows.

```sh
# What it would make:
curl -H "Authorization: Bearer $PERSEID_KEY" \
  "https://<controller>:8647/v1/hosts/<host id>/bridge?interface=ens18"
# Make it:
curl -X POST -H "Authorization: Bearer $PERSEID_KEY" -H "Content-Type: application/json" \
  -d '{"interface": "ens18", "network_name": "LAN", "network_default": true}' \
  "https://<controller>:8647/v1/hosts/<host id>/bridge"
```

- The bridge takes the card's MAC address and DHCP identity, so the host keeps
  its address.
- The host checks the bridge and waits for the controller to reach it again. If
  either fails within 2 minutes, it puts its old network settings back on its
  own.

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
