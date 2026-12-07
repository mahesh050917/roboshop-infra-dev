resource "aws_instance" "open_vpn" {
  ami           = local.ami_id
  instance_type = var.instance_type
  subnet_id = local.public_subnet_id
  vpc_security_group_ids = [ local.openvpn_sg_id ]
  associate_public_ip_address = true
  tags = merge(var.tags, {Name = "${var.project}-${var.environment}-openvpn"}, local.common_tags)
  user_data = file("vpn.sh")

}