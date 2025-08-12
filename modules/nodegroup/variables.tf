variable "cluster_name" { type = string }
variable "cluster_endpoint" { type = string }
variable "cluster_ca_data" { type = string }
variable "node_role_arn" { type = string }
variable "subnet_ids" { type = list(string) }
