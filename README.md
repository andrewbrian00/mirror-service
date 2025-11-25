# Mirror Service

## Local dev

1. Build image locally:

   docker build -t mirror-service:local .

2. Run:

   docker run -p 4004:4004 mirror-service:local

3. Test endpoint:

   curl "http://localhost:4004/api/mirror?word=fOoBar25"
   # -> { "transformed": "52RAbOoF" }

## Tests

Run locally:

pip install -r app/requirements.txt
pytest -q app/tests

## CI

- Add GitHub secrets: `REGISTRY_HOST`, `REGISTRY_USERNAME`, `REGISTRY_PASSWORD`.
- The `build-and-push` job only runs on `main` and only after tests succeed.

## Kubernetes deploy

- Configure `chart/mirror-service/values.yaml` to point to the image produced by CI.
- Example helm install in `k8s/local-k8s-deploy.sh`.

## Terraform

- Configure `terraform/variables.tf` values either via `terraform.tfvars` or `-var` CLI flags.
- Run `terraform init` and `terraform apply`.