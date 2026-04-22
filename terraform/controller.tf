resource "sakuracloud_server" "controller_node" {
  count  = 1
  name   = "controller-${count.index}"
  disks  = [sakuracloud_disk.controller[count.index].id]
  core   = 4
  memory = 4

  network_interface {
    upstream = sakuracloud_internet.switch_router.switch_id
  }
  disk_edit_parameter {
    hostname        = "controller-${count.index}"
    password        = "passwordpassword"
    disable_pw_auth = true

    ssh_keys = [trimspace(file("~/.ssh/sakura.pub"))]
    ip_address = sakuracloud_internet.switch_router.ip_addresses[count.index]
    gateway    = sakuracloud_internet.switch_router.gateway
    netmask    = sakuracloud_internet.switch_router.netmask
  }
}

resource "sakuracloud_disk" "controller" {
  count             = 1
  name              = "controller-${count.index}"
  source_archive_id = data.sakuracloud_archive.ubuntu.id
  lifecycle {
    ignore_changes = [source_archive_id]
  }
}
