# Import from Proxmox

Perseid never connects to Proxmox. You bring the virtual machine's config file
and each data disk as a qcow2 file, and Perseid builds a Draft from them that
you review before its first start.

## 1. Export from Proxmox

1. Shut the machine down in Proxmox.
2. Copy its config, `/etc/pve/qemu-server/<vmid>.conf`, off the host.
3. Convert each data disk to qcow2, named after its volume. The config names
   each volume, for example `scsi0: pool:vm-110-disk-0,size=20G`, and
   `pvesm path pool:vm-110-disk-0` prints where it is:

   ```sh
   qemu-img convert -p -f raw -O qcow2 <source> vm-110-disk-0.qcow2
   ```

Leave out the EFI disk, the TPM state and the cloud-init drive: they are not
data disks. A vzdump `.vma` backup is not supported.

## 2. Upload the disks

On the **Storage** page, open a Storage that holds VM disks, then **Browse
files**, **Upload disk image**. Keep the volume name and choose **Keep as
Volume**. Upload the next disk once the first one's conversion says Done.

## 3. Import

Choose **Import** on the **Instances** page. Pick the host and the Storage that
holds the uploaded disks, give the `.conf` file, and a name. Each disk in the
config is matched to an uploaded one by name, confirmed by size.

## 4. Review the Draft

The result lists what was **changed** (for example an IDE disk became SATA),
what was **not carried over** (such as PCI passthrough, USB devices and
snapshots), and each disk that was matched or not found. Before you start the
Draft:

- Give each network card a network: the import leaves them unconnected.
- Attach an ISO to any CD/DVD drive that had one.
- Add any disk that was not found.

> [!WARNING]
> A UEFI guest arrives without its saved EFI variables, so it must boot from
> the fallback boot path.
