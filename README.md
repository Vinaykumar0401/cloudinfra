# Cloud infrastructure

Terraform configuration for the e-cart AWS development environment is in
[`Terraform/Environments/Dev`](./Terraform/Environments/Dev).

## What Dev creates

- A VPC with two public subnets, two private application subnets, and two
  private database subnets across two availability zones.
- An internet gateway and public routing, plus one NAT gateway for outbound
  access from both private application subnets. The database subnets do not
  get a route to the internet.
- An EKS cluster and an on-demand managed node group in the private application
  subnets. The default node type is `t3.medium`, with 2 desired nodes (1–4).
- IAM roles and policies for the EKS control plane and worker nodes.
- A private RDS for PostgreSQL instance in the two private database subnets.
  Its password is managed by AWS Secrets Manager, and its security group only
  allows PostgreSQL connections from the EKS cluster security group.

The NAT gateway and its Elastic IP incur ongoing AWS charges. A single NAT
gateway is used to limit Dev costs; private subnet traffic from the second
availability zone crosses zones to use it.

The Dev database defaults to a single-AZ `db.t4g.micro` instance to limit cost.
Set `db_multi_az = true` for a Multi-AZ standby, which costs more. Terraform
creates one initial database (default name `ecommerce`); it does not create the
separate `customer`, `product`, `orders`, `payment`, and `notification`
databases currently named in the service connection URLs.

## Prerequisites and values to configure

1. Use Terraform 1.10 or later and AWS credentials with permissions to create
   the listed VPC, EKS, IAM, NAT gateway, Elastic IP, RDS, and Secrets Manager
   resources.
2. Create the S3 state bucket `prod-e-cart-terraform-state` in `ap-southeast-2`
   before initializing Terraform. The bucket is a backend prerequisite; this
   configuration does not create it.
3. In `Terraform/Environments/Dev`, create `terraform.tfvars` and set:

   ```hcl
   cluster_version = "SUPPORTED_EKS_VERSION"
   cluster_endpoint_public_access_cidrs = ["YOUR_PUBLIC_IP/32"]
   ```

   Replace both example values. Use an EKS Kubernetes version currently
   supported by AWS and your public IP in CIDR notation. Do not use
   `0.0.0.0/0`.
4. If changing `aws_region`, update the S3 backend region in `provider.tf` and
   choose two availability zones that exist in that region.
5. Review the VPC CIDRs, node sizing, and database sizing in `variable.tf` and
   `main.tf` for your account, workload, and budget.

## Initialize and deploy

From `Terraform/Environments/Dev`:

```shell
terraform init
terraform validate
terraform plan
terraform apply
```

Review the plan before applying. To configure kubectl after creation, use:

```shell
aws eks update-kubeconfig --region ap-southeast-2 --name ecommerce-eks
```

Destroy the environment with `terraform destroy` when it is no longer needed;
this deletes the resources managed by this configuration.
