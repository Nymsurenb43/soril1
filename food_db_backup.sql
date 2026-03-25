create database food_db;

use  food_db;
-- 1-р хэсэг --
create table users(
user_id int auto_increment primary key,
name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15) unique
);

create table restaurants(
restaurants_id int auto_increment primary key,
name varchar(100) not null,
locatian varchar(255) not null
);
create table orders(
order_id int auto_increment primary key,
user_id int not null,
restaurants_id int not null,
order_date datetime default current_timestamp,
amount decimal(10,0) not null,
foreign key (user_id ) references users(user_id),
foreign key (restaurants_id) references restaurants(restaurants_id)
);

create table deliveries(
delivery_id int auto_increment primary key,
order_id int not null,
delivery_status varchar(50) default 'pending',
delivery_time datetime,
foreign key (order_id) references orders(order_id)
);

-- 2-р хэсэг --
insert into users (name, email, phone)values
('Nymsuren', 'numsuren909l@gmail.com', '95373620'),
('Bat-erdene', 'bat99@gmail.com', '95111122'),
('Monh' , 'monh@mail.com' , '95112211');

insert into restaurants (name, locatian) values
('Pizza', 'Ulaanbaatar'),
('burger', 'Darkhan-uul'),
('Sushi', 'Erdenet');

insert into orders (user_id, restaurants_id, amount) values
(1, 1, 45.50),
(1, 2, 45.00),
(2, 1, 50.00),
(3, 3, 42.00),
(2, 3, 38.50);


insert into deliveries (order_id, delivery_status, delivery_time) values
(1, 'Delivered', now()),
(2, 'Pending', null),
(3, 'Delivered', now()),
(4, 'Delivered', now()),
(5, 'Pending', null);


-- 3-р хэсэг--
-- User, Restaurant, Order мэдээллийг хамтад нь харуулах (JOIN) --
select 
u.name as user_name,
r.name as restaurant_name,
o.order_id,
o.amount,
o.order_date
from orders o
join users u on o.user_id = u.user_id
join restaurants r on o.restaurants_id = r.restaurants_id;

-- Restaurant бүрийн захиалгын тоо (COUNT, GROUP BY) --
select 
r.name, 
count(o.order_id) as total_orders
from restaurants r
left join orders o on r.restaurants_id = o.restaurants_id
group by r.name;

-- Хамгийн их захиалга авсан ресторан --
select
r.name,
count(o.order_id) as total_orders
from restaurants r 
join orders o on r.restaurants_id = o.restaurants_id
group by r.name
order by total_orders desc
limit 1; 
-- 2 ба түүнээс дээш захиалга хийсэн хэрэглэгчид (HAVING) -- 
select 
u.name,
count(o.order_id) as order_count
from users u 
join orders o on u.user_id = o.user_id
group by u.name
having count(o.order_id) >= 2;

create user 'admin_user'@'localhost' identified by 'admin123';
create user 'report_user'@'localhost' identified by 'report123';

grant all privileges on food_db.* to 'admin_user'@'localhost';
grant select on food_db.* to 'report_user'@'localhost';

show grants for 'admin_user'@'localhost';
show grants for 'report_user'@'localhost';