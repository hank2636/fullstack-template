from fastapi import APIRouter, HTTPException
from typing import List
from app.models import Gallery  # 對應 SQLModel ORM
from app.schemas import GalleryCreate, GalleryRead  # Pydantic schemas
from app.core.db import get_session
from sqlmodel import Session, select

router = APIRouter()

# -------------------------
# 取得所有輪播圖 / 生活照
# -------------------------
@router.get("/", response_model=List[GalleryRead])
def get_gallery(session: Session = get_session()):
    """
    取得所有圖片/影片，依 order_idx 排序。
    """
    statement = select(Gallery).order_by(Gallery.order_idx)
    results = session.exec(statement).all()
    return results

# -------------------------
# 新增圖片/影片（管理者用）
# -------------------------
@router.post("/", response_model=GalleryRead)
def create_gallery(item: GalleryCreate, session: Session = get_session()):
    """
    新增一筆圖片/影片資料。
    """
    db_item = Gallery.from_orm(item)
    session.add(db_item)
    session.commit()
    session.refresh(db_item)
    return db_item

# -------------------------
# 取得單筆
# -------------------------
@router.get("/{gallery_id}", response_model=GalleryRead)
def get_gallery_item(gallery_id: int, session: Session = get_session()):
    item = session.get(Gallery, gallery_id)
    if not item:
        raise HTTPException(status_code=404, detail="Gallery item not found")
    return item
