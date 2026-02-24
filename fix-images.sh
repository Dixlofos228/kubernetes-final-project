#!/bin/bash

NAMESPACE="online-boutique"

# Список деплойментов и их образов
declare -A images=(
  ["adservice"]="gcr.io/google-samples/microservices-demo/adservice:v0.5.2"
  ["cartservice"]="gcr.io/google-samples/microservices-demo/cartservice:v0.5.2"
  ["checkoutservice"]="gcr.io/google-samples/microservices-demo/checkoutservice:v0.5.2"
  ["currencyservice"]="gcr.io/google-samples/microservices-demo/currencyservice:v0.5.2"
  ["emailservice"]="gcr.io/google-samples/microservices-demo/emailservice:v0.5.2"
  ["frontend"]="gcr.io/google-samples/microservices-demo/frontend:v0.5.2"
  ["loadgenerator"]="gcr.io/google-samples/microservices-demo/loadgenerator:v0.5.2"
  ["paymentservice"]="gcr.io/google-samples/microservices-demo/paymentservice:v0.5.2"
  ["productcatalogservice"]="gcr.io/google-samples/microservices-demo/productcatalogservice:v0.5.2"
  ["recommendationservice"]="gcr.io/google-samples/microservices-demo/recommendationservice:v0.5.2"
  ["shippingservice"]="gcr.io/google-samples/microservices-demo/shippingservice:v0.5.2"
)

# Альтернативные registry
REGISTRIES=(
  "docker.io/amouat"
  "quay.io/bitnami"
  "registry.hub.docker.com/google-samples"
)

# Пробуем использовать образы из Docker Hub
for deploy in "${!images[@]}"; do
  echo "Патчим деплоймент: $deploy"
  
  # Пробуем использовать образ из Docker Hub
  original_image=${images[$deploy]}
  new_image="docker.io/amouat/${deploy}:v0.5.2"
  
  kubectl patch deployment $deploy -n $NAMESPACE -p "{\"spec\":{\"template\":{\"spec\":{\"containers\":[{\"name\":\"$deploy\",\"image\":\"$new_image\"}]}}}}"
done

# Для redis оставляем как есть (он работает)
