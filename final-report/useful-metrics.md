# Полезные метрики для мониторинга онлайн-платформы

## 1. Метрики доступности сервисов (самое важное!)

| Метрика | Где смотрю | Зачем |
|---------|------------|-------|
| `kube_deployment_status_replicas_available{namespace="online-boutique"}` | Grafana / Kubernetes Deployment | Вижу что все 10 микросервисов работают. Если падает - сразу алерт |
| `kube_pod_status_ready{namespace="online-boutique"}` | Grafana / Pod Status | Проверяю что каждый под прошел readiness probe |

## 2. Метрики производительности (по моим данным)

| Метрика | Мои текущие значения | Что контролирую |
|---------|----------------------|-----------------|
| `container_cpu_usage_seconds_total{namespace="online-boutique"}` | frontend: 185.8s, cartservice: 105.4s, currencyservice: 152.9s | Frontend жрет больше всех CPU - на него и настроил HPA |
| `container_memory_working_set_bytes` | ~150-200 MiB на сервис | Нет ли утечек памяти |

## 3. Метрики HPA (моего автомасштабирования)

| Метрика | Значение | Цель |
|---------|----------|------|
| `kube_horizontalpodautoscaler_status_current_replicas{deployment="frontend"}` | 1 | Текущее количество реплик |
| `kube_horizontalpodautoscaler_spec_max_replicas{deployment="frontend"}` | 5 | Максимум при нагрузке |
| `kube_horizontalpodautoscaler_status_desired_replicas{deployment="frontend"}` | 1 | Желаемое (сейчас нагрузки нет) |

## 4. Метрики нод кластера (GKE)

| Метрика | Значение | Что проверяю |
|---------|----------|--------------|
| `kube_node_status_condition{condition="Ready"}` | 3 ноды Ready | Все ноды живы |
| `kube_node_status_condition{condition="MemoryPressure"}` | false | Памяти хватает |
| `kube_node_status_condition{condition="DiskPressure"}` | false | Диски не забиты |

## 5. Метрики проб (liveness/readiness) - важны для стабильности

| Метрика | По подам | Зачем слежу |
|---------|----------|-------------|
| `prober_probe_duration_seconds_count{namespace="online-boutique"}` | ~10-15к проверок на под | Вижу что kubelet регулярно проверяет поды |
| `prober_probe_duration_seconds_sum` | ~50-100 секунд | Сколько времени занимают проверки |

## 6. Бизнес-метрики (хочу добавить)

| Метрика | Планирую собирать | Зачем |
|---------|-------------------|-------|
| `frontend_http_requests_total` | С count of requests | Нагрузка на магазин |
| `frontend_http_request_duration_seconds` | Response time | Не тормозит ли сайт |
| `cart_items_count` | Товаров в корзинах | Активность пользователей |
