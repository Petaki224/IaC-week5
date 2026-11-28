terraform {
  required_version = ">= 1.6"

  # state buiten de werkmap van de runner
  backend "local" {
    path = "/home/evius/terraform-state/iac-week5.tfstate"
  }

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.124"
    }
  }
}

provider "proxmox" {
  endpoint  = var.pm_endpoint
  api_token = var.pm_api_token
  insecure  = true # proxmox heeft een eigen certificaat

  # cloud-init snippets gaan via ssh, dat kan niet via de api
  ssh {
    username    = "root"
    private_key = file(pathexpand(var.pm_ssh_private_key_file))
  }
}
