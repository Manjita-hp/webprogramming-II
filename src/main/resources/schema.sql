
CREATE TABLE IF NOT EXISTS `users` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    contact VARCHAR(50),
    skin_tone VARCHAR(50),
    skin_type VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS `product` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DOUBLE NOT NULL,
    offer_price DOUBLE,
    image_path VARCHAR(1000),
    category VARCHAR(100),
    how_to_use TEXT,
    highlights TEXT,
    shade_variants VARCHAR(255),
    size_options VARCHAR(255),
    ingredients TEXT,
    skin_type VARCHAR(50),
    free_from_tags VARCHAR(255),
    badge VARCHAR(50),
    avg_rating DOUBLE DEFAULT 0.0,
    review_count INT DEFAULT 0,
    stock_status VARCHAR(50),
    quick_info VARCHAR(255),
    is_non_toxic BOOLEAN DEFAULT FALSE,
    is_vegan BOOLEAN DEFAULT FALSE,
    is_cruelty_free BOOLEAN DEFAULT FALSE,
    wishlist_count INT DEFAULT 0
);

-- Ensure columns exist for existing databases
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS how_to_use TEXT;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS highlights TEXT;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS shade_variants VARCHAR(255);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS size_options VARCHAR(255);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS ingredients TEXT;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS skin_type VARCHAR(50);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS free_from_tags VARCHAR(255);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS badge VARCHAR(50);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS avg_rating DOUBLE DEFAULT 0.0;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS review_count INT DEFAULT 0;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS stock_status VARCHAR(50);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS quick_info VARCHAR(255);
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS is_non_toxic BOOLEAN DEFAULT FALSE;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS is_vegan BOOLEAN DEFAULT FALSE;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS is_cruelty_free BOOLEAN DEFAULT FALSE;
ALTER TABLE `product` ADD COLUMN IF NOT EXISTS wishlist_count INT DEFAULT 0;
