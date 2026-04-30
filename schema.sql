PRAGMA foreign_keys = ON;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL
);

-- Items table
CREATE TABLE IF NOT EXISTS items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price REAL NOT NULL,
    description TEXT,
    image_url TEXT,
    specifications TEXT,
    features TEXT,
    estimated_delivery INTEGER DEFAULT 3,
    is_featured BOOLEAN DEFAULT 0,
    discount_percentage INTEGER DEFAULT 20
);

-- Sample products
INSERT INTO items (name, price, description, image_url, specifications, features, estimated_delivery, is_featured, discount_percentage) VALUES

-- Headphones (8)
('Headphones Alpha', 149.99, 'Immersive over-ear headphones with deep bass and crisp highs.', 'img/headphone_1.jpg',
'{"Driver Size": "40mm", "Frequency Response": "20Hz-20kHz", "Impedance": "32 ohms", "Battery Life": "30 hours", "Weight": "250g", "Bluetooth": "5.0"}',
'["Active Noise Cancellation", "Ambient Sound Mode", "Touch Controls", "Voice Assistant Support", "Multipoint Connection", "Fast Charging"]',
2, 1, 25),

('Headphones Beta', 159.99, 'Wireless ANC headphones delivering studio-quality sound on the go.', 'img/headphone_2.jpg',
'{"Driver Size": "45mm", "Frequency Response": "15Hz-22kHz", "Impedance": "36 ohms", "Battery Life": "35 hours", "Weight": "280g", "Bluetooth": "5.2"}',
'["Hi-Res Audio Certified", "Adaptive Noise Cancellation", "Transparency Mode", "Custom EQ", "Wear Detection", "USB-C Audio"]',
4, 0, 10),

('Headphones Gamma', 139.99, 'Lightweight headset with 40-hour battery life and fast charging.', 'img/headphone_3.jpg',
'{"Driver Size": "42mm", "Frequency Response": "18Hz-21kHz", "Impedance": "34 ohms", "Battery Life": "40 hours", "Weight": "245g", "Bluetooth": "5.1"}',
'["Hybrid Noise Cancellation", "Dual Device Pairing", "Foldable Design", "Voice Prompts", "Gaming Mode", "Rain Resistance"]',
3, 0, 15),

('Headphones Delta', 179.99, 'Premium leather-wrapped cups for maximum comfort and style.', 'img/headphone_4.jpg',
'{"Driver Size": "50mm", "Frequency Response": "10Hz-24kHz", "Impedance": "38 ohms", "Battery Life": "45 hours", "Weight": "320g", "Bluetooth": "5.2"}',
'["Premium Leather Finish", "Memory Foam Cushions", "LDAC Support", "Pressure Relief Design", "Automatic Pausing", "Carrying Case"]',
5, 0, 20),

('Headphones Epsilon', 199.99, 'Audiophile-grade drivers with Hi-Res certification.', 'img/headphone_5.png',
'{"Driver Size": "55mm", "Frequency Response": "5Hz-40kHz", "Impedance": "42 ohms", "Battery Life": "38 hours", "Weight": "310g", "Bluetooth": "5.3"}',
'["Planar Magnetic Drivers", "Lossless Audio", "Premium DAC/AMP", "Balanced Audio Port", "Replaceable Earpads", "Pro Carrying Case"]',
4, 0, 10),

('Headphones Fusion', 169.99, 'Foldable design with dual-device Bluetooth multipoint.', 'img/headphone_6.jpg',
'{"Driver Size": "44mm", "Frequency Response": "16Hz-23kHz", "Impedance": "32 ohms", "Battery Life": "32 hours", "Weight": "265g", "Bluetooth": "5.1"}',
'["360° Spatial Audio", "Compact Folding", "Multi-Device Support", "Fast Pair", "Wind Noise Reduction", "Travel Pouch"]',
3, 0, 15),

('Headphones Pulse', 189.99, 'RGB accents and low-latency mode for gamers.', 'img/headphone_7.jpg',
'{"Driver Size": "48mm", "Frequency Response": "12Hz-25kHz", "Impedance": "36 ohms", "Battery Life": "28 hours", "Weight": "295g", "Bluetooth": "5.2"}',
'["40ms Low Latency", "RGB Lighting", "7.1 Virtual Surround", "Detachable Mic", "Game/Chat Mix", "Software Controls"]',
2, 0, 10),

('Headphones Sonic', 159.00, 'Built-in voice assistant and adaptive EQ.', 'img/headphone_8.jpg',
'{"Driver Size": "43mm", "Frequency Response": "17Hz-22kHz", "Impedance": "34 ohms", "Battery Life": "34 hours", "Weight": "270g", "Bluetooth": "5.0"}',
'["AI-Enhanced Sound", "Adaptive EQ", "Voice Assistant", "Gesture Controls", "Auto-Pause", "Find My Device"]',
3, 0, 10),

-- Smartphones (8)
('Smartphone Ultra', 799.00, 'Edge-to-edge OLED display with 120 Hz refresh rate.', 'img/phone_1.jpg',
'{"Display": "6.7-inch OLED", "Resolution": "3200x1440", "Processor": "Snapdragon 8 Gen 2", "RAM": "12GB", "Storage": "256GB", "Battery": "5000mAh"}',
'["120Hz Adaptive Display", "108MP Main Camera", "8K Video Recording", "65W Fast Charging", "IP68 Water Resistance", "5G Support"]',
4, 1, 15),

('Smartphone Pro', 729.00, 'Triple-lens camera system for stunning night photography.', 'img/phone_2.jpg',
'{"Display": "6.5-inch AMOLED", "Resolution": "2400x1080", "Processor": "Dimensity 9000", "RAM": "8GB", "Storage": "128GB", "Battery": "4800mAh"}',
'["50MP Triple Camera", "Night Mode 2.0", "30W Charging", "Under-Display FP", "Stereo Speakers", "Gorilla Glass Victus"]',
3, 0, 10),

('Smartphone Mini', 599.00, 'Compact powerhouse that fits any pocket.', 'img/phone_3.jpg',
'{"Display": "5.9-inch OLED", "Resolution": "2340x1080", "Processor": "Snapdragon 7+", "RAM": "6GB", "Storage": "128GB", "Battery": "4000mAh"}',
'["Compact Design", "Dual Camera", "IP67 Rating", "20W Charging", "5G Ready", "HDR10+ Support"]',
2, 0, 10),

('Smartphone Pixel', 649.00, 'Clean OS experience and flagship AI features.', 'img/phone_4.png',
'{"Display": "6.4-inch OLED", "Resolution": "2400x1080", "Processor": "Tensor G2", "RAM": "8GB", "Storage": "256GB", "Battery": "4500mAh"}',
'["AI Photography", "Clean Android", "Magic Eraser", "Call Screening", "Live Translate", "Adaptive Battery"]',
4, 0, 10),

('Smartphone Nova', 699.00, '5G connectivity and all-day battery in a sleek body.', 'img/phone_5.jpg',
'{"Display": "6.6-inch AMOLED", "Resolution": "2376x1080", "Processor": "Snapdragon 7 Gen 1", "RAM": "8GB", "Storage": "256GB", "Battery": "4700mAh"}',
'["5G mmWave", "66W Charging", "90Hz Display", "64MP Camera", "NFC", "Dual SIM"]',
3, 0, 10),

('Smartphone Aero', 679.00, 'Ultra-light design with aerospace-grade aluminum.', 'img/phone_6.jpg',
'{"Display": "6.3-inch OLED", "Resolution": "2400x1080", "Processor": "Dimensity 8200", "RAM": "6GB", "Storage": "128GB", "Battery": "4300mAh"}',
'["Lightweight Build", "33W Charging", "In-Display FP", "48MP Camera", "Dolby Atmos", "Bluetooth 5.3"]',
5, 0, 10),

('Smartphone Flex', 749.00, 'Curved display that wraps at the edges.', 'img/phone_7.webp',
'{"Display": "6.8-inch Curved AMOLED", "Resolution": "3200x1440", "Processor": "Snapdragon 8+", "RAM": "12GB", "Storage": "256GB", "Battery": "5000mAh"}',
'["Curved Display", "120Hz Refresh", "108MP Camera", "45W Charging", "Wireless DeX", "S Pen Support"]',
4, 0, 10),

('Smartphone Max', 829.00, '6.9-inch display and gigantic 5000 mAh battery.', 'img/phone_8.jpg',
'{"Display": "6.9-inch AMOLED", "Resolution": "3088x1440", "Processor": "Snapdragon 8 Gen 2", "RAM": "12GB", "Storage": "512GB", "Battery": "5500mAh"}',
'["200MP Camera", "8K Recording", "100W Charging", "Gaming Mode", "UWB", "Wi-Fi 6E"]',
5, 0, 10),

-- Laptops (8)
('Laptop Pro 14', 1299.00, '14-inch retina display with next-gen performance CPU.', 'img/laptop_1.jpg',
'{"Display": "14-inch Mini LED", "Resolution": "3024x1964", "Processor": "M2 Pro", "RAM": "16GB", "Storage": "512GB SSD", "Battery": "70Wh"}',
'["ProMotion", "1600 nits HDR", "Thunderbolt 4", "MagSafe 3", "Studio Mics", "Touch ID"]',
5, 1, 15),

('Laptop Air', 999.00, 'Feather-light chassis under 1 kg with silent cooling.', 'img/laptop_2.jpg',
'{"Display": "13.6-inch IPS", "Resolution": "2560x1664", "Processor": "M2", "RAM": "8GB", "Storage": "256GB SSD", "Weight": "1.24kg"}',
'["Fanless Design", "18-hour Battery", "Touch ID", "1080p Camera", "Backlit Keys", "Two USB-C"]',
3, 0, 10),

('Laptop Studio', 1599.00, '2-in-1 hinge lets you sketch, write, and present.', 'img/laptop_3.jpg',
'{"Display": "14.4-inch Touch", "Resolution": "2400x1600", "Processor": "i7-12700H", "RAM": "16GB", "Storage": "512GB SSD", "GPU": "RTX 3050"}',
'["120Hz Display", "Pen Support", "Studio Hinge", "Thunderbolt 4", "Windows Hello", "Dolby Vision"]',
4, 0, 10),

('Laptop Max', 1999.00, 'Desktop-class GPU for creators and gamers.', 'img/laptop_4.jpg',
'{"Display": "16-inch IPS", "Resolution": "2560x1600", "Processor": "i9-13900H", "RAM": "32GB", "Storage": "1TB SSD", "GPU": "RTX 4070"}',
'["165Hz G-SYNC", "Per-Key RGB", "Advanced Cooling", "HDMI 2.1", "Wi-Fi 6E", "Thunderbolt 4"]',
6, 0, 10),

('Laptop Go', 899.00, 'All-day battery life in a compact 12-inch form.', 'img/laptop_5.jpg',
'{"Display": "12.4-inch Touch", "Resolution": "1536x1024", "Processor": "i5-1235U", "RAM": "8GB", "Storage": "256GB SSD", "Weight": "1.1kg"}',
'["13-hour Battery", "Fingerprint", "USB-C", "Fast Charge", "Quiet Keys", "HD Camera"]',
2, 0, 10),

('Laptop Edge', 1099.00, 'Near-bezel-less screen for immersive visuals.', 'img/laptop_6.jpg',
'{"Display": "15.6-inch OLED", "Resolution": "1920x1080", "Processor": "Ryzen 7 7735U", "RAM": "16GB", "Storage": "512GB SSD", "Battery": "65Wh"}',
'["400-nit HDR", "Wi-Fi 6", "USB 3.2", "Backlit KB", "FHD Webcam", "Quick Charge"]',
4, 0, 10),

('Laptop Prime', 1399.00, 'Magnesium alloy build and Thunderbolt 4 ports.', 'img/laptop_7.jpg',
'{"Display": "14-inch IPS", "Resolution": "2880x1800", "Processor": "i7-1360P", "RAM": "16GB", "Storage": "1TB SSD", "Weight": "1.3kg"}',
'["90Hz Display", "Thunderbolt 4", "IR Camera", "Dolby Atmos", "Military Grade", "5G Option"]',
3, 0, 10),

('Laptop Xtreme', 1799.00, 'Liquid-metal cooling keeps thermals in check.', 'img/laptop_8.jpg',
'{"Display": "17.3-inch IPS", "Resolution": "2560x1440", "Processor": "i9-13950HX", "RAM": "32GB", "Storage": "2TB SSD", "GPU": "RTX 4060"}',
'["240Hz Display", "Liquid Metal", "Per-Key RGB", "RAID 0", "Wi-Fi 6E", "HDMI 2.1"]',
5, 0, 10),

-- Tablets (7)
('Tablet Slate', 499.00, '10-inch high-resolution display perfect for streaming.', 'img/tablet_1.jpg',
'{"Display": "10.2-inch IPS", "Resolution": "2160x1620", "Processor": "A14", "RAM": "4GB", "Storage": "64GB", "Battery": "32.4Wh"}',
'["True Tone", "Apple Pencil", "Touch ID", "12MP Camera", "Smart KB Support", "10-hour Battery"]',
2, 0, 10),

('Tablet Plus', 549.00, 'Quad-speaker surround sound and Dolby Atmos.', 'img/tablet_2.jpg',
'{"Display": "11-inch LCD", "Resolution": "2388x1668", "Processor": "SD 8 Gen 1", "RAM": "6GB", "Storage": "128GB", "Battery": "8200mAh"}',
'["120Hz Display", "Quad Speakers", "Dolby Atmos", "33W Charging", "Stylus Support", "Face Unlock"]',
3, 0, 10),

('Tablet Note', 579.00, 'Pen-enabled screen for natural handwriting.', 'img/tablet_3.jpg',
'{"Display": "12.4-inch AMOLED", "Resolution": "2800x1752", "Processor": "SD 8+", "RAM": "8GB", "Storage": "256GB", "Battery": "10090mAh"}',
'["S Pen Included", "DeX Mode", "45W Charging", "AKG Speakers", "Wi-Fi 6", "Book Cover KB"]',
4, 0, 10),

('Tablet Pro', 649.00, 'Laptop-class processor in an ultra-thin shell.', 'img/tablet_4.jpg',
'{"Display": "12.9-inch Mini LED", "Resolution": "2732x2048", "Processor": "M1", "RAM": "8GB", "Storage": "128GB", "Battery": "40.88Wh"}',
'["ProMotion", "Face ID", "Thunderbolt", "Center Stage", "Magic KB Support", "5G Option"]',
5, 0, 10),

('Tablet Max', 699.00, '13-inch canvas for creators on the move.', 'img/tablet_5.jpg',
'{"Display": "13-inch OLED", "Resolution": "2880x1920", "Processor": "i5-1235U", "RAM": "16GB", "Storage": "512GB", "Battery": "50Wh"}',
'["Active Pen 2.0", "Windows 11", "USB 4.0", "5MP IR Cam", "Keyboard Included", "LTE Option"]',
4, 0, 10),

('Tablet Lite', 399.00, 'Slim, stylish, and made for everyday browsing.', 'img/tablet_6.jpeg',
'{"Display": "10.5-inch LCD", "Resolution": "1920x1200", "Processor": "SD 695", "RAM": "4GB", "Storage": "64GB", "Battery": "7040mAh"}',
'["TUV Certified", "Dual Speakers", "8MP Camera", "Kids Mode", "FM Radio", "Metal Body"]',
2, 0, 10),

('Tablet View', 429.00, 'Wide-angle front camera for crystal-clear video calls.', 'img/tablet_7.jpeg',
'{"Display": "11-inch IPS", "Resolution": "2000x1200", "Processor": "MT8781", "RAM": "6GB", "Storage": "128GB", "Battery": "7700mAh"}',
'["8MP Wide Cam", "Quad Speakers", "Reading Mode", "Google Kids", "Fast Charge", "Metal Design"]',
3, 0, 10); 