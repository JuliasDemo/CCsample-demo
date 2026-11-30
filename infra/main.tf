terraform { required_version = ">= 1.5" }

variable "release" { default = "dev" }

resource "local_file" "app_config" {
  filename = "${path.module}/out/app-config.json"
  content  = jsonencode({ release = var.release, replicas = 4 })
}

resource "null_resource" "deploy_marker" {
  triggers = { release = var.release }
}

resource "local_file" "feature_flags" {
  filename = "${path.module}/out/feature-flags.json"
  content  = jsonencode({ new_checkout = true })
}
