-- Seed Admin User (password: Admin@1234 — auto BCrypt-encoded at startup by AdminService)
-- Uses MERGE so it won't duplicate on restart
MERGE INTO ADMIN (admin_id, username, password)
KEY(admin_id)
VALUES ('ADMIN001', 'Admin', 'Admin@1234');

-- Seed 17 products — each with its own unique generated image
MERGE INTO PRODUCT (product_name, product_image, product_price, product_category, product_description, quantity_available, product_status, is_deleted)
KEY(product_name)
VALUES

-- Electronics
('Laptop Pro 15',       'assets/products/laptop_pro_15.png',       75000.00, 'Electronics', 'High performance laptop with 15-inch display, Intel Core i7, 16GB RAM, 512GB SSD', 10, 'Active', FALSE),
('Wireless Headphones', 'assets/products/wireless_headphones.png', 3500.00,  'Electronics', 'Noise cancelling Bluetooth headphones with 30-hour battery life', 25, 'Active', FALSE),
('Smartphone X12',      'assets/products/smartphone_x12.png',      45000.00, 'Electronics', 'Latest flagship with 5G support, 128GB storage and 108MP camera', 5,  'Active', FALSE),
('Gaming Mouse',        'assets/products/gaming_mouse.png',        1299.00,  'Electronics', 'Precision RGB gaming mouse with 16000 DPI optical sensor and 7 programmable buttons', 30, 'Active', FALSE),
('Mechanical Keyboard', 'assets/products/mechanical_keyboard.png', 4500.00,  'Electronics', 'Compact TKL mechanical keyboard with RGB backlit keys and tactile switches', 15, 'Active', FALSE),
('Smartwatch Pro',      'assets/products/smartwatch.png',          8999.00,  'Electronics', 'Round AMOLED smartwatch with heart rate monitor, GPS and 7-day battery life', 20, 'Active', FALSE),
('Bluetooth Speaker',   'assets/products/bluetooth_speaker.png',   2199.00,  'Electronics', 'Portable waterproof Bluetooth speaker with 360-degree sound and 12-hour playtime', 18, 'Active', FALSE),

-- Fashion
('Cotton T-Shirt',      'assets/products/cotton_tshirt.png',       599.00,   'Fashion', 'Comfortable 100% cotton t-shirt available in multiple colors, pre-shrunk fabric', 50, 'Active', FALSE),
('Running Shoes',       'assets/products/running_shoes.png',       2999.00,  'Fashion', 'Lightweight running shoes with cushioned sole, breathable mesh upper, anti-skid grip', 30, 'Active', FALSE),
('Denim Jacket',        'assets/products/denim_jacket.png',        1899.00,  'Fashion', 'Classic medium-wash denim jacket with button front, two chest pockets, unisex fit', 22, 'Active', FALSE),

-- Stationary
('Notebook Set',        'assets/products/notebook_set.png',        149.00,   'Stationary', 'Pack of 5 ruled A4 spiral notebooks with 200 pages each and sturdy hard cover', 100, 'Active', FALSE),
('Ballpoint Pens',      'assets/products/ballpoint_pens.png',      49.00,    'Stationary', 'Pack of 10 smooth-writing ballpoint pens in blue, black and red ink', 200, 'Active', FALSE),

-- Home Decor
('Decorative Lamp',     'assets/products/decorative_lamp.png',     1299.00,  'Home Decor', 'Modern LED decorative lamp, touch dimmer, 3 color temperature modes for living room', 15, 'Active', FALSE),
('Wall Clock',          'assets/products/wall_clock.png',          799.00,   'Home Decor', 'Elegant wooden wall clock with Roman numeral face, silent sweep mechanism, 30cm dia', 20, 'Active', FALSE),
('Coffee Mug Set',      'assets/products/coffee_mug_set.png',      499.00,   'Home Decor', 'Set of 6 premium ceramic coffee mugs in earthy tones, microwave and dishwasher safe', 0,  'Active', FALSE),

-- Sports
('Yoga Mat',            'assets/products/yoga_mat.png',            799.00,   'Sports', 'Extra-thick 6mm non-slip yoga mat with alignment lines and carry strap, eco-friendly TPE', 40, 'Active', FALSE),
('Water Bottle 1L',     'assets/products/water_bottle.png',        649.00,   'Sports', '1-litre vacuum insulated stainless steel bottle, keeps cold 24h and hot 12h', 55, 'Active', FALSE);
