#!/bin/bash

# ===== 專案路徑設定 =====
PROJECT_ROOT=~/WEB-System   # 這裡改成你的專案路徑
BACKEND_DIR=$PROJECT_ROOT/backend
FRONTEND_DIR=$PROJECT_ROOT/frontend
LOG_DIR=$PROJECT_ROOT/logs
PID_DIR=$PROJECT_ROOT

# ===== 啟動後端 =====
cd $BACKEND_DIR
source .venv/bin/activate
nohup fastapi dev app/main.py --port 8989 --host 0.0.0.0 > $LOG_DIR/backend.log 2>&1 &
# 如果要用正式 run 指令，把上面註解掉，改成下面這行：
# nohup fastapi run app/main.py --port 8989 --host 0.0.0.0 > $LOG_DIR/backend.log 2>&1 &
echo $! > $PID_DIR/backend.pid

# ===== 啟動前端 =====
cd $FRONTEND_DIR
nohup npm run dev > $LOG_DIR/frontend.log 2>&1 &
echo $! > $PID_DIR/frontend.pid

