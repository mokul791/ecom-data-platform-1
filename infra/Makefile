ENV ?= dev
DIR = envs/$(ENV)

init:
	cd $(DIR) && terraform init

plan:
	cd $(DIR) && terraform plan

apply:
	cd $(DIR) && terraform apply -auto-approve

destroy:
	cd $(DIR) && terraform destroy -auto-approve

fmt:
	terraform fmt -recursive

validate:
	terraform validate
