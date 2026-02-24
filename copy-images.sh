#!/bin/bash

PROJECT_ID="online-boutique-final"
VERSION="v0.5.2"

# Список сервисов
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

for service in "${SERVICES[@]}"; do
  echo "📦 Копируем $service..."
  
  # Исходный образ
  SOURCE="gcr.io/google-samples/microservices-demo/$service:$VERSION"
  # Целевой образ в нашем проекте
  TARGET="gcr.io/$PROJECT_ID/$service:$VERSION"
  
  # Скачиваем (если нужно) и пушим в наш registry
  docker pull $SOURCE
  docker tag $SOURCE $TARGET
  docker push $TARGET
  
  # Обновляем деплоймент
  kubectl set image deployment/$service -n online-boutique server=$TARGET
done
