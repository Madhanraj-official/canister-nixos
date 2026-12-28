from fastapi import APIRouter

router = APIRouter(
    prefix="/{{*file_name*}}",
    tags=["{{*file_name*}}"]
)

@router.get("/")
async def get_items():
    # {{*cursor*}}
    return []
{{*end*}}