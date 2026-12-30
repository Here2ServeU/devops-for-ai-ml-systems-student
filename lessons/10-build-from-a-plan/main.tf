terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "towns" {
  type    = set(string)
  default = ["river", "hill"]
}

resource "local_file" "sign" {
  for_each = var.towns
  filename = "${path.module}/towns/${each.key}.txt"
  content  = "The ${each.key} bakery opens at 8.\n"
}
