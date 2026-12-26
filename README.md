# AWS CI/CD Lab — Node App

This repo is a simple Node.js (Express) app designed for an AWS CI/CD lab:
- Source: GitHub
- Pipeline: CodePipeline
- Build: CodeBuild
- Deploy: CodeDeploy to EC2

## Local Run

```bash
npm install
PORT=3000 node server.js
# open http://localhost:3000
```

## Endpoints

- `/` → HTML page
- `/health` → JSON health check
