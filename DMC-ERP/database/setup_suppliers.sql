-- Create suppliers table
CREATE TABLE IF NOT EXISTS suppliers (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(255),
  address TEXT,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert unique suppliers
INSERT IGNORE INTO suppliers (supplier_name, phone_number, address, created_at, updated_at)
SELECT DISTINCT supplier, NULL, NULL, NOW(), NOW() FROM items;

-- Add supplier_id column if it doesn't exist
ALTER TABLE items ADD COLUMN supplier_id BIGINT UNSIGNED NULL AFTER item_description;

-- Update supplier_id from supplier names
UPDATE items i
JOIN suppliers s ON i.supplier = s.supplier_name
SET i.supplier_id = s.id;

-- Add foreign key
ALTER TABLE items ADD CONSTRAINT items_supplier_id_foreign
FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE CASCADE;

-- Drop the old supplier column
ALTER TABLE items DROP COLUMN supplier;

-- Rename image_path to item_image if needed
ALTER TABLE items CHANGE COLUMN image_path item_image LONGTEXT NULL;
