# variables.tf
variable "tenancy_ocid" {
  description = "OCID de tu tenancy"
  type        = string
  default     = "ocid1.tenancy.oc1..aaaaaaaa2clds7cdhok5iebkxzglidnsmypxlq3oe2d3y4fmsoocwoe3itcq"
}

variable "user_ocid" {
  description = "OCID de tu usuario"
  type        = string
  default     = "ocid1.user.oc1..aaaaaaaaxriw56dqa4ejuwasve46zyqj5slwri5b5erfx6vuchh76omujprq"
}

variable "private_key_path" {
  description = "Ruta a tu llave privada OCI"
  type        = string
  default     = "./oci_private_key.pem"  # Cambiado para GitHub Actions
}

variable "fingerprint" {
  description = "Fingerprint de la llave API"
  type        = string
  default     = "d7:ef:52:b3:29:b3:b3:26:1a:95:97:4e:a3:f3:7e:aa"
}

variable "region" {
  description = "Región de OCI"
  type        = string
  default     = "sa-saopaulo-1"
}

variable "compartment_id" {
  description = "OCID del compartment"
  type        = string
  default     = "ocid1.tenancy.oc1..aaaaaaaa2clds7cdhok5iebkxzglidnsmypxlq3oe2d3y4fmsoocwoe3itcq"  # Mismo que tenancy por ahora
}

variable "ssh_public_key" {
  description = "Llave pública SSH"
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKEXYXJGvHQb18cSLtJOaUneKRhN7HC+HCweja5pRAkE dsm3005782@est.univalle.edu"
}