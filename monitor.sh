#!/bin/bash

# ===== 通用變數設定 =====
PROJECT_ROOT=~/WEB-System   # 可以改成 $1 參數，傳不同專案路徑
BACKEND_DIR=$PROJECT_ROOT/backend
FRONTEND_DIR=$PROJECT_ROOT/frontend
LOG_DIR=$PROJECT_ROOT/logs
PID_DIR=$PROJECT_ROOT

BACKEND_PORT=8989
FRONTEND_PORT=1717
BACKEND_PID_FILE=$PID_DIR/backend.pid
FRONTEND_PID_FILE=$PID_DIR/frontend.pid

# ===== 後端檢查 =====
if ! sudo lsof -i :$BACKEND_PORT > /dev/null; then
    echo "後端 (port $BACKEND_PORT) 未啟動，重新啟動中..."
    cd $BACKEND_DIR
    source .venv/bin/activate
    nohup fastapi dev app/main.py --port $BACKEND_PORT --host 0.0.0.0 > $LOG_DIR/backend.log 2>&1 &
    echo $! > $BACKEND_PID_FILE
else
    echo "後端 (port $BACKEND_PORT) 已啟動"
fi

# ===== 前端檢查 =====
if ! sudo lsof -i :$FRONTEND_PORT > /dev/null; then
    echo "前端 (port $FRONTEND_PORT) 未啟動，重新啟動中..."
    cd $FRONTEND_DIR
    nohup npm run dev > $LOG_DIR/frontend.log 2>&1 &
    echo $! > $FRONTEND_PID_FILE
else
    echo "前端 (port $FRONTEND_PORT) 已啟動"
fi

