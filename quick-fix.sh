#!/bin/bash

NAMESPACE="online-boutique"

# Применяем манифесты
kubectl apply -f Final_project/kubernetes-manifests/ -n $NAMESPACE 2>/dev/null || true

echo "Применяем готовые образы из gcr.io..."

# Используем официальные образы
kubectl set image deployment/adservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/adservice:v0.5.2
kubectl set image deployment/cartservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/cartservice:v0.5.2
kubectl set image deployment/checkoutservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/checkoutservice:v0.5.2
kubectl set image deployment/currencyservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/currencyservice:v0.5.2
kubectl set image deployment/emailservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/emailservice:v0.5.2
kubectl set image deployment/frontend -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/frontend:v0.5.2
kubectl set image deployment/loadgenerator -n $NAMESPACE loadgenerator=gcr.io/google-samples/microservices-demo/loadgenerator:v0.5.2
kubectl set image deployment/paymentservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/paymentservice:v0.5.2
kubectl set image deployment/productcatalogservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/productcatalogservice:v0.5.2
kubectl set image deployment/recommendationservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/recommendationservice:v0.5.2
kubectl set image deployment/shippingservice -n $NAMESPACE server=gcr.io/google-samples/microservices-demo/shippingservice:v0.5.2

echo "Готово! Смотрим статус подов:"
kubectl get pods -n $NAMESPACE
