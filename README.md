# Internal Project Setup

## Stellarix CRM - Internal Dashboard

This repository contains internal configuration files for the Stellarix CRM dashboard deployment.

### Quick Start

```bash
docker-compose up -d
```

### Components

- **Web App**: Node.js dashboard running on port 80
- **MySQL**: Primary database (users_prod)
- **Redis**: Session cache

### Notes

- Update all passwords before production deployment
- SMTP credentials are configured for internal mail relay
- Contact devops-team@stellarix.icu for access requests

### Maintenance

Run database sync tool:
```bash
python3 src/utils/db_sync_tool.py
```
