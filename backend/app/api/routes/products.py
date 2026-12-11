from fastapi import APIRouter

router = APIRouter(prefix="/api/v1/products", tags=["Products"])


@router.get("/")
async def list_products() -> dict:
    # Placeholder until the Supabase repository layer is implemented.
    return {
        "items": [],
        "count": 0,
        "message": "Product catalog endpoint is ready for implementation.",
    }
