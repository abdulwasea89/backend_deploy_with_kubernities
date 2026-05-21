from blazzer.db import creates_db_and_tables
from fastapi import FastAPI
from blazzer.routes import pokemon
from contextlib import asynccontextmanager


@asynccontextmanager
async def lifespan(_:FastAPI):
    creates_db_and_tables()
    yield

app = FastAPI(lifespan=lifespan)
app.include_router(pokemon.router)