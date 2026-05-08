from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

from app.routers import auth, doctors, triage
from app.core.config import get_settings

import traceback

settings = get_settings()

app = FastAPI(
    title="KërDoctor API",
    version="1.0.0",
    docs_url="/docs" if settings.app_env == "development" else None,
)

# Configuration CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Gestion globale des erreurs
@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    print(f"ERREUR CRITIQUE: {str(exc)}")
    traceback.print_exc()

    return JSONResponse(
        status_code=500,
        content={
            "detail": "Internal Server Error",
            "error": str(exc),
        },
    )

# Startup
@app.on_event("startup")
async def startup():
    print("Application démarrée !")


# Routes API
app.include_router(auth.router, prefix="/api/v1")
app.include_router(doctors.router, prefix="/api/v1")
app.include_router(triage.router, prefix="/api/v1")


# Health Check Railway
@app.get("/health")
async def health():
    return {
        "status": "ok",
        "env": settings.app_env,
    }