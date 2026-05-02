output "ec2_public_ip" {

  value = aws_instance.ec2.public_ip

}

output "ebs_volume_id" {

  value = aws_ebs_volume.ebs.id

}