import requests

BASE_URL = "https://reqres.in/api"
API_KEY = "reqres-free-v1"
headers = {
    "X-Api-Key": API_KEY
}

def test_get_user_profile_success():

    print("--- Running Test: Get user profile success ---")
    
    user_id = 12
    full_url = f"{BASE_URL}/users/{user_id}"
    response = requests.get(full_url, headers=headers)

    print(f"Status Code ที่ได้รับ: {response.status_code}")
    assert response.status_code == 200, f"Expected 200, but got {response.status_code}"
    
    response_body = response.json()
    user_data = response_body.get("data", {})
    
    expected_data = {
        "id": 12,
        "email": "rachel.howell@reqres.in",
        "first_name": "Rachel",
        "last_name": "Howell",
        "avatar": "https://reqres.in/img/faces/12-image.jpg"
    }

    for key, expected_value in expected_data.items():
        actual_value = user_data.get(key)
        print(f"Checking '{key}': Expected '{expected_value}', Got '{actual_value}'")
        assert actual_value == expected_value, f"Mismatch in '{key}'"

    print("PASS: All user data is correct.")


if __name__ == "__main__":
    try:
        test_get_user_profile_success()
        print(f"\nSUCCESS CASE PASSED!")
    except AssertionError as e:
        print(f"\nFAILED: {e}")