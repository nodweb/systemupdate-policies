# systemupdate-policies

Minimal policy repository for OPAL/OPA used by SystemUpdate-Web.

This repo is designed to be watched by OPAL (see SystemUpdate-Web docker-compose.yml).
Policies are written in Rego and evaluated by OPA at the decision path:

- data.systemupdate.allow (boolean)

## Layout

```
policies/
  policy.rego         # core allow/deny logic
  commands.rego       # command-specific helpers (optional)

data/
  roles.json          # example role mapping
  tenants.json        # example tenant config

tests/
  unit/
    policy_test.rego  # unit tests for allow/deny behavior
```

## Local testing

- Install OPA: https://www.openpolicyagent.org/docs/latest/#running-opa
- Run unit tests:

```bash
opa fmt -c policies
opa test -v policies tests
```

## CI

A GitHub Actions workflow is included in `.github/workflows/policy-ci.yml` to run on PRs and pushes.

## OPAL

Configure OPAL server with environment variables (in SystemUpdate-Web):

- OPAL_POLICY_REPO_URL=https://github.com/nodweb/systemupdate-policies.git
- OPAL_POLICY_REPO_BRANCH=main
- OPAL_POLICY_REPO_PATH=/
- OPAL_POLICY_REPO_POLLING_INTERVAL=30

OPAL will publish bundles to OPA; services call OPA at `data.systemupdate.allow`.
