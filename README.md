# TechNova Notifications

Microserviço de notificações da TechNova para gerenciar comunicações com clientes.

## Tecnologias

- Node.js 18
- Express.js
- Jest (testes)
- ESLint (qualidade de código)
- Docker (containerização)
- GitHub Actions (CI/CD)
- Amazon ECR (registro de imagens)

## Estrutura do Projeto

```
technova-notifications/
├── src/
│   ├── routes/
│   │   └── notifications.js
│   ├── services/
│   │   └── notificationService.js
│   └── server.js
├── tests/
│   ├── notifications.test.js
│   └── service.test.js
├── .github/
│   └── workflows/
│       └── notifications-ci.yml
├── .eslintrc.json
├── .dockerignore
├── Dockerfile
├── docker-compose.yml
├── package.json
└── README.md
```

## Scripts Disponíveis

```bash
# Instalar dependências
npm install

# Executar em modo desenvolvimento
npm run dev

# Executar em modo produção
npm start

# Executar testes com cobertura
npm test

# Executar linter
npm run lint
```

## API Endpoints

### Health Check
```
GET /health
```
Retorna o status do serviço.

### Enviar Notificação
```
POST /notifications/send
Content-Type: application/json

{
  "orderId": "order-001",
  "customerEmail": "cliente@email.com",
  "type": "order_created",
  "message": "Seu pedido foi criado com sucesso"
}
```

### Listar Todas as Notificações
```
GET /notifications
```

### Listar Notificações por Pedido
```
GET /notifications/:orderId
```

## Docker

### Build da imagem
```bash
docker build -t technova-notifications:local .
```

### Executar container
```bash
docker run -d -p 3001:3001 --name notif-test technova-notifications:local
```

### Com Docker Compose
```bash
docker-compose up -d
```

## CI/CD

O pipeline automatizado executa:

1. **Lint**: Verifica qualidade do código
2. **Test**: Executa testes unitários com cobertura
3. **Build & Push**: Constrói imagem Docker e envia para Amazon ECR

### Configuração de Secrets no GitHub

Para o pipeline funcionar, configure os seguintes secrets no repositório:

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_SESSION_TOKEN` (necessário para AWS Learner Lab)

## Desenvolvimento Local

1. Clone o repositório
2. Instale as dependências: `npm install`
3. Execute em modo desenvolvimento: `npm run dev`
4. O serviço estará disponível em `http://localhost:3001`

## Testes

A cobertura mínima exigida é de 80% para:
- Branches
- Functions
- Lines

Execute `npm test` para verificar a cobertura.

## Checklist de Qualidade

- ✅ Microserviço roda localmente
- ✅ Testes passam com cobertura adequada
- ✅ Lint sem erros
- ✅ Container builda e roda corretamente
- ✅ Health check responde
- ✅ Pipeline CI configurado para ECR
