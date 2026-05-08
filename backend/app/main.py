from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
<<<<<<< HEAD
from fastapi.responses import JSONResponse
from app.routers import auth, triage
=======
from app.routers import auth, doctors, triage
>>>>>>> 2019e05e0adb15fad78cfc28894a090db7bd8f25
from app.core.config import get_settings
from app.db.base import engine, Base
import traceback

# Import des modèles — OBLIGATOIRE pour que create_all les connaisse
from app.models.user import User, Doctor, RefreshToken
from app.models.triage import Triage

settings = get_settings()

app = FastAPI(
    title="KërDoctor API",
    version="1.0.0",
    docs_url="/docs" if settings.app_env == "development" else None,
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    print(f"ERREUR CRITIQUE: {str(exc)}")
    traceback.print_exc()
    return JSONResponse(
        status_code=500,
        content={"detail": "Internal Server Error", "error": str(exc)},
    )

@app.on_event("startup")
async def startup():
    # Crée toutes les tables automatiquement au démarrage
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)
    print("Base de données synchronisée !")

app.include_router(auth.router, prefix="/api/v1")
app.include_router(doctors.router, prefix="/api/v1")
app.include_router(triage.router, prefix="/api/v1")

@app.get("/health")
async def health():
<<<<<<< HEAD
    return {"status": "ok", "env": settings.app_env}
=======
    """
    Endpoint de vérification — Railway l'utilise pour savoir si l'app tourne.
    """
    return {"status": "ok", "env": settings.app_env}
>>>>>>> 2019e05e0adb15fad78cfc28894a090db7bd8f25
