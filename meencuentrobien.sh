#!/bin/bash
export PYTHONUNBUFFERED=1
# 4 horas
export ASKING_TIME=14400
# 1 hora
export SHOWER_TIME=3600
# 20 min
export ANSWER_TIME=1200
# 9 horas
export BED_TIME=32400
# 1 min
export CHECK_TIME=60
export DB_FILE=/home/ranita/meencuentrobien.db
export TELEGRAM_TOKEN=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

./venv/bin/python3 ./bot.py
