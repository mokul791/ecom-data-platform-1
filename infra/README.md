# Terraform Infra

- `globals/` contains provider/version constraints and shared locals/vars.
- `modules/` are reusable building blocks (buckets, datasets, SAs, etc.).
- `envs/{dev,stg,prod}` compose modules and set per-env values.
