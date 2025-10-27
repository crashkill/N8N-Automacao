# N8N - Automações com Docker

Este projeto configura o N8N (plataforma de automação) usando Docker Compose.

## Pré-requisitos

- Docker Desktop instalado e rodando
- Porta 5678 disponível

## Como usar

### 1. Iniciar o N8N
```bash
docker-compose up -d
```

### 2. Acessar o N8N
- URL: http://localhost:5678
- Usuário: admin
- Senha: admin123

### 3. Parar o N8N
```bash
docker-compose down
```

### 4. Ver logs
```bash
docker-compose logs -f n8n
```

## Estrutura do Projeto

```
├── docker-compose.yml    # Configuração do Docker Compose
├── .env                 # Variáveis de ambiente
├── workflows/           # Workflows salvos
├── credentials/         # Credenciais salvas
└── README.md           # Este arquivo
```

## Configurações

### Autenticação
- Por padrão, usa autenticação básica (admin/admin123)
- Para alterar, edite o arquivo `.env`

### Timezone
- Configurado para America/Sao_Paulo
- Para alterar, edite `GENERIC_TIMEZONE` no `.env`

### PostgreSQL (Opcional)
- Por padrão usa SQLite
- Para usar PostgreSQL, descomente as linhas no docker-compose.yml

## Comandos Úteis

```bash
# Iniciar em modo detached
docker-compose up -d

# Ver status dos containers
docker-compose ps

# Reiniciar o N8N
docker-compose restart n8n

# Atualizar para a versão mais recente
docker-compose pull
docker-compose up -d

# Backup dos dados
docker-compose exec n8n tar -czf /tmp/n8n-backup.tar.gz /home/node/.n8n
docker cp n8n:/tmp/n8n-backup.tar.gz ./n8n-backup.tar.gz
```

## Troubleshooting

### Porta já em uso
Se a porta 5678 estiver em uso, altere no docker-compose.yml:
```yaml
ports:
  - "5679:5678"  # Muda para porta 5679
```

### Problemas de permissão
No Windows com Docker Desktop, isso geralmente não é um problema.

### Container não inicia
Verifique os logs:
```bash
docker-compose logs n8n
```