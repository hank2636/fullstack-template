#!/bin/bash

# ===== 專案路徑設定 =====
PROJECT_ROOT=~/WEB-System   # 這裡換成你的專案路徑

STOP_SCRIPT=$PROJECT_ROOT/stop_kms.sh
START_SCRIPT=$PROJECT_ROOT/start_kms.sh

# 先呼叫 stop 腳本
$STOP_SCRIPT

# 等待 3 秒確保完全停止
sleep 3

# 重新啟動
$START_SCRIPT

echo "Restart completed for project at $PROJECT_ROOT."

