use booking_management;
CREATE TABLE Users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Hotels (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    star_rating INT
);

CREATE TABLE Booking (
    id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price BIGINT,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(id)
);
INSERT INTO Users (id, name) VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C'),
(4, 'Pham Thi D');
INSERT INTO Hotels (id, name, star_rating) VALUES
(1, 'Hotel 3 Star A', 3),
(2, 'Hotel 4 Star A', 4),
(3, 'Hotel 5 Star A', 5),
(4, 'Hotel 5 Star B', 5);
INSERT INTO Booking (id, user_id, hotel_id, total_price, status) VALUES


(1, 1, 3, 30000000, 'COMPLETED'),
(2, 1, 4, 25000000, 'COMPLETED'),
(3, 1, 1, 10000000, 'COMPLETED'),

(4, 2, 2, 30000000, 'COMPLETED'),
(5, 2, 2, 25000000, 'COMPLETED'),
(6, 2, 3, 10000000, 'COMPLETED'),

(7, 3, 3, 40000000, 'CANCELLED'),
(8, 3, 3, 20000000, 'COMPLETED'),

(9, 4, 1, 30000000, 'COMPLETED'),
(10, 4, 1, 25000000, 'COMPLETED');
select u.name as'Tên khách hàng', h.star_rating as'Hạng sao', sum(b.total_price) as'Tổng số tiền chi tiêu'
from Booking b
join Users u on b.user_id=u.id
join Hotels h  on b.hotel_id=h.id
where status='COMPLETED'
group by u.id,u.name,h.star_rating
having sum(b.total_price)>50000000
order by h.star_rating desc , sum(b.total_price) desc;