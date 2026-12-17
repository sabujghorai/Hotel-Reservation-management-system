
USE stayease_db;

INSERT INTO hotels
(name, slug, description, address, city, state, country,
 postal_code, star_rating, image_url)
VALUES
('The Grand Palace', 'the-grand-palace',
 'Luxury hotel with premium rooms and exceptional hospitality.',
 'Park Street', 'Kolkata', 'West Bengal', 'India',
 '700016', 5.0, 'assets/images/grand-palace.jpg'),

('Ocean Breeze Resort', 'ocean-breeze-resort',
 'Beautiful resort with relaxing rooms and premium amenities.',
 'Sea Beach Road', 'Puri', 'Odisha', 'India',
 '752001', 4.5, 'assets/images/ocean-breeze.jpg'),

('Mountain View Inn', 'mountain-view-inn',
 'Comfortable hotel surrounded by beautiful mountain scenery.',
 'Mall Road', 'Darjeeling', 'West Bengal', 'India',
 '734101', 4.0, 'assets/images/mountain-view.jpg')
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT INTO rooms
(hotel_id, room_number, room_type, description, capacity, base_price)
VALUES
((SELECT id FROM hotels WHERE slug='the-grand-palace'),
 '101', 'Deluxe Room', 'Premium deluxe accommodation.', 2, 3500),

((SELECT id FROM hotels WHERE slug='the-grand-palace'),
 '102', 'Suite Room', 'Spacious luxury suite.', 4, 6500),

((SELECT id FROM hotels WHERE slug='ocean-breeze-resort'),
 '201', 'Sea View Room', 'Room with beautiful sea views.', 2, 4000),

((SELECT id FROM hotels WHERE slug='mountain-view-inn'),
 '301', 'Mountain Deluxe', 'Deluxe mountain-facing room.', 3, 3000)
ON DUPLICATE KEY UPDATE base_price = VALUES(base_price);
