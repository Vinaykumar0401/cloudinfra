# Kubernetes manifests

The `base` directory contains the shared Deployments, Services, and gateway
Ingress. The `overlays/dev` and `overlays/prod` directories configure each
environment. RabbitMQ is deployed as a single-pod StatefulSet with a persistent
volume in both overlays.

## Before applying

1. Build and push the seven application images. Dev uses the `latest` tag;
   replace `REPLACE_WITH_RELEASE_TAG` in the Prod overlay with the exact image
   tag published by your release pipeline.
2. Replace the RDS endpoint placeholders in each overlay's `configmap.yaml`.
   The URLs use separate `customer`, `product`, `orders`, `payment`, and
   `notification` databases. The current Terraform DB module creates only
   `ecommerce`; create the service databases before deploying these apps.
3. Create `app-db-credentials` in each namespace with `username` and `password`
   keys, and `rabbitmq-credentials` with the same keys. Source these values
   securely; do not commit Kubernetes Secret manifests or real credentials.
4. Install the AWS Load Balancer Controller and grant it the required IAM
   permissions before applying the Ingress. The Dev ALB uses HTTP. In Prod,
   replace `ecommerce.example.com` and the ACM certificate ARN in
   `overlays/prod/patches/ingress.yaml`.
5. Install the AWS EBS CSI driver before using the RabbitMQ PVC. The
   `rabbitmq-gp3` StorageClass dynamically provisions its volume. The included
   RabbitMQ configuration has one replica and is a starter setup, not a
   highly available production cluster.
6. Prod sets Hibernate DDL mode to `validate`; apply database migrations before
   starting the services. Dev uses `update` for development convenience.

Apply one environment at a time:

```powershell
kubectl apply -k cloudinfra/k8s/overlays/dev
kubectl apply -k cloudinfra/k8s/overlays/prod
```

The gateway Ingress health check currently accepts HTTP 200–499 because the
gateway does not expose a dedicated health endpoint in its current project
configuration. Add a health endpoint and narrow the ALB success codes before
production use.
