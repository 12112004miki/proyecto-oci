# outputs.tf
output "instance_public_ip" {
  description = "IP pública de la instancia"
  value       = oci_core_instance.app_server.public_ip
}

output "instance_private_ip" {
  description = "IP privada de la instancia"
  value       = oci_core_instance.app_server.private_ip
}

output "instance_id" {
  description = "OCID de la instancia"
  value       = oci_core_instance.app_server.id
}

output "vcn_id" {
  description = "OCID de la VCN"
  value       = oci_core_virtual_network.main_vcn.id
}