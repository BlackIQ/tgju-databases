COMPOSE_DB = docker compose -p tgju-database -f docker-compose.yml

.PHONY: pull up down restart logs ps network pull-images

network:
	docker network inspect tgju-network >/dev/null 2>&1 || docker network create tgju-network

pull:
	git pull

pull-images:
	$(COMPOSE_DB) pull

up: network
	$(COMPOSE_DB) up -d

down:
	$(COMPOSE_DB) down

restart: down pull up

logs:
	$(COMPOSE_DB) logs -f

ps:
	$(COMPOSE_DB) ps
