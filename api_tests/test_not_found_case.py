import requests

BASE_URL = "https://reqres.in/api"
API_KEY = "reqres-free-v1"
headers = {
    "X-Api-Key": API_KEY
}

def test_get_user_profile_not_found():

    print("--- Running Test: Get user profile but user not found ---")

    user_id_not_found = 1234
    full_url = f"{BASE_URL}/users/{user_id_not_found}"
    response = requests.get(full_url, headers=headers)

    print(f"Status Code ที่ได้รับ: {response.status_code}")
    assert response.status_code == 404, f"Expected 404, but got {response.status_code}"
    
    response_body = response.json()
    assert response_body == {}, f"Expected empty JSON object {{}}, but got {response_body}"

    print("PASS: Status code is 404 and body is empty as expected.")

if __name__ == "__main__":
    try:
        test_get_user_profile_not_found()
        print(f"\nNOT FOUND CASE PASSED!")
    except AssertionError as e:
        print(f"\nFAILED: {e}")