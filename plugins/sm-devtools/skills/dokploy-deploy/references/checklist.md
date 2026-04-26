# Deployment Checklist

Use this checklist to verify all steps are completed.

## Repository Setup

- [ ] Dockerfile created in project root
- [ ] `.github/workflows/deploy.yml` created
- [ ] Files committed and pushed to repository

## Dokploy Configuration

- [ ] Application created in Dokploy
- [ ] Provider set to Docker
- [ ] Image set to `ghcr.io/smargelov/<repo>:latest`
- [ ] Registry selected (GHCR)
- [ ] Environment variables configured
- [ ] Domain added (if needed)
- [ ] Container Port set correctly
- [ ] **Autodeploy enabled** ⚠️

## GitHub Configuration

- [ ] `DOKPLOY_WEBHOOK_URL` secret added to repository

## MongoDB (if applicable)

- [ ] `MONGO_HOST` set to internal hostname
- [ ] `MONGO_NAME` set to database name
- [ ] `?authSource=admin` in connection string
- [ ] Database verified in Mongo Express

## Verification

- [ ] Push to deployment branch
- [ ] GitHub Actions completed successfully
- [ ] Dokploy shows new deployment
- [ ] Application accessible via domain
- [ ] Logs show no errors

## DNS (if new domain)

- [ ] A record added pointing to `138.68.145.249`
- [ ] DNS propagated (check with `dig` or online tool)
- [ ] HTTPS certificate issued by Let's Encrypt
