
resource "sakuracloud_internet" "switch_router" {
  name = "switch_router"

  netmask     = 28
  band_width  = 100
  enable_ipv6 = false

}