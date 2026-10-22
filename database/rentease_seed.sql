-- RentEase sample database for MySQL 8.0+
-- Run with: mysql -u root -p < database/rentease_seed.sql

CREATE DATABASE IF NOT EXISTS rentease
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE rentease;

CREATE TABLE IF NOT EXISTS users (
  user_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(20),
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('renter', 'owner', 'admin') NOT NULL DEFAULT 'renter',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS properties (
  property_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  owner_id INT UNSIGNED NOT NULL,
  title VARCHAR(150) NOT NULL,
  property_type ENUM('PG', 'Flat') NOT NULL,
  audience ENUM('all', 'girls', 'boys') NOT NULL DEFAULT 'all',
  monthly_rent DECIMAL(10,2) NOT NULL,
  city VARCHAR(80) NOT NULL,
  area VARCHAR(100) NOT NULL,
  address VARCHAR(255) NOT NULL,
  room_type VARCHAR(80) NOT NULL,
  description TEXT NOT NULL,
  status ENUM('draft', 'submitted', 'published', 'archived') NOT NULL DEFAULT 'published',
  available_from DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_properties_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS amenities (
  amenity_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS property_amenities (
  property_id INT UNSIGNED NOT NULL,
  amenity_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (property_id, amenity_id),
  CONSTRAINT fk_property_amenities_property FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
  CONSTRAINT fk_property_amenities_amenity FOREIGN KEY (amenity_id) REFERENCES amenities(amenity_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS property_images (
  image_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  property_id INT UNSIGNED NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  alt_text VARCHAR(180),
  sort_order TINYINT UNSIGNED NOT NULL DEFAULT 1,
  CONSTRAINT fk_property_images_property FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
  UNIQUE KEY unique_property_image_order (property_id, sort_order)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS inquiries (
  inquiry_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  property_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  message TEXT NOT NULL,
  status ENUM('new', 'contacted', 'closed') NOT NULL DEFAULT 'new',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_inquiries_property FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
  CONSTRAINT fk_inquiries_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Password hashes below are dummy placeholders. Replace them with real bcrypt hashes before enabling authentication.
INSERT IGNORE INTO users (user_id, full_name, email, phone, password_hash, role) VALUES
  (1, 'Aarav Shah', 'aarav.shah@example.com', '+91 98765 11001', '$2b$10$RentEaseDummyHashForOwnerOne000000000000000000000000', 'owner'),
  (2, 'Meera Patel', 'meera.patel@example.com', '+91 98765 11002', '$2b$10$RentEaseDummyHashForOwnerTwo000000000000000000000000', 'owner'),
  (3, 'Rohan Mehta', 'rohan.mehta@example.com', '+91 98765 11003', '$2b$10$RentEaseDummyHashForOwnerThree00000000000000000000', 'owner'),
  (4, 'Ishita Desai', 'ishita.desai@example.com', '+91 98765 22001', '$2b$10$RentEaseDummyHashForRenterOne00000000000000000000000', 'renter'),
  (5, 'Kabir Joshi', 'kabir.joshi@example.com', '+91 98765 22002', '$2b$10$RentEaseDummyHashForRenterTwo00000000000000000000000', 'renter'),
  (6, 'RentEase Admin', 'admin@rentease.example', '+91 98765 00000', '$2b$10$RentEaseDummyHashForAdmin0000000000000000000000000000', 'admin');

INSERT IGNORE INTO amenities (amenity_id, name) VALUES
  (1, 'Wi-Fi'), (2, 'Laundry'), (3, 'Meals included'), (4, 'Parking'),
  (5, 'Security'), (6, 'Air conditioning'), (7, 'Furnished'), (8, 'Lift'),
  (9, 'Study area'), (10, 'Power backup');

INSERT IGNORE INTO properties
  (property_id, owner_id, title, property_type, audience, monthly_rent, city, area, address, room_type, description, status, available_from)
VALUES
  (1, 1, 'The Cedar House', 'PG', 'girls', 8500, 'Surat', 'Vesu', 'Near Vesu Main Road, Surat', 'Twin sharing', 'A warm, thoughtfully managed space with airy rooms, daily meals and a quiet study corner.', 'published', '2026-11-01'),
  (2, 2, 'Saanvi Residency', 'Flat', 'all', 18000, 'Surat', 'City Light', 'City Light Road, Surat', '2 BHK', 'A calm two-bedroom flat close to everyday essentials, with plenty of natural light and a balcony.', 'published', '2026-10-25'),
  (3, 3, 'Olive Nest PG', 'PG', 'boys', 7200, 'Surat', 'Adajan', 'Adajan Gam, Surat', 'Triple sharing', 'An easygoing shared home with practical amenities, friendly common areas and flexible move-in dates.', 'published', '2026-11-10'),
  (4, 1, 'Terrace View Studio', 'Flat', 'all', 14000, 'Surat', 'Piplod', 'Piplod Dumas Road, Surat', 'Studio', 'A compact furnished studio for independent living, complete with a bright terrace-facing corner.', 'published', '2026-10-30'),
  (5, 2, 'The Haven PG', 'PG', 'girls', 9500, 'Surat', 'Athwa', 'Athwa Lines, Surat', 'Single sharing', 'A peaceful women-only PG designed around safety, comfort and a welcoming community.', 'published', '2026-11-05'),
  (6, 3, 'Maple Heights', 'Flat', 'all', 19500, 'Surat', 'Althan', 'Althan Canal Road, Surat', '2 BHK', 'A modern, spacious flat with a flexible layout and convenient access to the city.', 'published', '2026-11-15');

INSERT IGNORE INTO property_images (property_id, image_url, alt_text, sort_order) VALUES
  (1, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=800&q=85', 'The Cedar House interior', 1),
  (2, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=85', 'Saanvi Residency interior', 1),
  (3, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?auto=format&fit=crop&w=800&q=85', 'Olive Nest PG interior', 1),
  (4, 'https://images.unsplash.com/photo-1600585152915-d208bec867a1?auto=format&fit=crop&w=800&q=85', 'Terrace View Studio exterior', 1),
  (5, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=800&q=85', 'The Haven PG interior', 1),
  (6, 'https://images.unsplash.com/photo-1600573472592-401b489a3cdc?auto=format&fit=crop&w=800&q=85', 'Maple Heights exterior', 1);

INSERT IGNORE INTO property_amenities (property_id, amenity_id) VALUES
  (1, 1), (1, 2), (1, 3), (1, 5), (1, 9),
  (2, 4), (2, 6), (2, 7), (2, 8), (2, 10),
  (3, 1), (3, 2), (3, 5), (3, 7),
  (4, 1), (4, 6), (4, 7), (4, 8),
  (5, 1), (5, 3), (5, 5), (5, 9),
  (6, 1), (6, 4), (6, 6), (6, 7), (6, 8), (6, 10);

INSERT IGNORE INTO inquiries (inquiry_id, property_id, user_id, message, status, created_at) VALUES
  (1, 1, 4, 'Hello, is the twin-sharing room still available for a November move-in?', 'new', '2026-10-20 10:30:00'),
  (2, 2, 5, 'Can I schedule a visit to see the flat this weekend?', 'contacted', '2026-10-20 15:45:00'),
  (3, 5, 4, 'Are meals available on weekends as well?', 'new', '2026-10-21 09:15:00');

-- Example search query for a published stay in Surat under ₹15,000.
SELECT p.property_id, p.title, p.property_type, p.audience, p.monthly_rent, p.area,
       GROUP_CONCAT(a.name ORDER BY a.name SEPARATOR ', ') AS amenities
FROM properties AS p
LEFT JOIN property_amenities AS pa ON pa.property_id = p.property_id
LEFT JOIN amenities AS a ON a.amenity_id = pa.amenity_id
WHERE p.status = 'published' AND p.city = 'Surat' AND p.monthly_rent <= 15000
GROUP BY p.property_id
ORDER BY p.monthly_rent ASC;
