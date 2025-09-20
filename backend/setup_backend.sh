#!/bin/bash

# 確保在 backend/ 執行
cd "$(dirname "$0")"

echo "建立 FastAPI 專案基礎架構..."

# 建立 app 主要目錄
mkdir -p app/api/routes app/core app/utils app/static/gallery app/static/case_studies app/static/misc app/email_templates

# 移動 main.py
mv main.py app/main.py

# 建立必要檔案
touch app/__init__.py
touch app/main.py
touch app/models.py
touch app/schemas.py
touch app/crud.py

# api
touch app/api/__init__.py
touch app/api/deps.py
touch app/api/router.py
touch app/api/routes/__init__.py
touch app/api/routes/gallery.py
touch app/api/routes/case_studies.py
touch app/api/routes/services.py
touch app/api/routes/tutorials.py
touch app/api/routes/notes.py
touch app/api/routes/contact.py

# core
touch app/core/__init__.py
touch app/core/config.py
touch app/core/db.py
touch app/core/pg_engine.py
touch app/core/security.py
touch app/core/logging.py

# utils
touch app/utils/__init__.py
touch app/utils/email.py
touch app/utils/validators.py
touch app/utils/anti_spam.py

# email templates (至少放一個範例)
echo "<html><body><h2>新聯絡表單通知</h2></body></html>" > app/email_templates/contact_notification.html

# 建立空白 .env
touch .env

# 建立 SQL 檔
touch create_table.sql
touch create_pguser.sql

# 建立空白 README
touch README.md

# 建立 Jupyter Notebook (空白 JSON 結構)
cat > test_jupyter.ipynb <<EOL
{
 "cells": [],
 "metadata": {},
 "nbformat": 4,
 "nbformat_minor": 5
}
EOL

# 刪除 backend 內部 git 相關
rm -rf .git .gitignore

echo "FastAPI 架構 & 開發環境檔案建立完成！"

