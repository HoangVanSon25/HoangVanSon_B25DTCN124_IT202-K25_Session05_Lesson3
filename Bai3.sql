CREATE TABLE Drivers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name varchar(100),
    `status` ENUM('AVAILABLE', 'BUSY', 'OFFLINE') DEFAULT 'AVAILABLE',
    trust_score INT CHECK (trust_score >= 0 AND trust_score <= 100),
    distance_km FLOAT 
);

--  logic (if/else ở tầng Backend)
-- kiểm tra tham số truyền vào có phải số hay không nếu không phải số mà là null, undefined hoặc string thì nó phải chặn ngay
-- hoặc cảnh báo lỗi phải chuyên đổi
-- sử dụng if nếu điểm tín nhiệm < 0 và vượt quá 100
-- nếu muốn an toàn hơn ta có phải báo log cho admin và ngầm tự động cho nó mặc định là 1 số nào đấy nó hợp lý ví dụ như là 80

select id, name, `status`, trust_score, distance_km
from Drivers
where trust_score >= 80 and status = 'AVAILABLE'
ORDER BY 
    distance_km ASC,   
    trust_score DESC;
    
    