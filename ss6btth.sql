create database ss6btth;
use ss6btth;

-- Tạo bảng Danh mục bài viết
CREATE TABLE post_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO post_categories (category_name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

SELECT p.title, c.category_name
FROM posts p
INNER JOIN post_categories c 
ON p.cat_id = c.category_id;

SELECT p.title, c.category_name
FROM posts p
LEFT JOIN post_categories c 
ON p.cat_id = c.category_id;

SELECT *
FROM posts
WHERE cat_id IS NULL;