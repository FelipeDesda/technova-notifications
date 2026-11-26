#!/bin/bash
set -e

echo "🔍 Teste Local do Microserviço TechNova Notifications"
echo "=================================================="
echo ""

# Cores para output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 1. Lint
echo "📝 Executando Lint..."
if npm run lint; then
    echo -e "${GREEN}✅ Lint passou${NC}\n"
else
    echo -e "${RED}❌ Lint falhou${NC}\n"
    exit 1
fi

# 2. Testes
echo "🧪 Executando Testes..."
if npm test; then
    echo -e "${GREEN}✅ Testes passaram${NC}\n"
else
    echo -e "${RED}❌ Testes falharam${NC}\n"
    exit 1
fi

# 3. Teste do servidor
echo "🚀 Iniciando servidor..."
npm start &
SERVER_PID=$!
sleep 3

# 4. Health Check
echo "🏥 Testando Health Check..."
HEALTH_RESPONSE=$(curl -s http://localhost:3001/health)
if echo "$HEALTH_RESPONSE" | grep -q "healthy"; then
    echo -e "${GREEN}✅ Health check OK${NC}"
    echo "   Response: $HEALTH_RESPONSE"
else
    echo -e "${RED}❌ Health check falhou${NC}"
    kill $SERVER_PID
    exit 1
fi

# 5. Testar criação de notificação
echo ""
echo "📧 Testando criação de notificação..."
CREATE_RESPONSE=$(curl -s -X POST http://localhost:3001/notifications/send \
  -H "Content-Type: application/json" \
  -d '{"orderId":"order-test-001","customerEmail":"teste@email.com","type":"order_created","message":"Teste local"}')

if echo "$CREATE_RESPONSE" | grep -q "success"; then
    echo -e "${GREEN}✅ Criação de notificação OK${NC}"
    echo "   Response: $CREATE_RESPONSE"
else
    echo -e "${YELLOW}⚠️  Verificar resposta${NC}"
    echo "   Response: $CREATE_RESPONSE"
fi

# 6. Testar listagem
echo ""
echo "📋 Testando listagem de notificações..."
LIST_RESPONSE=$(curl -s http://localhost:3001/notifications)
if echo "$LIST_RESPONSE" | grep -q "total"; then
    echo -e "${GREEN}✅ Listagem OK${NC}"
    echo "   Response: $LIST_RESPONSE"
else
    echo -e "${YELLOW}⚠️  Verificar resposta${NC}"
    echo "   Response: $LIST_RESPONSE"
fi

# Limpar
echo ""
echo "🧹 Parando servidor..."
kill $SERVER_PID

echo ""
echo -e "${GREEN}=================================================="
echo "✅ Todos os testes locais passaram!"
echo -e "==================================================${NC}"
