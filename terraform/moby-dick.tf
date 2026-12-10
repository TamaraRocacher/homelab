resource "proxmox_virtual_environment_vm" "moby-dick" {
  name        = "moby-dick"
  description = "Docker application host - Managed by Terraform"
  node_name   = var.proxmox_node_name

  started = true
  on_boot = true

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = proxmox_download_file.debian_13.id
    interface    = "scsi0"
    size         = 20
    discard      = "on"
  }

  boot_order = ["scsi0"]

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_account {
      username = "ansible"
      keys     = [trimspace(file(pathexpand("~/.ssh/palantir_ed25519.pub")))]
    }
  }

  operating_system {
    type = "l26"
  }

  agent {
    enabled = false
  }

  serial_device {}
}