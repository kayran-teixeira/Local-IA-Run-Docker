# Variáveis
COMPOSE=docker compose
OLLAMA_CONTAINER=assistente_ollama

.PHONY: help up down stop restart logs status clean wipe fix-perms pull gpu-stats stats

# Mostra a lista de comandos disponíveis
help:
	@echo "Comandos disponíveis:"
	@echo "  make up          - Inicia o assistente e a interface em segundo plano"
	@echo "  make down        - Para e remove os contêineres e a rede"
	@echo "  make stop        - Apenas pausa os contêineres (sem remover)"
	@echo "  make restart     - Reinicia os contêineres"
	@echo "  make logs        - Exibe os logs do sistema em tempo real"
	@echo "  make status      - Mostra o status dos contêineres"
	@echo "  make stats       - Monitora o consumo de RAM/CPU dos contêineres em tempo real"
	@echo "  make gpu-stats   - Monitora o consumo e a VRAM da placa de vídeo em tempo real"
	@echo "  make clean       - Remove contêineres parados e redes não utilizadas (Limpeza segura)"
	@echo "  make wipe        - ALERTA: Remove tudo (contêineres, volumes locais e modelos baixados)"
	@echo "  make fix-perms   - Corrige as permissões das pastas locais geradas pelo Docker"
	@echo "  make pull MODEL= - Baixa um modelo passando o nome (Ollama) ou atalho (Hugging Face)"

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

stop:
	$(COMPOSE) stop

restart:
	$(COMPOSE) restart

logs:
	$(COMPOSE) logs -f

status:
	$(COMPOSE) ps

stats:
	docker stats

gpu-stats:
	watch -n 1 nvidia-smi

clean:
	$(COMPOSE) down --remove-orphans
	docker system prune -f

wipe:
	@echo "Limpando contêineres e deletando pastas locais de dados..."
	$(COMPOSE) down -v --remove-orphans
	sudo rm -rf dados_ollama dados_webui
	@echo "Ambiente completamente resetado."

fix-perms:
	sudo chown -R $(USER):$(USER) dados_ollama dados_webui

pull:
	@if [ -z "$(MODEL)" ]; then \
		echo "Erro: Forneça o nome ou URL do modelo. Uso: make pull MODEL=<nome_ou_url>"; \
		exit 1; \
	fi
	docker exec -it $(OLLAMA_CONTAINER) ollama pull $(MODEL)