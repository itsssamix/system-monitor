#!/bin/bash

#criar pasta de logs se não existir
mkdir -p logs

#caminho do arquivo de log
LOG_FILE="logs/system_log.txt"

#criação do timestamp e formatação de data
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

#coletar dados do cpu
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}')
RAM_USAGE=$(free -m | awk '/Mem:/ {printf("%.2f%%", $3/$2*100)}')
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

#escrever no log
echo "[$TIMESTAMP] CPU: $CPU_USAGE | RAM: $RAM_USAGE | DISCO: $DISK_USAGE" >> "$LOG_FILE"

#alerta opcional: CPU acima de 80%
CPU_VALUE=${CPU_USAGE%\%}
if (( $(echo "$CPU_VALUE > 80" | bc -l) )); then
    echo "⚠️ ALERTA: CPU acima de 80%! ($CPU_USAGE)"
fi