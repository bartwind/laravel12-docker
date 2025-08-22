# ----------------------------
# Variables
# ----------------------------
DC=docker compose
APP=app

# ----------------------------
# Docker control
# ----------------------------

up:
	@echo "Starting Docker containers..."
	$(DC) up -d

up-build:
	@echo "Starting Docker containers with build..."
	$(DC) up -d --build

down:
	@echo "Stopping Docker containers..."
	$(DC) down

logs:
	$(DC) logs -f

ps:
	$(DC) ps

# ----------------------------
# Laravel Artisan
# ----------------------------

artisan:
	@echo "Running artisan command: $(cmd)"
	$(DC) exec $(APP) php artisan $(cmd)

migrate:
	@echo "Running migrations..."
	$(DC) exec -T $(APP) php artisan migrate

cache-clear:
	@echo "Clearing Laravel caches..."
	$(DC) exec -T $(APP) php artisan cache:clear
	$(DC) exec -T $(APP) php artisan config:clear
	$(DC) exec -T $(APP) php artisan route:clear
	$(DC) exec -T $(APP) php artisan view:clear

optimize:
	@echo "Optimizing Laravel..."
	$(DC) exec -T $(APP) php artisan optimize
	$(DC) exec -T $(APP) php artisan config:cache
	$(DC) exec -T $(APP) php artisan route:cache
	$(DC) exec -T $(APP) php artisan view:cache

# ----------------------------
# Composer
# ----------------------------

composer-install:
	@echo "Installing composer dependencies..."
	$(DC) exec -T $(APP) composer install

composer-dump:
	@echo "Dumping composer autoload..."
	$(DC) exec -T $(APP) composer dump-autoload

# ----------------------------
# Utilities
# ----------------------------

bash-app:
	$(DC) exec -T $(APP) bash

# ----------------------------
# Full workflow
# ----------------------------

dev: up
	@echo "Starting Laravel dev environment (Docker running)..."
	@echo "Remember to run 'npm run dev' locally for Vite."

prod: optimize
	@echo "Production build ready. Run 'npm run build' locally for frontend."

# ----------------------------
# Aliases for common artisan tasks
# ----------------------------

fresh:
	@echo "Running migrate:fresh with seed..."
	$(DC) exec -T $(APP) php artisan migrate:fresh --seed

tinker:
	@echo "Opening tinker..."
	$(DC) exec -it $(APP) php artisan tinker

test:
	@echo "Running tests..."
	$(DC) exec -T $(APP) php artisan test

storage-link:
	@echo "Creating storage symlink..."
	$(DC) exec -T $(APP) php artisan storage:link

# ----------------------------
# Optional local Vite dev helper
# ----------------------------

vite-dev:
	@echo "Starting local Vite dev server..."
	npm run dev

# ----------------------------
# Allow args (e.g. make artisan cmd="migrate:fresh --seed")
# ----------------------------
%:
	@: # ignore unknown targets to allow `make artisan cmd="..."`
