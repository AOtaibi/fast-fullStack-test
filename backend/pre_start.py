
from sqlalchemy.orm import Session

import crud
import schemas
from database import SessionLocal, engine, Base

# Create tables
Base.metadata.create_all(bind=engine)

def init_db(db: Session) -> None:
    # Check if users exist
    users = crud.get_users(db, skip=0, limit=1)
    if not users:
        print("Creating initial data")
        user_in = schemas.UserCreate(
            email="test@example.com",
            password="password",
        )
        user = crud.create_user(db, user=user_in)

        item_in = schemas.ItemCreate(
            title="Test Item",
            description="This is a test item",
        )
        crud.create_user_item(db, item=item_in, user_id=user.id)
        print("Initial data created")
    else:
        print("Initial data already exists")

if __name__ == "__main__":
    print("Initializing database...")
    db = SessionLocal()
    init_db(db)
    db.close()
    print("Database initialization finished.")
