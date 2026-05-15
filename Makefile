include .env
export

up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose down && docker compose up -d

logs:
	docker compose logs -f

ps:
	docker compose ps

clean:
	docker compose down -v

postgres-shell:
	docker exec -it postgres_db psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)

pgadmin-logs:
	docker logs -f pgadmin

portainer-logs:
	docker logs -f portainer

postgres-logs:
	docker logs -f postgres_db

help:
	@echo "Commandes disponibles :"
	@echo "  make up             -> démarre tous les services"
	@echo "  make down           -> arrête les services"
	@echo "  make restart        -> redémarre les services"
	@echo "  make logs           -> logs de tous les services"
	@echo "  make ps             -> liste des conteneurs"
	@echo "  make clean          -> stop + suppression volumes (ATTENTION données supprimées)"
	@echo "  make postgres-shell -> entrer dans PostgreSQL"
	@echo "  make postgres-logs  -> logs postgres"
	@echo "  make pgadmin-logs   -> logs pgadmin"
	@echo "  make portainer-logs -> logs portainer"