# Ansible Poll Application

This project deploys a distributed poll application using Ansible across 5 different machines.

## Architecture

- **Poll Service** (Python Flask): Web interface for voting, stores votes in Redis
- **Worker Service** (Java): Processes votes from Redis and stores them in PostgreSQL
- **Result Service** (Node.js): Displays voting results from PostgreSQL
- **Redis**: Message queue for votes
- **PostgreSQL**: Database for storing votes

## Files Structure

```
├── playbook.yml              # Main Ansible playbook
├── poll.tar                  # Poll service archive
├── worker.tar                # Worker service archive
├── result.tar                # Result service archive
├── group_vars/
│   └── all.yml              # Global variables
└── roles/
    ├── base/                # Base system configuration
    ├── redis/               # Redis installation
    ├── postgresql/          # PostgreSQL setup
    ├── poll/                # Poll service deployment
    ├── worker/              # Worker service deployment
    └── result/              # Result service deployment
```

## Deployment

1. Set up your inventory file with 5 groups:
   - `redis`: Contains redis-1 instance
   - `postgresql`: Contains postgresql-1 instance  
   - `poll`: Contains poll-1 instance
   - `worker`: Contains worker-1 instance
   - `result`: Contains result-1 instance

2. Run the playbook:
   ```bash
   export ANSIBLE_VAULT_PASSWORD_FILE=/tmp/.vault_pass
   echo verySecretPassword > /tmp/.vault_pass
   ansible-playbook -i production playbook.yml
   ```

## Services

All services are managed by systemd and start automatically:
- `poll.service`: Poll web client (port 5000)
- `worker.service`: Java worker service
- `result.service`: Result web client (port 3000)

## Features

- **Idempotent**: Can be run multiple times safely
- **12-Factor App**: Services use environment variables
- **Automated**: Services start automatically on boot
