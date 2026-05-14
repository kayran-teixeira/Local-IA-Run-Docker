# Assistente Pessoal de IA Local 🤖

Este repositório contém a infraestrutura em Docker para rodar um assistente de Inteligência Artificial 100% local, focado em privacidade e performance.

O ambiente é composto por:
*   **Ollama:** O motor que carrega e processa os modelos de linguagem (LLMs) usando aceleração via GPU.
*   **Open WebUI:** A interface gráfica (frontend) altamente personalizável, similar ao ChatGPT.

## 🔗 URLs de Acesso

Após iniciar os contêineres, os serviços estarão disponíveis nos seguintes endereços:

*   **Interface Gráfica (Open WebUI):** [http://localhost:3000](http://localhost:3000)
    *   *Nota: O primeiro usuário a se registrar na interface torna-se o Administrador.*
*   **API Local do Ollama:** [http://localhost:11434](http://localhost:11434)
    *   *URL base para chamadas de rede internas ou verificações de status.*

## ⚙️ Pré-requisitos

Para rodar este ambiente corretamente no Linux, você precisa ter instalado:
1.  **Docker Engine (Nativo):** Recomenda-se a versão nativa do Linux em vez do Docker Desktop para melhor suporte à GPU.
2.  **Plugin Docker Compose (v2):** O ambiente exige o uso do comando `docker compose` (com espaço). Certifique-se de que o plugin está instalado ([Guia de instalação oficial](https://docs.docker.com/compose/install/linux/)).
3.  **Drivers da NVIDIA** instalados no sistema host.
4.  **NVIDIA Container Toolkit:** ([Guia de instalação](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)) Essencial para o Docker reconhecer a placa de vídeo.

## 🚀 Como Executar (Usando o Makefile)

Para simplificar o uso diário, este projeto inclui um `Makefile`. Abra o terminal nesta pasta e utilize os comandos abaixo:

*   `make up`: Sobe todo o ambiente em segundo plano.
*   `make down`: Derruba os contêineres de forma segura.
*   `make stop`: Apenas pausa o assistente (útil para liberar recursos temporariamente).
*   `make logs`: Acompanha os logs em tempo real (pressione `Ctrl+C` para sair).
*   `make status`: Verifica se os contêineres estão rodando corretamente.
*   `make pull MODEL=<nome>`: Baixa um modelo diretamente para o Ollama (veja a seção "Obtenção de Modelos" abaixo).

### 📊 Monitoramento de Recursos (Tempo Real)

Acompanhar o consumo de hardware é vital para garantir o bom funcionamento dos modelos de IA:

*   `make gpu-stats`: Abre um painel de monitoramento contínuo (atualizado a cada 1 segundo) mostrando o uso de processamento e VRAM da sua placa de vídeo. Pressione `Ctrl+C` para sair.
*   `make stats`: Abre a telemetria nativa do Docker, exibindo o consumo de RAM e CPU do sistema para cada contêiner ativo. Pressione `Ctrl+C` para sair.

### 🧹 Comandos de Limpeza e Manutenção

*   `make clean`: Remove contêineres inativos e redes soltas (não apaga seus modelos nem seus chats).
*   `make wipe`: **CUIDADO!** Este comando formata o ambiente. Ele destrói os contêineres e usa `sudo rm -rf` para apagar as pastas `dados_ollama` e `dados_webui`. Use apenas se quiser começar do zero.
*   `make fix-perms`: Como o Docker cria as pastas como `root`, este comando devolve a posse das pastas para o seu usuário do Linux, permitindo que você as manipule sem usar `sudo`.

## 📥 Obtenção de Modelos

A interface Open WebUI não possui modelos pré-instalados. Você deve buscar os modelos em repositórios oficiais ou da comunidade e baixá-los para o seu ambiente. Você pode fazer o download diretamente pela interface da Open WebUI (*Admin Settings > Models*) ou pelo terminal usando o comando `make pull`.

Existem duas fontes principais para baixar modelos:

### 1. Catálogo Oficial (Ollama Library)
Modelos padronizados, compactados e prontos para uso geral.
*   **Catálogo:** [ollama.com/library](https://ollama.com/library)
*   **Como baixar via Makefile:** Use o nome exato do modelo (Exemplo: `llama3.1`, `phi3`, `gemma2:9b`).
    ```bash
    make pull MODEL=llama3.1
    ```
### 2. A Comunidade (Hugging Face)
A maior plataforma de IA do mundo, com versões sem censura, otimizadas para programação ou adaptadas para português do Brasil. Para rodar na sua máquina, busque sempre por modelos no formato GGUF (Recomendação de quantização: Q4_K_M).

*   **Catálogo GGUF:** [huggingface.co/models](https://huggingface.co/models)

*   **Como baixar via Makefile:** Use a sintaxe especial hf.co/<usuario>/<repositorio>:<versao_gguf>.

    ```bash
    make pull MODEL=hf.co/bartowski/Meta-Llama-3.1-8B-Instruct-abliterated-GGUF:Q4_K_M
    ```

## 💾 Gestão de Dados e Hardware

Os dados são persistidos localmente para facilitar o controle de armazenamento:
*   `/dados_ollama`: Guarda os modelos baixados (arquivos pesados).
*   `/dados_webui`: Guarda configurações, usuários e histórico de conversas.

**Dica de Hardware:** Este ambiente foi projetado aproveitando a aceleração da GPU (NVIDIA). Ao baixar modelos, considere o limite de **8GB de VRAM das GPUs mais populares**. Modelos na faixa de 7B a 8B parâmetros em versões GGUF quantizadas oferecerão o melhor equilíbrio entre velocidade e inteligência sem estourar a memória.