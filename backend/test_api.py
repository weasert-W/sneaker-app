import requests
import json

BASE_URL = "http://127.0.0.1:5000"

def test_signup(username, password):
    url = f"{BASE_URL}/signup"
    headers = {"Content-Type": "application/json"}
    data = {"username": username, "password": password}
    response = requests.post(url, headers=headers, data=json.dumps(data))
    print(f"Signup Response ({username}): {response.status_code} - {response.json()}")
    return response

def test_login(username, password):
    url = f"{BASE_URL}/login"
    headers = {"Content-Type": "application/json"}
    data = {"username": username, "password": password}
    response = requests.post(url, headers=headers, data=json.dumps(data))
    print(f"Login Response ({username}): {response.status_code} - {response.json()}")
    return response

def test_add_product(name, description, price, image_url):
    url = f"{BASE_URL}/products"
    headers = {"Content-Type": "application/json"}
    data = {
        "name": name,
        "description": description,
        "price": price,
        "image_url": image_url
    }
    response = requests.post(url, headers=headers, data=json.dumps(data))
    print(f"Add Product Response ({name}): {response.status_code} - {response.json()}")
    return response

def test_get_products():
    url = f"{BASE_URL}/products"
    response = requests.get(url)
    print(f"Get Products Response: {response.status_code} - {response.json()}")
    return response

def test_add_to_cart(user_id, product_id, quantity=1):
    url = f"{BASE_URL}/cart/{user_id}/add"
    headers = {"Content-Type": "application/json"}
    data = {"product_id": product_id, "quantity": quantity}
    response = requests.post(url, headers=headers, data=json.dumps(data))
    print(f"Add to Cart Response (User {user_id}, Product {product_id}): {response.status_code} - {response.json()}")
    return response

def test_get_cart(user_id):
    url = f"{BASE_URL}/cart/{user_id}"
    response = requests.get(url)
    print(f"Get Cart Response (User {user_id}): {response.status_code} - {response.json()}")
    return response

if __name__ == "__main__":
    print("--- Testing Signup ---")
    signup_response = test_signup("testuser", "testpassword")
    if signup_response.status_code == 201:
        print("Signup successful for testuser.")
    elif signup_response.status_code == 409:
        print("testuser already exists, proceeding with existing user.")
    else:
        print("Signup failed.")

    print("\n--- Testing Login ---")
    login_response = test_login("testuser", "testpassword")
    user_id = None
    if login_response.status_code == 200:
        user_id = login_response.json().get('user_id')
        print(f"Login successful for testuser. User ID: {user_id}")
    else:
        print("Login failed for testuser.")

    print("\n--- Testing Add Product ---")
    add_product_response = test_add_product("Sneaker X", "A cool sneaker", 120.00, "http://example.com/sneakerx.jpg")
    product_id = None
    if add_product_response.status_code == 201:
        product_id = add_product_response.json().get('id')
        print(f"Product 'Sneaker X' added. Product ID: {product_id}")
    else:
        print("Add product failed.")

    print("\n--- Testing Get Products ---")
    test_get_products()

    if user_id and product_id:
        print("\n--- Testing Add to Cart ---")
        test_add_to_cart(user_id, product_id, 2)

        print("\n--- Testing Get Cart ---")
        test_get_cart(user_id)
    else:
        print("\nSkipping cart tests due to missing user_id or product_id.")
