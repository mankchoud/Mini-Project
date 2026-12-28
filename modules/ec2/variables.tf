variable "vpc_security_group_ids" {
  description = "list of security group IDs to attach to the ec2 instance"
  type        = list(string)

}

variable "name" {
  description = "name of the ec2-instance"
  type        = string
  default     = "mini-project-ec2"

}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key (.pub) used for the EC2 key pair"
  type        = string


  # Check 1: the file must exist.
  # Placed first so a missing file shows this (clear) message first.
  # try() also covers the case where the path points to a folder, where fileexists() errors.

  validation {
    condition     = try(fileexists(pathexpand(var.ssh_public_key_path)), false)
    error_message = "Public key file not found. Create one with ssh-keygen -t ed25519 -f ~/.ssh/mini-project, then use its .pub file."
  }

  # Check 2: the content must be a PUBLIC key.
  # Public keys start with "ssh-" (ssh-ed25519, ssh-rsa); private keys start with "-----BEGIN".
  # We test the content, not the filename, because a file can be renamed.

  validation {
    condition     = try(startswith(trimspace(file(pathexpand(var.ssh_public_key_path))), "ssh-"), false)
    error_message = "This file is not an SSH public key (it must start with ssh-). Use the .pub file, never the private key."

  }

}

variable "instance_type" {
  type        = string
  description = "ec2 instance type"
  default     = "t3.micro"
}
