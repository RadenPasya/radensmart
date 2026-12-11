from fastapi import FastAPI

from app.config import settings
from app.api.routes.health import router as health_router
from app.api.routes.products import router as products_router

app = FastAPI(
    title=settings.app_name,
    description="Radensmart digital-commerce API",
    version="0.1.0",
)

app.include_router(health_router)
app.include_router(products_router)


@app.get("/", tags=["General"])
async def root() -> dict[str, str]:
    return {
        "application": "Radensmart",
        "status": "running",
        "docs": "/docs",
    }
