---
name: dokploy-deploy
description: This skill should be used when preparing a project for deployment to Dokploy on DigitalOcean. Triggers include requests to "deploy to DO", "настрой деплой в докплой", "prepare for dokploy", "add CI/CD for dokploy", "подключи проект к докплой", or any request to set up Docker + GitHub Actions for automatic deployment to an existing Dokploy instance. The skill covers Dockerfile creation, GitHub Actions workflow setup, and provides step-by-step Dokploy configuration instructions including MongoDB connection settings if needed.
---

# Dokploy Deploy Skill

This skill helps prepare projects for deployment to an existing Dokploy instance on DigitalOcean.

## Scope

This skill handles **project preparation only**, not initial Dokploy setup:
- Creating optimized Dockerfiles for the project
- Setting up GitHub Actions CI/CD workflow
- Providing step-by-step Dokploy configuration instructions
- Configuring MongoDB connection (if project uses MongoDB)

## Server Configuration

The target Dokploy server has the following configuration:

| Parameter | Value |
|-----------|-------|
| Dokploy Panel | https://do.smargelov.com |
| SSH Alias | `ssh do` |
| GitHub Username | smargelov |
| MongoDB Internal Host | infrastructure-mongodb-a02ma6 |
| MongoDB Port | 27017 |
| MongoDB User | smadmin |
| Mongo Express | https://mongo.smargelov.com |

## Workflow

### Step 1: Analyze Project

Before creating files, analyze the project to determine:

1. **Project type**: Node.js, NestJS, Nuxt.js, Vue.js, Python, etc.
2. **Package manager**: npm, yarn, pnpm
3. **Build output**: dist/, .output/, build/, etc.
4. **Port**: What port the app listens on (default to 3000)
5. **MongoDB usage**: Check for mongoose, mongodb, typegoose in dependencies
6. **Branch strategy**: Which branch triggers deployment (master/main/develop)

### Step 2: Create Dockerfile

Use templates from `assets/` as base, customizing for the project.

**Key principles:**
- Multi-stage builds to reduce image size
- Alpine images for smaller footprint
- Copy only necessary files in production stage
- Use `npm ci` instead of `npm install` for reproducible builds
- Set NODE_ENV=production in final stage

Reference `assets/Dockerfile.node` for Node.js/NestJS projects.
Reference `assets/Dockerfile.nuxt` for Nuxt.js projects.

### Step 3: Create GitHub Actions Workflow

Create `.github/workflows/deploy.yml` based on `assets/deploy.yml` template.

**Customize:**
- Branch name in `on.push.branches`
- Image name matches repository

### Step 4: Provide Dokploy Instructions

After creating files, provide clear instructions for manual Dokploy setup.

Reference `references/dokploy-setup.md` for the step-by-step guide.

### Step 5: MongoDB Configuration (if applicable)

If the project uses MongoDB, provide:

1. Environment variables template from `references/mongo-env.md`
2. Code changes needed for authSource
3. Database creation instructions

## Critical Notes

### Autodeploy Toggle
The **Autodeploy** toggle in Dokploy must be enabled for webhooks to work. Without it, webhook returns "Automatic deployments are disabled".

### MongoDB authSource
MongoDB users in Dokploy are created in the `admin` database. The connection string MUST include `?authSource=admin`:

```
mongodb://user:pass@host:27017/dbname?authSource=admin
```

### Port Configuration
- Default port should be 3000 (Dokploy default)
- Always use `process.env.PORT` with fallback
- For non-standard ports, instruct user to set Container Port in Dokploy

### Container Port in Domains
When adding a domain in Dokploy, the Container Port field must match the port the app listens on.

### GHA Cache Requires Buildx Container Driver
`docker/build-push-action@v5` with `cache-from: type=gha` / `cache-to: type=gha` fails on the default `docker` driver:

```
ERROR: failed to build: Cache export is not supported for the docker driver.
```

The fix is a `docker/setup-buildx-action@v3` step before `Build and push` — it switches buildx to the `docker-container` driver, which supports GHA cache export. The `assets/deploy.yml` template already includes this step; never remove it when reusing the template, even if you decide not to enable cache lines (it is harmless without them and required as soon as caching is added back).

### Webhook Curl Hardening
The `Deploy to Dokploy` step must fail loudly if the webhook errors. Use `curl -fsSL --max-time 30 --retry 3 --retry-delay 5` and guard against an empty `DOKPLOY_WEBHOOK_URL` secret — a silent `curl -X POST ""` would otherwise mask a missing-secret misconfiguration as a green deploy.

## Output Format

When preparing a project, provide:

1. **Dockerfile** — optimized for the project type
2. **GitHub Actions workflow** — `.github/workflows/deploy.yml`
3. **Step-by-step instructions** — What to do in Dokploy UI
4. **Environment variables** — Ready to copy into Dokploy
5. **GitHub secrets** — What to add in repository settings

Always end with a checklist for the user to verify all steps.
