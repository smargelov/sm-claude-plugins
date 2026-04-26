# Dokploy Setup Instructions

Step-by-step guide for setting up an application in Dokploy.

## Creating Application

1. Open Dokploy panel: https://do.smargelov.com
2. Create Project (or select existing)
3. Create Service → Application
4. Provider: **Docker**
5. Configure:
   - **Image**: `ghcr.io/smargelov/<repo-name>:latest`
   - **Registry**: Select GHCR (configured in Settings → Registry)

## Environment Variables

1. Go to **Environment** tab
2. Add required variables (one per line, KEY=value format)
3. Click **Save**

## Domain Configuration

1. Go to **Domains** tab
2. Click **Add Domain**
3. Enter:
   - **Host**: your domain (e.g., `app.smargelov.com`)
   - **Container Port**: port your app listens on (usually 3000)
   - **HTTPS**: Enable
4. Click **Save**

**Note**: Add A record in DNS pointing domain to `138.68.145.249`

## Webhook Configuration

1. Go to **Deployments** tab
2. Copy **Webhook URL**
3. **CRITICAL**: Enable **Autodeploy** toggle!
4. Add webhook URL to GitHub repository secrets as `DOKPLOY_WEBHOOK_URL`

## GitHub Secrets Setup

1. Go to repository → Settings → Secrets and variables → Actions
2. Click "New repository secret"
3. Add:
   - **Name**: `DOKPLOY_WEBHOOK_URL`
   - **Value**: Webhook URL from Dokploy

## First Deploy

1. Push to the configured branch (master/main/develop)
2. GitHub Actions will build and push image
3. Dokploy will automatically pull and deploy
4. Check Deployments tab for status

## Troubleshooting

### 502 Bad Gateway
- Check Logs tab for errors
- Verify Container Port matches app port
- Check Environment variables

### Webhook not triggering
- Verify Autodeploy is enabled
- Check GitHub Actions completed successfully
- Verify DOKPLOY_WEBHOOK_URL secret is set

### MongoDB connection failed
- Verify MONGO_HOST uses internal hostname
- Check authSource=admin in connection string
- Verify credentials match MongoDB service
