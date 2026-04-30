# ez-tf-ec2
Don't overcomplicate it! Do you want an EC2 instance as fast and easy as possible? Use this module and it will spin you up a secure EC2 instance in no time.

## Operating System

The `os` variable controls which OS is launched. The module always pulls the **latest AMI** automatically. Default is Amazon Linux 2023.

| Value | OS | SSH User |
|---|---|---|
| `amazon-linux` (default) | Amazon Linux 2023 | `ec2-user` |
| `rhel` | Red Hat Enterprise Linux 9 | `ec2-user` |
| `ubuntu` | Ubuntu 24.04 LTS | `ubuntu` |

```hcl
module "ec2" {
  source    = "..."
  os        = "ubuntu"
  vpc_id    = "vpc-abc123"
  subnet_id = "subnet-abc123"
}
```

The correct SSH username is always available as an output:

```bash
ssh -i my-key.pem $(terraform output -raw ssh_user)@$(terraform output -raw public_ip)
```

## SSH Key Pair

The `key_name` variable is optional.

**Bring your own key** — pass the name of an existing EC2 key pair:

```hcl
module "ec2" {
  source    = "..."
  key_name  = "my-existing-key"
  vpc_id    = "vpc-abc123"
  subnet_id = "subnet-abc123"
}
```

**Auto-generated key** — omit `key_name` and the module creates a 4096-bit RSA key pair named `ez-ec2-key` for you. After `terraform apply`, retrieve the private key with:

```bash
terraform output -raw private_key_pem > ez-ec2-key.pem
chmod 600 ez-ec2-key.pem
ssh -i ez-ec2-key.pem $(terraform output -raw ssh_user)@$(terraform output -raw public_ip)
```

> **Note:** The private key is stored in Terraform state. Use encrypted remote state (e.g. S3 + SSE) to keep it secure.
