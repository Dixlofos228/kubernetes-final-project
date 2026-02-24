#!/bin/bash

NAMESPACE="online-boutique"
cd ~/kubernetes-final-project

# Список сервисов для сборки
SERVICES=(
  "adservice"
  "cartservice"
  "checkoutservice"
  "currencyservice"
  "emailservice"
  "frontend"
  "loadgenerator"
  "paymentservice"
  "productcatalogservice"
  "recommendationservice"
  "shippingservice"
)

# Сначала применим оригинальные манифесты (они создадут деплойменты с правильными именами контейнеров)
kubectl apply -f Final_project/kubernetes-manifests/ -n $NAMESPACE 2>/dev/null || true

echo "Начинаем сборку образов..."
echo "=========================="

for service in "${SERVICES[@]}"; do
  echo "🔨 Сборка $service..."
  
  if [ -d "Final_project/src/$service" ]; then
    cd "Final_project/src/$service"
    
    # Сборка образа с тегом local
    docker build -t "$service:local" .
    
    # Загрузка в kind
    kind load docker-image "$service:local" --name online-boutique
    
    # Применение к деплойменту (используем правильное имя контейнера - "server")
    kubectl set image deployment/"$service" -n $NAMESPACE server="$service:local"
    
    cd ~/kubernetes-final-project
    echo "✅ $service готов"
  else
    echo "❌ Папка $service не найдена"
  fi
  
  echo "------------------------"
done

# Особый случай для redis-cart (он уже работает)
echo "🔄 Проверяем redis-cart..."
kubectl get pods -n $NAMESPACE | grep redis-cart

echo "Все сервисы обработаны!"
echo "Ожидаем запуска подов..."
sleep 10
kubectl get pods -n $NAMESPACE
