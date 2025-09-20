from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

from app.api.router import api_router
from app.core.config import settings

# 建立 FastAPI 實例
app = FastAPI(
    title=settings.PROJECT_NAME,
    version="1.0.0",
    description="簡述專案功能",
)

# -------------------------
# CORS 設定
# -------------------------
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.all_cors_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# -------------------------
# 包含 API Router
# -------------------------
app.include_router(api_router, prefix=settings.API_V1_STR)

# -------------------------
# 靜態檔案掛載
# -------------------------
app.mount(
    "/static/gallery",
    StaticFiles(directory=settings.UPLOAD_GALLERY_DIR),
    name="gallery"
)

app.mount(
    "/static/case_studies",
    StaticFiles(directory=settings.UPLOAD_CASES_DIR),
    name="case_studies"
)

app.mount(
    "/static/misc",
    StaticFiles(directory=settings.UPLOAD_MISC_DIR),
    name="misc"
)
