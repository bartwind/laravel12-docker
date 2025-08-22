# Laravel 12 + Docker Development Setup

This repository contains a **Laravel 12** project with a **Docker-based development environment** including PHP, MySQL, Redis, and Nginx with HTTPS support using local certificates.

It also includes a **Makefile** to simplify common tasks like starting containers, managing Laravel artisan commands, and building production assets. Node/Vite is now run locally on the host.

---

## Table of Contents

- [Requirements](#requirements)
- [Setup](#setup)
- [Generating Local SSL Certificates](#generating-local-ssl-certificates)
- [Makefile Commands](#makefile-commands)
- [Docker Services](#docker-services)
- [Development](#development)
- [Production Build](#production-build)
- [Git](#git)
- [Notes](#notes)

---

## Requirements

- Docker & Docker Compose
- mkcert (for local HTTPS) or OpenSSL
- Node.js LTS (v22 recommended)
- npm / pnpm / yarn
- Composer
- Git

---

## Setup

1. Clone the repository

2. Copy the `.env.example` to `.env` and configure database credentials if needed:

```
cp .env.example .env
```

3. Start Docker containers:

```
make up
```

4. Install PHP dependencies:

```
make composer-install
```

5. Run Laravel migrations:

```
make migrate
```

6. Install Node dependencies locally on your host:

```
npm install
```

---

## Generating Local SSL Certificates

We use HTTPS locally with **mkcert**. Certificates are stored in `docker/nginx/certs/`.

```
# Install mkcert if not already installed
mkcert -install

# Generate certs for local domain
mkcert -cert-file docker/nginx/certs/your.local.pem -key-file docker/nginx/certs/your.local-key.pem your.local
```

> **Note:** Do **not** commit private keys to GitHub. The `.gitignore` already excludes them.

Update your system hosts file (`/etc/hosts` on Linux/macOS, `C:\Windows\System32\drivers\etc\hosts` on Windows) to include:

```
127.0.0.1 your.local
```

---

## Makefile Commands

The Makefile simplifies common tasks:

### Docker

```
make up           # Start containers (dev)
make up-build     # Start containers with build
make down         # Stop containers
make logs         # Follow logs
make ps           # List running containers
```

### Laravel Artisan

```
make artisan cmd="migrate:fresh --seed"     # Run any artisan command
make migrate                                # Run migrations
make cache-clear                            # Clear all Laravel caches
make optimize                               # Optimize Laravel for production
```

### Composer

```
make composer-install  # Install PHP dependencies
make composer-dump     # Dump composer autoload
```

### Local Node / Vite

```
npm install            # Install frontend dependencies
npm run dev            # Start Vite dev server on host (https://your.local:5173/)
npm run build          # Build frontend assets for production
```

### Full workflows

```
make dev   # Start Docker containers (Vite runs locally)
make prod  # Build frontend locally + optimize Laravel
```

---

## Docker Services

| Service        | Image / Build          | Ports          | Description                     |
|----------------|----------------------|----------------|---------------------------------|
| laravel-app    | PHP-FPM (custom)      | 9000           | Laravel backend                 |
| laravel-nginx  | nginx:alpine          | 80 / 443       | Reverse proxy + SSL             |
| laravel-mysql  | mysql:8.0             | 3306           | Database                        |
| laravel-redis  | redis:7-alpine        | 6379           | Redis cache / queue             |

> Node/Vite is no longer in Docker. Run locally on host machine.

---

## Development

1. Start containers:

```
make up
```

2. Start Vite dev server locally on your host:

```
npm run dev
```

3. Open your browser:

```
https://your.local:5173/   # Vite frontend
https://your.local/        # Laravel frontend (Blade)
```

---

## Production Build

1. Build frontend assets locally:

```
npm run build
```

2. Optimize Laravel:

```
make optimize
```

3. Deploy your application (your choice of server / Docker setup).

---

## Git

Recommended `.gitignore` is included. Key points:

- Ignore `vendor/`, `node_modules/`, `/storage/*.key`, `/public/build`, `.env`, IDE configs, and system files.
- Keep `.gitkeep` in empty directories if needed.

---

## Notes

- Each developer should generate their own SSL certificates.
- Vite runs **locally** in development; production uses compiled assets.
- Makefile shortcuts avoid entering containers manually for common commands.
- Always check `.env` and `.env.example` for sensitive credentials before committing.

---

✅ This setup allows **Laravel 12 + Docker** development with SSL, Redis, full Makefile automation, and easy onboarding for new developers. Node/Vite is now run outside Docker to simplify dev workflow.

