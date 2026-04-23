create database BookStoreDB;
use BookStoreDB;

create table category (
	category_id int PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) not null,
    description varchar(255)
);

create table book (
	book_id int PRIMARY KEY AUTO_INCREMENT,
    title varchar(150) not null,
    status int default 1,
    publish_date date,
    price decimal(10,2),
    category_id int,
    foreign key (category_id) references category (category_id)
);

create table bookOrder (
	order_id int PRIMARY KEY AUTO_INCREMENT,
    customer_name varchar(100) not null,
    book_id int,
    order_date date default(current_date()),
    delivery_date date
);

alter table book
add author_name varchar(100) not null;

alter table bookOrder
modify customer_name VARCHAR(200);

alter table BookOrder
add constraint chk_delivery_date
check (delivery_date >= order_date);

insert into category (category_name, description)
values
	('IT & Tech', 'Sách lập trình'),
    ('Business', 'Sách kinh doanh'),
    ('Novel', 'Tiểu thuyết');
    
insert into book (title, status, publish_date, price, category_id, author_name)
values
	('Clean code', 1, '2020-05-10', 500000, 1, 'Robert C.Martin'),
    ('Đắc nhân tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
    ('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
    ('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
    
insert into bookOrder (order_id, customer_name, book_id, order_date, delivery_date)
values
	(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
    (102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
    (103, 'Le Hoang Yen', 4, '2025-03-12', null);
    
-- update
update book
set price = price + 50000
where category_id = 1;

update bookOrder 
set delivery_date = '2025-12-31'
where delivery_date is null;

-- delete
delete from bookOrder
where order_date < '2025-02-01';

-- select
-- 4.1
select title, author_name, 
case 
	when status = 1 then 'Còn hàng'
    else 'Hết hàng'
    end as status_name
from book;

-- 4.3
select b.title, b.price, c.category_name
from book b
inner join category c on b.category_id = c.category_id; 

-- 4.4
select * from book
order by price desc
limit 2;

select category_name, count(*)  total_books
from book
group by category
having count(*) >= 2;



