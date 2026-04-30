from flask import Flask, render_template, request, redirect, url_for, session, jsonify
import sqlite3
from werkzeug.security import generate_password_hash, check_password_hash
from functools import wraps
import os
import json

app = Flask(__name__)
app.config['SECRET_KEY'] = 'change-me-please'  # Replace with secure random key in production
DATABASE = 'store.db'

# Add custom Jinja filter for JSON parsing
@app.template_filter('parse_json')
def parse_json(value):
    try:
        return json.loads(value)
    except (json.JSONDecodeError, TypeError):
        return {}


def get_db():
    conn = sqlite3.connect(DATABASE)
    conn.row_factory = sqlite3.Row
    return conn


def init_db():
    with app.app_context():
        conn = get_db()
        with open('schema.sql', 'r', encoding='utf-8') as f:
            conn.executescript(f.read())
        conn.commit()
        conn.close()


def login_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            return redirect(url_for('login', next=request.url))
        return f(*args, **kwargs)
    return decorated_function


@app.route('/')
def home():
    conn = get_db()
    items = conn.execute('SELECT * FROM items').fetchall()
    featured_items = conn.execute('SELECT * FROM items WHERE is_featured = 1').fetchall()
    conn.close()
    return render_template('home.html', items=items, featured_items=featured_items)


@app.route('/item/<int:item_id>')
def item_detail(item_id):
    conn = get_db()
    item = conn.execute('SELECT * FROM items WHERE id=?', (item_id,)).fetchone()
    conn.close()
    if item is None:
        return "Item not found", 404
    return render_template('item.html', item=item)


@app.route('/signup', methods=['GET', 'POST'])
def signup():
    if request.method == 'POST':
        username = request.form['username'].strip()
        email = request.form['email'].strip().lower()
        password_raw = request.form['password']
        password_hash = generate_password_hash(password_raw)
        conn = get_db()
        try:
            conn.execute('INSERT INTO users (username, email, password) VALUES (?,?,?)',
                         (username, email, password_hash))
            conn.commit()
            user_id = conn.execute('SELECT id FROM users WHERE username=?', (username,)).fetchone()['id']
        except sqlite3.IntegrityError:
            conn.close()
            return render_template('signup.html', error="Username or email already exists")
        conn.close()
        session['user_id'] = user_id
        session['username'] = username
        session.setdefault('cart', {})
        return redirect(url_for('home'))
    return render_template('signup.html')


@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form['username'].strip()
        password = request.form['password']
        conn = get_db()
        user = conn.execute('SELECT * FROM users WHERE username=?', (username,)).fetchone()
        conn.close()
        if user and check_password_hash(user['password'], password):
            session['user_id'] = user['id']
            session['username'] = user['username']
            session.setdefault('cart', {})
            return redirect(url_for('home'))
        else:
            return render_template('login.html', error="Invalid username or password")
    return render_template('login.html')


@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('home'))


@app.route('/cart')
@login_required
def cart():
    cart_session = session.get('cart', {})
    if not cart_session:
        return render_template('cart.html', items=[], total=0)

    conn = get_db()
    item_ids = tuple(map(int, cart_session.keys()))
    placeholder = ','.join('?' * len(item_ids))
    query = f'SELECT * FROM items WHERE id IN ({placeholder})'
    items_db = conn.execute(query, item_ids).fetchall()
    conn.close()

    items = []
    total = 0
    for item in items_db:
        qty = cart_session.get(str(item['id']), 0)
        subtotal = qty * item['price']
        total += subtotal
        items.append({
            'id': item['id'],
            'name': item['name'],
            'price': item['price'],
            'description': item['description'],
            'image_url': item['image_url'],
            'qty': qty,
            'subtotal': subtotal
        })

    return render_template('cart.html', items=items, total=total)


# --------- CART API ENDPOINTS ---------

@app.route('/api/cart/add', methods=['POST'])
@login_required
def add_to_cart():
    data = request.get_json()
    item_id = str(data.get('item_id'))
    quantity = int(data.get('quantity', 1))
    cart_session = session.get('cart', {})
    cart_session[item_id] = cart_session.get(item_id, 0) + quantity
    session['cart'] = cart_session
    return jsonify({'status': 'success', 'cart': cart_session})


@app.route('/api/cart/remove', methods=['POST'])
@login_required
def remove_from_cart():
    data = request.get_json()
    item_id = str(data.get('item_id'))
    cart_session = session.get('cart', {})
    cart_session.pop(item_id, None)
    session['cart'] = cart_session
    return jsonify({'status': 'success', 'cart': cart_session})


@app.route('/api/cart/update', methods=['POST'])
@login_required
def update_cart():
    data = request.get_json()
    item_id = str(data.get('item_id'))
    quantity = int(data.get('quantity', 1))
    cart_session = session.get('cart', {})
    if quantity <= 0:
        cart_session.pop(item_id, None)
    else:
        cart_session[item_id] = quantity
    session['cart'] = cart_session
    return jsonify({'status': 'success', 'cart': cart_session})


# --------- MAIN ---------

if __name__ == '__main__':
    if not os.path.exists(DATABASE):
        init_db()
    app.run(debug=True, host='0.0.0.0', port=5000) 