output "kke_instance_names" {
  value = [
    for instance in aws_instance.kke_ec2 :
    instance.tags["Name"]
  ]
}
