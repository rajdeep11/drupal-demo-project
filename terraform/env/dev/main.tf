data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

module "security_group" {
  source = "../../modules/security-group"

  name_prefix      = "${var.project_name}-${var.environment_tag}"
  vpc_id           = var.vpc_id
  ssh_allowed_cidr = "${trimspace(data.http.my_ip.response_body)}/32"
}

module "ec2_instance" {
  source = "../../modules/ec2-instance"

  instance_name     = "${var.project_name}-${var.environment_tag}"
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  security_group_id = module.security_group.security_group_id
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../../../ansible/inventory/dev/hosts.ini"

  content = templatefile("${path.module}/templates/inventory.tpl", {
    ec2_public_ip = module.ec2_instance.public_ip
  })
}