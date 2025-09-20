#!/bin/bash

# ===== 專案路徑設定 =====
PROJECT_ROOT=~/WEB-System   # 這裡改成你的專案路徑
BACKEND_PID_FILE=$PROJECT_ROOT/backend.pid
FRONTEND_PID_FILE=$PROJECT_ROOT/frontend.pid

# ===== 停止後端 =====
if [ -f "$BACKEND_PID_FILE" ]; then
  backend_pid=$(cat "$BACKEND_PID_FILE")
  if ps -p $backend_pid > /dev/null; then
    echo "Stopping backend (PID: $backend_pid)..."
    kill $backend_pid
  else
    echo "Backend PID $backend_pid not running. Trying fallback..."
  fi
  rm -f "$BACKEND_PID_FILE"
else
  echo "No backend PID file found. Trying fallback..."
fi

# ===== 停止前端 =====
if [ -f "$FRONTEND_PID_FILE" ]; then
  frontend_pid=$(cat "$FRONTEND_PID_FILE")
  if ps -p $frontend_pid > /dev/null; then
    echo "Stopping frontend (PID: $frontend_pid)..."
    kill $frontend_pid
  else
    echo "Frontend PID $frontend_pid not running. Trying fallback..."
  fi
  rm -f "$FRONTEND_PID_FILE"
else
  echo "No frontend PID file found. Trying fallback..."
fi

# ===== Fallback：強制 kill 殘留的專案程序 =====
echo "Checking for remaining $PROJECT_ROOT processes..."
ps -ef | grep "$(basename $PROJECT_ROOT)" | grep -v grep | awk '{print $2}' | while read pid; do
  echo "Force killing process PID: $pid"
  kill -9 $pid
done

echo "Stop completed for project at $PROJECT_ROOT."


