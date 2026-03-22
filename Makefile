BUILD_PATH=$(CURDIR)

IS_DEV := 0

UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Darwin)
	COMPOSE_FILE := docker-compose-apple.yml
else
	COMPOSE_FILE := docker-compose.yml
endif

first-run:
	if [ ! -f "$(BUILD_PATH)/app/.env" ]; then \
		make copy-example-env; \
	fi
	if [ ! -f "$(BUILD_PATH)/app/.rr.yaml" ]; then \
		make copy-rr-example; \
	fi
	make rebuild
	make run
	make build-app
	make laravel-key-generate
	make restart

rebuild:
	docker compose --env-file $(BUILD_PATH)/app/.env -f $(COMPOSE_FILE) build

rebuild-nocache:
	docker compose --env-file $(BUILD_PATH)/app/.env -f $(COMPOSE_FILE) build --no-cache

rebuild-restart:
	make rebuild
	make stop
	make run

run:
	docker compose --env-file $(BUILD_PATH)/app/.env -f $(COMPOSE_FILE) up -d

recreate:
	docker compose --env-file $(BUILD_PATH)/app/.env -f $(COMPOSE_FILE) up -d --force-recreate

stop:
	docker compose --env-file $(BUILD_PATH)/app/.env -f $(COMPOSE_FILE) down

restart:
	make stop
	make run

build-app:
	docker exec laravel-rc bash -c "composer install"

build-app-prod:
	docker exec laravel-rc bash -c "composer install --no-dev --optimize-autoloader"

laravel-key-generate:
	docker exec laravel-rc bash -c "php artisan key:generate"

composer-du:
	docker exec laravel-rc bash -c "composer du"

rr-workers:
	docker exec -i laravel-rc sh -c "rr workers"

rr-reset:
	docker exec -i laravel-rc sh -c "rr reset"

copy-example-env:
	cp $(BUILD_PATH)/app/.env.example $(BUILD_PATH)/app/.env

copy-rr-example:
	cp $(BUILD_PATH)/app/.rr.example.yaml $(BUILD_PATH)/app/.rr.yaml