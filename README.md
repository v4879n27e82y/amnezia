# AmneziaWG / WARP конфиги

> Репозиторий обновляется каждый месяц: конфиги и эндпоинты перегенерируются заново. Следи за коммитами в `main`.

## Установка

Установщики лежат в репозитории через Git LFS (EXE больше лимита GitHub на обычный файл — 100 МБ) и дублируются в релизе. При клонировании выполни `git lfs pull`. Прямые ссылки из релиза:

- Windows x64: https://github.com/v4879n27e82y/amnezia/releases/download/installers-5.1.1.10/AmneziaVPN-5.1.1.10-Windows-x64.exe
- Android 11+ ARM64: https://github.com/v4879n27e82y/amnezia/releases/download/installers-5.1.1.10/AmneziaVPN-5.1.1.10-Android-arm64.apk

Релиз: https://github.com/v4879n27e82y/amnezia/releases/tag/installers-5.1.1.10
Официальный источник: https://github.com/amnezia-vpn/amnezia-client/releases/tag/5.1.1.10

24 конфига в папке `Канада-конфиги(универсальные кфг)`, по одному на каждый ACTIVE endpoint из Endpoint Lab.

## Источник

- Эндпоинты: `https://awgconfig.com/api/lab`, статус ACTIVE, проверка WireGuard handshake + HTTPS.
- Конфиги: локальный `amnezia-config-gen 3.2.4`, `/api/warp?mode=awg2&ipv6=1&peerEndpoint=<ip>:<port>`.

## Параметры

- AmneziaWG 2.0 WARP-safe: `I1` uppercase, `S1..S4 = 0`, `H1..H4 = 1..4`, `MTU = 1280`.
- Полный туннель: `AllowedIPs = 0.0.0.0/0, ::/0`.
- У каждого файла свой ключ, файлы названы по эндпоинту `Конфиг-IP-порт.conf`.

## Про страну

Все адреса `162.159.192.x` принадлежат Cloudflare. GeoIP (ip-api.com) определяет их как Канада, Торонто. Это anycast: реальный выход зависит от маршрутизации до ближайшего Point of Presence и геолокацией из другой сети может отличаться.

## LTE

Отдельные папки с пометкой `(для-телефонов)` — по одному конфигу на `tel.*` сервер:

| Папка | Endpoint |
| --- | --- |
| `LTE-Финляндия(для-телефонов)` | `144.31.28.209:3138` |
| `LTE-Польша(для-телефонов)` | `45.192.12.193:987` |
| `LTE-Германия(для-телефонов)` | `217.60.183.64:890` |

Конфиги сгенерированы тем же инструментом с `mobile=1`: `Jc=3`, `Jmin=64`, `Jmax=128`, только IPv4. Лежат отдельно от универсальных конфигов. Эндпоинты `llimonix` могут требовать регистрации в Telegram-боте генератора.

## Обновление

Положи новые `.conf` в свою рабочую папку `C:\Users\sev3r\OneDrive\Desktop\amnezia` и запусти в этой папке репозитория:

```
powershell -ExecutionPolicy Bypass -File .\update-configs.ps1
```

Скрипт скопирует конфиги, сделает коммит с датой и запушит в `main`. Установщики в репозиторий не попадут.
