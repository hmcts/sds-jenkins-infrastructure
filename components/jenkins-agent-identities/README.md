# Jenkins Agent Managed Identities

This component manages one Jenkins VM-agent managed identity per SDS environment, plus the RBAC required by the new agent templates.

## Roles assigned
- `Contributor` on the target environment subscription
- `Azure Kubernetes Service Cluster Admin Role` on the target environment subscription
- `Private DNS Zone Contributor` on the shared private DNS resource group
- `Cosmos DB Built-in Data Contributor` on the pipeline metrics account
- Membership of `DTS Directory Readers` for AzureAD lookups during Terraform runs
- `Resource Lock Operator` (custom role: read and delete locks only) on each resource group in `lock_operator_resource_group_names`, for pipelines that remove a resource lock before deploying (e.g. `pip-ss-stg-rg` and `pip-ss-prod-rg` for pip-shared-infrastructures). The locks are re-created by the [azure-resource-locks](https://github.com/hmcts/azure-resource-locks) automation.

`User Access Administrator` is intentionally not included so the impact can be tested separately.

## Environment tfvars
`environments/jenkins-agent-identities/` contains one tfvars file per SDS environment:
- `sbox`, `dev`, `stg`, `ithc`, `test`, `demo`, `ptlsbox`, `ptl`, `prod`

## Enable role assignment using Azure Role Based Access Control Administrator

In Azure, an RBAC Administrator is a role that governs what roles an identity can assign.

For example, you can grant an identity RBAC Administrator with Storage Account Contributor.

That means the identity can only grant that role specifically over any resources it is an RBAC Administrator of.

In the case of Jenkins, the identity used by the agents can grant Storage Account Contributor access to any resource it creates but it cannot grant Owner.

To define the roles Jenkins can assign, add its name to `rbac_admin_roles` in the tfvars file.

```
rbac_admin_roles = ["Storage Account Contributor", "Storage Blob Data Contributor"]
```

Note: the role definition name must be exact for this to work. If you don't enter a valid role, the pipeline will run until timing out as the role cannot be found rather than failing because the role doesn't exist.

## Warning
Because of the nature of the Azure API at the time of writing (September 2026), adding more roles to this list will delete the RBAC Administrator role from the identity before re-adding it with the new assignable roles.
