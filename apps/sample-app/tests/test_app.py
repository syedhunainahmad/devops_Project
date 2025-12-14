import pytest

from app import app as flask_app


@pytest.fixture
def client():
    with flask_app.test_client() as c:
        yield c


def test_index(client):
    rv = client.get("/")
    assert rv.status_code == 200
    assert b"DevOps Project" in rv.data or b"Hello from DevOps Project" in rv.data
