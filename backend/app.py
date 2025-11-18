from flask import Flask, request, jsonify
from flask_cors import CORS # Import CORS
from database import init_db, get_db_connection
import hashlib
import sqlite3 # Import sqlite3 for IntegrityError

app = Flask(__name__)
CORS(app) # Enable CORS for all routes
with app.app_context():
    init_db()
def hash_password(password):
    return hashlib.sha256(password.encode()).hexdigest()

@app.route('/')
def index():
    return "Sneaker app backend on"

# User Authentication
@app.route('/signup', methods=['POST'])
def signup():
    data = request.get_json()
    username = data.get('username')
    password = data.get('password')

    if not username or not password:
        return jsonify({'error': 'Username and password are required'}), 400

    hashed_password = hash_password(password)

    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("INSERT INTO users (username, password) VALUES (?, ?)", (username, hashed_password))
        conn.commit()
        return jsonify({'message': 'User registered successfully'}), 201
    except sqlite3.IntegrityError:
        return jsonify({'error': 'Username already exists'}), 409
    finally:
        conn.close()

@app.route('/login', methods=['POST'])
def login():
    data = request.get_json()
    username = data.get('username')
    password = data.get('password')

    if not username or not password:
        return jsonify({'error': 'Username and password are required'}), 400

    hashed_password = hash_password(password)

    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("SELECT id FROM users WHERE username = ? AND password = ?", (username, hashed_password))
        user = cursor.fetchone()

        if user:
            return jsonify({'message': 'Login successful', 'user_id': user['id']}), 200
        else:
            return jsonify({'error': 'Invalid username or password'}), 401
    finally:
        conn.close()

@app.route('/products', methods=['GET'])
def get_products():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM products")
    products = cursor.fetchall()
    conn.close()
    return jsonify([dict(product) for product in products])

@app.route('/products/<int:product_id>', methods=['GET'])
def get_product(product_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM products WHERE id = ?", (product_id,))
    product = cursor.fetchone()
    conn.close()
    if product:
        return jsonify(dict(product))
    return jsonify({'error': 'Product not found'}), 404

@app.route('/products', methods=['POST'])
def add_product():
    data = request.get_json()
    name = data.get('name')
    description = data.get('description')
    price = data.get('price')
    image_url = data.get('image_url')

    if not name or not price:
        return jsonify({'error': 'Name and price are required'}), 400

    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("INSERT INTO products (name, description, price, image_url) VALUES (?, ?, ?, ?)",
                       (name, description, price, image_url))
        conn.commit()
        return jsonify({'message': 'Product added successfully', 'id': cursor.lastrowid}), 201
    finally:
        conn.close()

@app.route('/cart/<int:user_id>', methods=['GET'])
def get_cart(user_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT ci.id, p.id AS product_id, p.name, p.price, p.image_url, ci.quantity
        FROM cart_items ci
        JOIN products p ON ci.product_id = p.id
        WHERE ci.user_id = ?
    """, (user_id,))
    cart_items = cursor.fetchall()
    conn.close()
    return jsonify([dict(item) for item in cart_items])

@app.route('/cart/<int:user_id>/add', methods=['POST'])
def add_to_cart(user_id):
    data = request.get_json()
    product_id = data.get('product_id')
    quantity = data.get('quantity', 1)

    if not product_id:
        return jsonify({'error': 'Product ID is required'}), 400

    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM cart_items WHERE user_id = ? AND product_id = ?", (user_id, product_id))
        existing_item = cursor.fetchone()

        if existing_item:
            new_quantity = existing_item['quantity'] + quantity
            cursor.execute("UPDATE cart_items SET quantity = ? WHERE id = ?", (new_quantity, existing_item['id']))
        else:
            cursor.execute("INSERT INTO cart_items (user_id, product_id, quantity) VALUES (?, ?, ?)",
                           (user_id, product_id, quantity))
        conn.commit()
        return jsonify({'message': 'Item added to cart successfully'}), 201
    finally:
        conn.close()

@app.route('/cart/<int:user_id>/update/<int:cart_item_id>', methods=['PUT'])
def update_cart_item(user_id, cart_item_id):
    data = request.get_json()
    quantity = data.get('quantity')

    if quantity is None or quantity < 1:
        return jsonify({'error': 'Quantity must be a positive integer'}), 400

    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("UPDATE cart_items SET quantity = ? WHERE id = ? AND user_id = ?",
                       (quantity, cart_item_id, user_id))
        conn.commit()
        if cursor.rowcount == 0:
            return jsonify({'error': 'Cart item not found or does not belong to user'}), 404
        return jsonify({'message': 'Cart item updated successfully'}), 200
    finally:
        conn.close()

@app.route('/cart/<int:user_id>/remove/<int:cart_item_id>', methods=['DELETE'])
def remove_from_cart(user_id, cart_item_id):
    conn = get_db_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("DELETE FROM cart_items WHERE id = ? AND user_id = ?", (cart_item_id, user_id))
        conn.commit()
        if cursor.rowcount == 0:
            return jsonify({'error': 'Cart item not found or does not belong to user'}), 404
        return jsonify({'message': 'Item removed from cart successfully'}), 200
    finally:
        conn.close()

if __name__ == '__main__':
    app.run(debug=True)
