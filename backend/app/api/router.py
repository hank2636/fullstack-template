from fastapi import APIRouter
from app.core.config import settings
from app.api.routes import gallery, case_studies, services, tutorials, notes, contact

api_router = APIRouter()

if settings.ENVIRONMENT == "local":
    api_router.include_router(gallery.router, prefix="/gallery", tags=["Gallery"])
    api_router.include_router(case_studies.router, prefix="/case-studies", tags=["Case Studies"])
    api_router.include_router(services.router, prefix="/services", tags=["Services"])
    api_router.include_router(tutorials.router, prefix="/tutorials", tags=["Tutorials"])
    api_router.include_router(notes.router, prefix="/notes", tags=["Notes"])
    api_router.include_router(contact.router, prefix="/contact", tags=["Contact"])
