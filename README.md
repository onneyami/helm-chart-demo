# Helm Chart Demo: Flask App with PostgreSQL

This project demonstrates a production‑ready Helm chart for a simple Flask application with PostgreSQL as a dependency. It includes parameterization, environment-specific configurations, and a guide for installation.

## Features

- **Parameterized resources**: Deployment, Service, Ingress, ConfigMap.
- **Environment values**: `dev`, `staging`, `prod`.
- **Dependency management**: PostgreSQL from Bitnami chart.
- **Templating**: Using `_helpers.tpl` and standard Helm functions.
- **Helm best practices**: Labels, naming conventions, notes.

## Quick Start

### Prerequisites

- Docker, kind, kubectl, helm (v3+).
- Git.

### 1. Create a local Kubernetes cluster

```bash
./scripts/install-kind.sh
```

### 2. Deploy to dev environment

```
./scripts/deploy-env.sh dev
```

This will create a namespace **`myapp-dev`, install the chart with** `values-dev.yaml`, and wait for all resources to be ready.

### 3. Access the application

```
# Port‑forward to the service
kubectl port-forward -n myapp-dev svc/myapp-dev-myapp 8080:80
```

Then open **`http://localhost:8080`. You should see:** `Hello from ... Version: 1.0.0-dev`

### 4. Test other environments

```
./scripts/deploy-env.sh staging
./scripts/deploy-env.sh prod
```

### 5. Clean up

```
kind delete cluster --name helm-demo
```

### Helm Commands Reference

```
# Lint chart
helm lint ./helm/myapp

# Template rendering (dry-run)
helm template myapp ./helm/myapp -f ./helm/myapp/values-dev.yaml

# Install with specific values
helm install myapp-dev ./helm/myapp -f ./helm/myapp/values-dev.yaml -n myapp-dev --create-namespace

# Upgrade
helm upgrade myapp-dev ./helm/myapp -f ./helm/myapp/values-dev.yaml -n myapp-dev

# Uninstall
helm uninstall myapp-dev -n myapp-dev

# List releases
helm list -A
```

### Dependency Management

The chart depends on PostgreSQL from Bitnami. To add or update dependencies:

```
cd helm/myapp
helm dependency update
```

### Packaging for Distribution

```
./scripts/package-chart.sh
```

This creates a **`.tgz` archive and an** `index.yaml` for a Helm repository.
