from pydantic import BaseModel, field_validator


class DoctorMatchResponse(BaseModel):
    id: str
    user_id: str
    full_name: str
    specialty: str
    cnom_number: str
    languages: list[str]
    is_available: bool
    photo_url: str | None = None
    match_reason: str

    @field_validator("id", "user_id", mode="before")
    @classmethod
    def convert_uuid(cls, v):
        return str(v)


class DoctorMatchListResponse(BaseModel):
    doctors: list[DoctorMatchResponse]
    total: int
