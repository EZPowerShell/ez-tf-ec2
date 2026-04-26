# ez-tf-ec2
Don't overcomplicate it! Do you want an EC2 instance as fast and easy as possible? Use this module and it will spin you up a secure EC2 instance in no time.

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
ssh -i ez-ec2-key.pem ec2-user@<public_ip>
```

> **Note:** The private key is stored in Terraform state. Use encrypted remote state (e.g. S3 + SSE) to keep it secure.
