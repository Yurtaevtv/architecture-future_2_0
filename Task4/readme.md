# Основная схема

```flowchart TD
    
    Core_Domain --> Iac_Domain
    Core_Domain --> CiCd_Domain
    Core_Domain --> Secrets_Domain
    Iac_Domain <--> Monitoring_Domain
    Secrets_Domain <--> CiCd_Domain
    CiCd_Domain <--> Iac_Domain
    Monitoring_Domain <--> Billing_Domain 
    Secrets_Domain --> Security_Domain
    Billing_Domain <--> Security_Domain 
    CiCd_Domain  <--> Billing_Domain


```

## Core_Domain
### Описание
Формирование основной бизнес ценности и отличает компанию от конкурета.
### Ключевые агрегаторы
- Ключевая бизнес-ценность
- Сложная бизнес-логика
- Будущие изменения
### События
- Бизнес задает новый функционал

## Iac_Domain
### Описание
Формирование и управление инфраструктурой через Terraform
### Ключевые агрегаторы
- Модуль Terraform
- Environment
- Доступные ресурсы 
- Текущее состояние инфрастуктуры
### События
- Публикация нового модуля
- Деприкация модуля

## Secret_Domain
### Описание
Безопасное хранение состояния инфраструктуры и секретов
### Ключевые агрегаторы
- Хранилище 
- Версия состояния
- Точка восстановления 
### События
- Ротация секретов
## CiCd_Domain
### Описание
Автоматическое развертывание приложений
### Ключевые агрегаторы
- Pipeline CI/CD 
- Этапы развертывания 
- Выполняемая задача
- Создаваеме артефакты
- Триггеры выполнения развертывания
### События
- Выполнение Pipeline
- Запуск ручного выполнения
- Работа выполнена

## Monitoring_Domain
### Описание
Наблюдаемость инфраструктуры и своевременное обнаружение проблем
### Ключевые агрегаторы
- Метрики
- Оповещения
- DashBoards
- Incidents
### События
- Alert
- Notification

## Billing_Domain
### Описание
Учёт затрат на инфраструктуру по проектам
### Ключевые агрегаторы
- Стоимость ресурсов
- Бюджет
- Квота проекта
- Счет за период
- Потребление ресурсов
### События
- Подсчет бюджета
- Выполнение оплаты
 
## Security_Domain -
### Описание
Управление доступом и аудит всех операций
### Ключевые агрегаторы
- Пользователи/аккаунты/группы
- Роли доступа
- Разрешения 
- Политики
- Журнал аудита
### События
- Доступ запрещен
- Доступ выдан
- Выполнен


# EventStorming Диаграмма
```
flowchart TD
    subgraph ACTORS["АКТОРЫ"]
        User["Инженер/DevOps"]
        Business["Бизнес-аналитик"]
        System["CI/CD Система"]
    end

    subgraph CORE["CORE DOMAIN"]
        direction TB
        Business --> |"Формулирует требования"| NewRequirement["NewBusinessRequirement\nСобытие: Бизнес задал новый функционал"]
    end

    subgraph IAC["IAC_DOMAIN (Provisioning)"]
        direction TB
        
        User --> |"Создать/изменить модуль"| ModuleCreated["ModulePublished\nСобытие: Публикация нового модуля"]
        User --> |"Удалить/заменить модуль"| ModuleDeprecated["ModuleDeprecated\nСобытие: Деприкация модуля"]
        
        ModuleCreated --> Politic["Политика: Если модуль опубликован"]
        Politic --> |"Обновить реестр"| ModuleRegistry["Агрегат: ModuleRegistry"]
        
        User --> |"Запланировать инфраструктуру"| InfraPlanned["InfrastructurePlanned\nСобытие: Инфраструктура спланирована"]
        User --> |"Применить инфраструктуру"| InfraApplied["InfrastructureApplied\nСобытие: Инфраструктура применена"]
        User --> |"Уничтожить инфраструктуру"| InfraDestroyed["InfrastructureDestroyed\nСобытие: Инфраструктура уничтожена"]
        
        InfraPlanned --> StateUpdate["Агрегат: Stack (Environment, Resources, State)"]
        InfraApplied --> StateUpdate
        InfraDestroyed --> StateUpdate
    end

    subgraph SECRETS["SECRETS_DOMAIN (State & Secrets)"]
        direction TB
        
        User --> |"Сохранить состояние"| StateSaved["StateSaved\nСобытие: Состояние сохранено"]
        User --> |"Запросить доступ"| AccessRequested["AccessRequested\nСобытие: Запрос доступа к секрету"]
        
        StateSaved --> Versioning["Агрегат: StateVersion (версия, точка восстановствия)"]
        
        AccessRequested --> Politic2["Политика: Если запрошен доступ"]
        Politic2 --> |"Проверить разрешения"| SecretAccess["SecretAccessGranted\nСобытие: Доступ к секрету разрешён"]
        
        User --> |"Сменить секрет"| SecretRotated["SecretRotated\nСобытие: Ротация секретов"]
        SecretRotated --> SecretStore["Агрегат: SecretStore (хранилище)"]
    end

    subgraph CICD["CICD_DOMAIN"]
        direction TB
        
        InfraPlanned --> |"Политика: Если инфраструктура спланирована"| TriggerPipeline["Запустить пайплайн"]
        TriggerPipeline --> PipelineStarted["PipelineStarted\nСобытие: Выполнение Pipeline"]
        
        PipelineStarted --> Stages["Агрегат: Pipeline (этапы, задачи, артефакты)"]
        
        User --> |"Одобрить деплой"| ApprovalGiven["ApprovalGiven\nСобытие: Ручное выполнение одобрено"]
        
        PipelineStarted --> JobRunning["JobExecuted\nСобытие: Задача выполнена"]
        JobRunning --> Politic3["Политика: Если задача выполнена успешно"]
        Politic3 --> |"Перейти к следующему этапу"| StageCompleted["StageCompleted\nСобытие: Этап завершён"]
        
        StageCompleted --> PipelineCompleted["PipelineCompleted\nСобытие: Работа выполнена"]
    end

    subgraph MONITORING["MONITORING_DOMAIN"]
        direction TB
        
        InfraApplied --> |"Политика: Если инфраструктура применена"| SetupMetrics["Настроить метрики"]
        SetupMetrics --> MetricsConfigured["MetricsConfigured\nСобытие: Метрики настроены"]
        
        System --> |"Собрать метрики"| MetricCollected["MetricCollected\nСобытие: Метрика собрана"]
        MetricCollected --> ThresholdCheck["Агрегат: Metric (числовое значение, порог)"]
        
        MetricCollected --> Politic4["Политика: Если порог превышен"]
        Politic4 --> AlertTriggered["AlertTriggered\nСобытие: Alert"]
        AlertTriggered --> Dashboard["Read Model: Dashboard"]
        
        AlertTriggered --> NotificationSent["NotificationSent\nСобытие: Notification"]
        
        MetricCollected --> DriftDetected["InfrastructureDriftDetected\nСобытие: Обнаружено отклонение"]
        DriftDetected --> Politic5["Политика: Если обнаружено отклонение"]
        Politic5 --> |"Запустить авто-восстановление"| AutoRemediation["AutoRemediationTriggered\nСобытие: Запущено авто-восстановление"]
    end

    subgraph BILLING["BILLING_DOMAIN"]
        direction TB
        
        InfraApplied --> |"Политика: Если ресурс создан"| CalculateCost["Рассчитать стоимость"]
        CalculateCost --> CostCalculated["CostCalculated\nСобытие: Подсчёт стоимости выполнен"]
        
        CostCalculated --> BudgetCheck["Агрегат: Budget (бюджет, квоты, потребление)"]
        
        BudgetCheck --> Politic6["Политика: Если бюджет превышен"]
        Politic6 --> BudgetExceeded["BudgetExceeded\nСобытие: Бюджет превышен"]
        
        User --> |"Оплатить счёт"| PaymentCompleted["🔵 PaymentCompleted\nСобытие: Выполнение оплаты"]
        PaymentCompleted --> Invoice["Агрегат: Invoice (счёт за период)"]
    end

    subgraph SECURITY["SECURITY_DOMAIN"]
        direction TB
        
        AccessRequested --> |"Политика: Если запрошен доступ"| EvaluatePolicy["Проверить политики"]
        EvaluatePolicy --> Politic7["Политика: Если доступ запрещён"]
        Politic7 --> AccessDenied["AccessDenied\nСобытие: Доступ запрещён"]
        EvaluatePolicy --> Politic8["Политика: Если доступ разрешён"]
        Politic8 --> AccessGranted["AccessGranted\nСобытие: Доступ выдан"]
        
        AccessDenied --> AuditLog["Агрегат: AuditLog (журнал аудита)"]
        AccessGranted --> AuditLog
        
        User --> |"Изменить политику"| PolicyChanged["PolicyChanged\nСобытие: Политика изменена"]
        PolicyChanged --> Policy["Агрегат: Policy (политики доступа)"]
        
        PipelineCompleted --> AuditLogEntry["ActionExecuted\nСобытие: Действие выполнено"]
    end

    subgraph NOTIFICATIONS["NOTIFICATIONS (Cross-Cutting)"]
        AlertTriggered --> SendSlack["Slack/Telegram уведомление"]
        BudgetExceeded --> SendEmail["Email уведомление"]
        PipelineCompleted --> SendTeams["Teams уведомление"]
        AccessDenied --> SendAlert["SIEM алерт"]
    end
```


# Заключение
Преимущества данного подхода

```
flowchart LR
    subgraph CURRENT["ТЕКУЩАЯ АРХИТЕКТУРА (Camel + DWH)"]
        A1[CRM] -->|HTTP/REST| Camel[Camel ESB\nЦентральная шина]
        A2[ERP] --> Camel
        A3[Billing] --> Camel
        A4[Monitoring] --> Camel
        Camel --> DWH[🗄️ DWH\nХранилище]
        DWH -->|Batch ETL\n(каждые 15-60 мин)| Reports[Отчёты]
        DWH -->|Batch| Analytics[Аналитика]
    end
    
    subgraph TARGET["⚡ ЦЕЛЕВАЯ АРХИТЕКТУРА (Event-Driven)"]
        B1[Provisioning] -->|Event| Broker[Kafka/RabbitMQ\nСобытийный брокер]
        B2[CI/CD] --> Broker
        B3[Billing] --> Broker
        B4[Monitoring] --> Broker
        Broker -->|Real-time| B5[Security]
        Broker -->|Real-time| B6[Notifications]
        Broker -->|Real-time| CQRS[CQRS Read Models]
    end
```

- Гибкость
    - Чтобы добавить новый сервис мониторинга, нужно менять конфигурацию Camel, тестировать всю шину, согласовывать с командой DWH. Изменение занимает 2-3 недели
    - При новом подходе изменения будут занимать несколько часов
- Масштабируемость
    - При пиковых нагрузках (конец месяца, чёрная пятница) Camel начинает тормозить, DWH не успевает обрабатывать batch-загрузки. Приходится увеличивать ресурсы в 3-5 раз
    - В новом подходе возможно автоматическое горизонтальное масштабирование
- Скорость реакции
    - При сбое инфраструктуры простой мог занимать до 25 минут ожидания
    - В новой системе, благодаря event-driven подходы реакция может составить ~ 10 секунд