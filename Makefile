.PHONY: up down

up:
	docker compose -f ../orcai-back/compose.yaml up -d --build --wait
	docker compose -f ../orcai-front/compose.yaml up -d --build --wait
	@echo "Site: http://localhost:8800 | MCP: http://localhost:8801/mcp | E-mails: http://localhost:8025"

down:
	docker compose -f ../orcai-front/compose.yaml down
	docker compose -f ../orcai-back/compose.yaml down
