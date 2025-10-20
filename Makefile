.PHONY: up down logs grafana-pass

up:
	cd docker && docker compose up -d

down:
	cd docker && docker compose down -v

logs:
	cd docker && docker compose logs -f --tail=100

grafana-pass:
	@echo "Default Grafana login is admin/admin. Change it in docker/grafana/env."
