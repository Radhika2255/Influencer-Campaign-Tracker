CREATE DATABASE IF NOT EXISTS influencer_tracker;
USE influencer_tracker;

CREATE TABLE brand (
    brand_id INT PRIMARY KEY AUTO_INCREMENT,
    brand_name VARCHAR(255) NOT NULL,
    website VARCHAR(255),
    industry VARCHAR(255),
    contact_person VARCHAR(255),
    contact_email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE influencer (
    influencer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    niche VARCHAR(255),
    social_platform VARCHAR(100),
    follower_count BIGINT UNSIGNED, 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE campaign (
    campaign_id INT PRIMARY KEY AUTO_INCREMENT,
    brand_id INT NOT NULL,
    budget DECIMAL(12, 2) NOT NULL,
    status ENUM('Planning', 'Active', 'Completed', 'Cancelled') DEFAULT 'Planning',
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    objective TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (brand_id) REFERENCES brand(brand_id) ON DELETE CASCADE
);

CREATE TABLE collaboration (
    collab_id INT PRIMARY KEY AUTO_INCREMENT,
    influencer_id INT NOT NULL,
    campaign_id INT NOT NULL,
    agreed_amount DECIMAL(10, 2) NOT NULL,
    approval_status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    dead_line DATE NOT NULL,
    deliverables TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (influencer_id) REFERENCES influencer(influencer_id) ON DELETE CASCADE,
    FOREIGN KEY (campaign_id) REFERENCES campaign(campaign_id) ON DELETE CASCADE
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    collab_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL,
    status ENUM('Pending', 'Completed', 'Failed') DEFAULT 'Pending',
    mode VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (collab_id) REFERENCES collaboration(collab_id) ON DELETE CASCADE
);

CREATE TABLE post (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    influencer_id INT NOT NULL,
    collab_id INT NOT NULL,
    post_date DATE NOT NULL,
    post_type VARCHAR(50),
    likes INT UNSIGNED DEFAULT 0,
    shares INT UNSIGNED DEFAULT 0,
    comments INT UNSIGNED DEFAULT 0,
    reach INT UNSIGNED DEFAULT 0,
    engagement_rate DECIMAL(5, 4),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (influencer_id) REFERENCES influencer(influencer_id) ON DELETE CASCADE,
    FOREIGN KEY (collab_id) REFERENCES collaboration(collab_id) ON DELETE CASCADE
);

INSERT INTO brand (brand_name, website, industry, contact_person, contact_email) VALUES
('TechNova Solutions', 'http://www.technovasolutions.com', 'Technology', 'Jane Doe', 'jane.doe@technovasolutions.com'),
('Green Living Co.', 'http://www.greenlivingco.com', 'Lifestyle', 'John Smith', 'john.smith@greenlivingco.com'),
('Gourmet Eats Inc.', 'http://www.gourmeteats.com', 'Food & Beverage', 'Emily White', 'emily.white@gourmeteats.com');

INSERT INTO influencer (first_name, last_name, email, phone, niche, social_platform, follower_count) VALUES
('Alex', 'Chen', 'alex.chen@example.com', '555-1234', 'Technology', 'YouTube', 500000),
('Maria', 'Garcia', 'maria.garcia@example.com', '555-5678', 'Lifestyle', 'Instagram', 120000),
('Tom', 'Wilson', 'tom.wilson@example.com', '555-8765', 'Food', 'TikTok', 75000);

INSERT INTO campaign (brand_id, budget, status, start_date, end_date, objective) VALUES
(1, 15000.00, 'Active', '2025-10-01', '2025-11-30', 'Promote new software product to tech enthusiasts.'),
(2, 5000.00, 'Planning', '2025-11-15', '2025-12-31', 'Increase brand awareness for eco-friendly products.'),
(3, 8000.00, 'Completed', '2025-09-01', '2025-09-30', 'Drive sales for a new line of gourmet snacks.');

INSERT INTO collaboration (influencer_id, campaign_id, agreed_amount, approval_status, dead_line, deliverables) VALUES
(1, 1, 1200.00, 'Approved', '2025-10-25', 'One dedicated YouTube video and three Instagram stories.'),
(2, 2, 400.00, 'Pending', '2025-11-20', 'Five high-quality Instagram posts with product placement.'),
(3, 3, 750.00, 'Approved', '2025-09-15', 'Two TikTok videos showcasing the new snacks.');

INSERT INTO payment (collab_id, payment_date, amount_paid, status, mode) VALUES
(1, '2025-10-25', 1200.00, 'Completed', 'Bank Transfer'),
(3, '2025-09-15', 750.00, 'Completed', 'PayPal');

INSERT INTO post (influencer_id, collab_id, post_date, post_type, likes, shares, comments, reach, engagement_rate) VALUES
(1, 1, '2025-10-20', 'YouTube Video', 25000, 500, 1200, 150000, 0.0800),
(3, 3, '2025-09-10', 'TikTok Video', 8000, 200, 300, 50000, 0.0600);