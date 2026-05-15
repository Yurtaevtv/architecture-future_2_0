# VM Module for Yandex Cloud

## Описание
Универсальный модуль для создания виртуальных машин в Yandex Cloud

## Требования
- Yandex Cloud Provider
- Установка ssh ключа(пример есть в директории _Security)
- Запустить идентификацию Yandex Cloud
    - В Переменных окружения должны быть YC_CLOUD_ID, YC_FOLDER_ID, YC_TOKEN
    - Чтобы получить эти токены, нужно:
        - выполнить идентификацию с помощью команды 
        ```
        yc init --username=<Почта>
        ```
        - Заолнить переменные окружения: 
        ```
        export YC_TOKEN=$(yc iam create-token)
        export YC_CLOUD_ID=$(yc config get cloud-id)
        export YC_FOLDER_ID=$(yc config get folder-id)
        ```

## Входные параметры

| Имя | Тип | Обязательный | Описание | Значение по умолчанию |
|-----|-----|--------------|----------|----------------------|
| vm_name | string | да | Имя ВМ | - |
| cpu_cores | number | нет | Количество CPU ядер | 2 |
| ram_gb | number | нет | Объем RAM в GB | 4 |
| disk_size_gb | number | нет | Размер boot диска в GB | 20 |
| disk_type | string | нет | Тип диска | "network-ssd" |
| subnet_id | string | да | ID подсети | - |
| public_ip | bool | нет | Назначать публичный IP | false |
| ssh_public_key | string | да | SSH публичный ключ | - |
| environment | string | да | Окружение | - |
| zone | string | нет | Зона доступности | "ru-central1-a" |

## Выходные значения

| Имя | Описание |
|-----|----------|
| vm_id | ID созданной ВМ |
| vm_public_ip | Публичный IP адрес |
| vm_private_ip | Приватный IP адрес |
| boot_disk_id | ID boot диска |
| vm_fqdn | FQDN ВМ |
