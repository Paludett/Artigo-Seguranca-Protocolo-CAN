import can
import time

bus = can.interface.Bus(channel='vcan0', interface='socketcan')

# DEPENDENDO DA SEED MUDA O ID ARBITRARIO E A POSICAO QUE A DATA APARECE

# Forja velocidade máxima
msg_speed = can.Message(
    arbitration_id=0x6E8,
    data=[0x00, 0x00, 0x00, 0x00, 0x00, 0x38, 0x94],
    is_extended_id=False
)

# Forja seta para a direita
msg_turnSignal = can.Message(
    arbitration_id=0x2AE,
    data=[0x00, 0x00, 0x00, 0x00, 0x02],
    is_extended_id=False
)

# Manda repetidamente pra manter o valor no painel
for _ in range(50):
    bus.send(msg_speed)
    time.sleep(0.05)

for _ in range(10):
    bus.send(msg_turnSignal)
    time.sleep(0.10)

print("Velocidade forjada enviada.")
bus.shutdown()
