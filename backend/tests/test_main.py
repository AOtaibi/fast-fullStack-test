
from fastapi.testclient import TestClient
from unittest.mock import patch, MagicMock

from main import app, get_db

client = TestClient(app)

# Mock database dependency
def override_get_db():
    try:
        db = MagicMock()
        yield db
    finally:
        pass

app.dependency_overrides[get_db] = override_get_db

def test_read_users():
    with patch("crud.get_users") as mock_get_users:
        mock_get_users.return_value = [{"email": "test@example.com", "id": 1, "is_active": True, "items": []}]
        response = client.get("/users/")
        assert response.status_code == 200
        assert response.json() == [{"email": "test@example.com", "id": 1, "is_active": True, "items": []}]

def test_read_items():
    with patch("crud.get_items") as mock_get_items:
        mock_get_items.return_value = [{"title": "Test Item", "description": "A test item", "id": 1, "owner_id": 1}]
        response = client.get("/items/")
        assert response.status_code == 200
        assert response.json() == [{"title": "Test Item", "description": "A test item", "id": 1, "owner_id": 1}]
