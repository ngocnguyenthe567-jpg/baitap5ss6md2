USE md2;

-- =================================================================
-- 1. KHỞI TẠO CẤU TRÚC BẢNG DỮ LIỆU SINH VIÊN (NẾU CHƯA CÓ)
-- =================================================================

DROP TABLE IF EXISTS students;
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    score DECIMAL(4,2) NOT NULL
);

-- Thêm dữ liệu mẫu kiểm thử các hàm xử lý chuỗi, số và thời gian
INSERT INTO students (full_name, birth_year, gender, score) VALUES
('nguyễn văn an', 2005, 'Nam', 8.26),
('Trần Thị Bích Ngân', 2006, 'Nữ', 9.12),
('lê hoàng long', 2004, 'Nam', 6.78),
('Phạm Minh Tâm', 2005, 'Nam', 7.55);


-- =================================================================
-- 2. THỰC HIỆN CÁC TRUY VẤN SỬ DỤNG HÀM XỬ LÝ DỮ LIỆU (SELECT)
-- =================================================================

-- Yêu cầu 1: Hiển thị mã sinh viên và họ tên viết hoa toàn bộ (Hàm UPPER)
SELECT 
    student_id, 
    UPPER(full_name) AS full_name_uppercase
FROM students;


-- Yêu cầu 2: Hiển thị họ tên và số tuổi của sinh viên dựa vào năm hiện tại (Hàm YEAR và NOW/CURDATE)
SELECT 
    full_name, 
    (YEAR(NOW()) - birth_year) AS student_age
FROM students;


-- Yêu cầu 3: Hiển thị điểm trung bình được làm tròn 1 chữ số thập phân (Hàm ROUND)
SELECT 
    student_id,
    full_name,
    ROUND(score, 1) AS rounded_score
FROM students;


-- Yêu cầu 4: Hiển thị tổng số sinh viên, điểm cao nhất và điểm thấp nhất (Hàm COUNT, MAX, MIN)
SELECT 
    COUNT(student_id) AS total_students,
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score
FROM students;