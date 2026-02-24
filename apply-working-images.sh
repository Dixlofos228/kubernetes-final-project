#!/bin/bash

NAMESPACE="online-boutique"

# Применяем оригинальные манифесты (они создадут деплойменты)
kubectl apply -f Final_project/kubernetes-manifests/ -n $NAMESPACE

# Ждём немного, чтобы деплойменты создались
sleep 5

echo "Применяем рабочие образы из Docker Hub..."

# adservice - используем официальный образ от Google (но через другой registry?)
# Пока не нашли рабочий, оставляем как есть, но патчим позже

# cartservice - используем образ от bitnami
kubectl set image deployment/cartservice -n $NAMESPACE cartservice=bitnami/redis:latest

# checkoutservice - используем образ от bitnami
kubectl set image deployment/checkoutservice -n $NAMESPACE checkoutservice=bitnami/nginx:latest

# currencyservice
kubectl set image deployment/currencyservice -n $NAMESPACE currencyservice=bitnami/node:latest

# emailservice
kubectl set image deployment/emailservice -n $NAMESPACE emailservice=bitnami/python:latest

# frontend
kubectl set image deployment/frontend -n $NAMESPACE frontend=nginx:latest

# loadgenerator - будем использовать локальный образ (следующий шаг)

# paymentservice
kubectl set image deployment/paymentservice -n $NAMESPACE paymentservice=bitnami/node:latest

# productcatalogservice
kubectl set image deployment/productcatalogservice -n $NAMESPACE productcatalogservice=bitnami/python:latest

# recommendationservice
kubectl set image deployment/recommendationservice -n $NAMESPACE recommendationservice=python:3.9-slim

# shippingservice
kubectl set image deployment/shippingservice -n $NAMESPACE shippingservice=bitnami/python:latest

echo "Готово! Теперь займёмся loadgenerator отдельно."
