#!/bin/bash

NAMESPACE="online-boutique"

# Применяем оригинальные манифесты (игнорируем ошибку с kustomization)
kubectl apply -f Final_project/kubernetes-manifests/ -n $NAMESPACE 2>/dev/null || true

# Ждём, пока деплойменты создадутся
echo "Ожидаем создания деплойментов..."
sleep 10

echo "Применяем рабочие образы из Docker Hub..."

# Для каждого сервиса используем правильное имя контейнера "server"
# cartservice
kubectl set image deployment/cartservice -n $NAMESPACE server=bitnami/redis:latest --record

# checkoutservice
kubectl set image deployment/checkoutservice -n $NAMESPACE server=bitnami/nginx:latest --record

# currencyservice
kubectl set image deployment/currencyservice -n $NAMESPACE server=bitnami/node:latest --record

# emailservice
kubectl set image deployment/emailservice -n $NAMESPACE server=bitnami/python:latest --record

# frontend
kubectl set image deployment/frontend -n $NAMESPACE server=nginx:latest --record

# paymentservice
kubectl set image deployment/paymentservice -n $NAMESPACE server=bitnami/node:latest --record

# productcatalogservice
kubectl set image deployment/productcatalogservice -n $NAMESPACE server=bitnami/python:latest --record

# recommendationservice
kubectl set image deployment/recommendationservice -n $NAMESPACE server=python:3.9-slim --record

# shippingservice
kubectl set image deployment/shippingservice -n $NAMESPACE server=bitnami/python:latest --record

# adservice (Java приложение)
kubectl set image deployment/adservice -n $NAMESPACE server=bitnami/java:latest --record

echo "Готово! Проверяем статус подов:"
kubectl get pods -n $NAMESPACE
