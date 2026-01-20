# AgentCore Runtime Deployer (Template)

Config-driven CI/CD template for **AgentCore runtime / agent deployments** with:

- ✅ Config-driven deployments (YAML)
- ✅ Environment promotion: **dev → test → prod** (build once, promote same artifact)
- ✅ Least-privilege IAM templates (CloudFormation)
- ✅ GitHub Actions pipelines (OIDC recommended)
- ✅ Observability hooks scaffolding (logs/traces/metrics)

> Repo idea for Raja Ramesh Chindu: `agentcore-runtime-deployer`

---

## 1) Repository Layout

```
agentcore-runtime-deployer/
├─ configs/                 # env-specific config
├─ agent/                   # agent application source
├─ infra/                   # CloudFormation + policy assets
├─ scripts/                 # packaging / deploy automation
└─ .github/workflows/       # CI/CD pipelines
```

---

## 2) Quick Start

### Prerequisites
- AWS account(s) for dev/test/prod
- GitHub Actions configured
- Recommended: GitHub Actions → AWS via **OIDC** (no long-lived keys)

### Validate configs

```bash
python3 scripts/validate_config.py configs/dev
```

### Package agent artifact

```bash
bash scripts/package_agent.sh configs/dev
```

### Deploy to dev

```bash
bash scripts/deploy_agent.sh configs/dev
```

### Promote dev → test

```bash
bash scripts/promote.sh dev test
```

---

## 3) Promotion Model

- Build creates an **immutable artifact** (zip) with content hash
- Deploy dev automatically
- Promote to test/prod by reusing the **same artifact id**

Artifact tracking (example):
- S3: `s3://<artifact-bucket>/artifacts/<artifact_id>.zip`
- DynamoDB (optional): store artifact metadata & deployment history

---

## 4) Least Privilege IAM (default)

Templates:
- `infra/cfn/iam-least-priv.yaml`
- `infra/cfn/observability.yaml`
- `infra/cfn/agentcore-runtime.yaml`

Defaults:
- deny destructive actions (S3 delete etc.) unless explicitly allowed
- scope logs to env log group
- scope secrets to env prefix

---

## 5) GitHub Workflows

- `ci.yml`: lint/test/config validation
- `deploy-dev.yml`: deploy dev on merge to main
- `promote-test.yml`: manual promotion to test
- `promote-prod.yml`: manual promotion to prod

---

## 6) Notes

This is a **template scaffold**. Wire actual AgentCore CLI / API calls inside `scripts/deploy_agent.sh` where indicated.

---

## License
MIT

---

## Repo layout

```
agentcore-runtime-deployer/
├─ configs/               # per-environment YAML
├─ agent/                 # sample agent implementation
├─ infra/cfn/             # IAM + runtime infra templates
├─ scripts/               # validate/package/deploy/promote
└─ .github/workflows/     # CI/CD pipelines
```

---

## Quick start

### 1) Create an artifact (zip)

```bash
cd agentcore-runtime-deployer
bash scripts/package_agent.sh
```

This creates an immutable artifact in `dist/`.

### 2) Validate config

```bash
python3 scripts/validate_config.py configs/dev/agent.yaml configs/dev/env.yaml
```

### 3) Deploy to dev

```bash
bash scripts/deploy_agent.sh dev
```

### 4) Promote to test/prod

```bash
bash scripts/promote.sh dev test
bash scripts/promote.sh test prod
```

---

## Configuration

- `configs/<env>/agent.yaml` = agent behavior (model/tools/entrypoint)
- `configs/<env>/env.yaml`   = deployment target (account/region/buckets/log groups)

Promotion best-practice: keep **agent.yaml identical across environments**, vary only env.yaml.

---

## Security / IAM

CloudFormation templates in `infra/cfn/` include:

- `iam-least-priv.yaml` — minimum permissions for runtime and deployer roles
- `observability.yaml` — CloudWatch log groups + optional OTEL plumbing
- `agentcore-runtime.yaml` — placeholder stack for runtime deployment resources

---

## Notes

This template is designed for platform teams. Replace placeholder resources with your org's AgentCore APIs and conventions.
