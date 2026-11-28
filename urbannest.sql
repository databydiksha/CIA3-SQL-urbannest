create database urbannest;
use urbannest;
create table customers (
  customer_id int auto_increment primary key,
  full_name varchar(120) not null,
  email varchar(150) not null unique,
  phone varchar(25),
  created_at timestamp not null default current_timestamp
);
create table suppliers (
  supplier_id int auto_increment primary key,
  supplier_code varchar(10) not null unique,
  supplier_name varchar(120) not null,
  contact_email varchar(150)
);
create table categories (
  category_id int auto_increment primary key,
  category_name varchar(80) not null unique
);
create table products (
  product_id int auto_increment primary key,
  sku varchar(40) not null unique,
  product_name varchar(150) not null,
  unit_price decimal(10,2) not null check (unit_price >= 0),
  category_id int not null,
  supplier_id int not null,
  foreign key (category_id) references categories(category_id),
  foreign key (supplier_id) references suppliers(supplier_id)
);
create table stores (
  store_id int auto_increment primary key,
  store_name varchar(100) not null,
  city varchar(80) not null,
  channel varchar(20) not null check (channel in ('ONLINE', 'IN_STORE'))
);
create table inventory (
  store_id int not null,
  product_id int not null,
  quantity_on_hand int not null default 0 check (quantity_on_hand >= 0),
  reorder_level int not null default 10 check (reorder_level >= 0),
  primary key (store_id, product_id),
  foreign key (store_id) references stores(store_id),
  foreign key (product_id) references products(product_id)
);
create table orders (
  order_id int auto_increment primary key,
  customer_id int not null,
  store_id int not null,
  order_date timestamp not null default current_timestamp,
  status varchar(20) not null default 'PENDING',
  foreign key (customer_id) references customers(customer_id),
  foreign key (store_id) references stores(store_id)
);
create table order_items (
  order_id int not null,
  product_id int not null,
  quantity int not null check (quantity > 0),
  unit_price_at_sale decimal(10,2) not null check (unit_price_at_sale >= 0),
  primary key (order_id, product_id),
  foreign key (order_id) references orders(order_id) on delete cascade,
  foreign key (product_id) references products(product_id)
);

create table payments (
  payment_id int auto_increment primary key,
  order_id int not null,
  amount decimal(10,2) not null check (amount > 0),
  payment_method varchar(30) not null,
  paid_at timestamp not null default current_timestamp,
  status varchar(20) not null default 'COMPLETED',
  foreign key (order_id) references orders(order_id)
);
create index idx_orders_customer_date on orders(customer_id, order_date);
create index idx_order_items_product on order_items(product_id);

insert into customers (full_name, email, phone, created_at) values
  ('Prachi Sahu', 'prachisahu@gmail.com', '98765', '2026-07-01 10:00:00'),
  ('Kashish Pai', 'kashish.pai@gmail.com', '91234', '2026-07-03 10:00:00'),
  ('Anjaneshwari', 'anjaneshwari@gmail.com', '99887', '2026-07-05 10:00:00'),
  ('Clinton R', 'clintonr@gmail.com', '12344', '2026-07-08 10:00:00'),
  ('Ranit Ghosh', 'ranitghoshDADA@gmail.com', '99857', '2026-07-10 10:00:00'),
  ('Khushi Mathur', 'khushimathur@gmail.com', '99811', '2026-07-14 10:00:00'),
  ('Snigdha Kuri', 'snigdha.kuri@gmail.com', '93210', '2026-07-18 10:00:00'),
  ('Nikhil Jiji', 'nikhiljiji@gmail.com', '99990', '2026-07-21 10:00:00'),
  ('Ritik Albert', 'ritikalbert@gmail.com', '34567', '2026-07-25 10:00:00'),
  ('Calvin Joseph', 'calvinjoseph@gmail.com', '13579', '2026-07-28 10:00:00'),
  ('Alex Abraham', 'alexabraham@gmail.com', '99817', '2026-08-01 10:00:00'),
  ('Taruni Gopi', 'tarunigopi@gmail.com', '39887', '2026-08-04 10:00:00'),
  ('Ruth Wilson', 'ruthwilson@gmail.com', '90087', '2026-08-06 10:00:00'),
  ('Balakiran', 'balakiran@gmail.com', '93487', '2026-08-09 10:00:00'),
  ('Anulipi Sarkar', 'anulipi.sarkar@gmail.com', '95687', '2026-08-11 10:00:00'),
  ('Atif Khan', 'atifkhan@gmail.com', '96807', '2026-08-14 10:00:00'),
  ('Kuber Arora', 'kuberarora@gmail.com', '93577', '2026-08-18 10:00:00'),
  ('Ankita Tripathi', 'ankita.tripathi@gmail.com', '97412', '2026-08-22 10:00:00'),
  ('Jaidev Prasad', 'jaidevprasad@gmail.com', '94326', '2026-08-27 10:00:00'),
  ('Aarya Karve', 'aaryakarve@gmail.com', '98140', '2026-09-02 10:00:00');

insert into suppliers (supplier_code, supplier_name, contact_email) values
  ('S00119', 'TechZone Electronics', 'sales@techzone.in'),
  ('S00120', 'GlowUp Personal Care', 'orders@glowup.in'),
  ('S00121', 'CarryOn Bags', 'contact@carryonbags.in'),
  ('S00122', 'StepUp Footwear', 'support@stepupfootwear.in'),
  ('S00123', 'Khiladi Sports', 'hello@khiladisports.in'),
  ('S00124', 'FunBox Toys', 'sales@funboxtoys.in');

insert into categories (category_name) values
  ('Electronics'),
  ('Personal Care'),
  ('Bags'),
  ('Footwear'),
  ('Sports'),
  ('Toys');

insert into products (sku, product_name, unit_price, category_id, supplier_id) values
  ('UN-ELE-001', 'Smart Watch', 8499, 1, 1),
  ('UN-ELE-002', 'Headphones', 6299, 1, 1),
  ('UN-ELE-003', 'Power Bank', 3999, 1, 1),
  ('UN-PER-001', 'Hair Dryer', 1299, 2, 2),
  ('UN-PER-002', 'Trimmer', 899, 2, 2),
  ('UN-PER-003', 'Perfume', 1149, 2, 2),
  ('UN-BAG-001', 'Trolley Bag', 3499, 3, 3),
  ('UN-BAG-002', 'Backpack', 2799, 3, 3),
  ('UN-BAG-003', 'Wallet', 749, 3, 3),
  ('UN-FOO-001', 'Sneakers', 2199, 4, 4),
  ('UN-FOO-002', 'Slippers', 499, 4, 4),
  ('UN-FOO-003', 'Sandals', 1899, 4, 4),
  ('UN-SPO-001', 'Cricket Bat', 2499, 5, 5),
  ('UN-SPO-002', 'Skipping Rope', 699, 5, 5),
  ('UN-SPO-003', 'Badminton Racket', 1999, 5, 5),
  ('UN-SPO-004', 'Shuttlecock', 599, 5, 5),
  ('UN-SPO-005', 'Football', 899, 5, 5),
  ('UN-TOY-001', 'Toy Car', 999, 6, 6),
  ('UN-TOY-002', 'Remote Car', 2299, 6, 6),
  ('UN-TOY-003', 'Jigsaw Puzzle', 649, 6, 6);

insert into stores (store_name, city, channel) values
  ('UrbanNest Online', 'Pune', 'ONLINE'),
  ('UrbanNest FC Road', 'Pune', 'IN_STORE'),
  ('UrbanNest Lulu Mall', 'Kochi', 'IN_STORE'),
  ('UrbanNest Salt Lake', 'Kolkata', 'IN_STORE'),
  ('UrbanNest Indiranagar', 'Bangalore', 'IN_STORE');

insert into inventory (store_id, product_id, quantity_on_hand, reorder_level) values
  (1, 1, 31, 5),
  (1, 2, 20, 5),
  (1, 3, 36, 5),
  (1, 4, 19, 10),
  (1, 5, 20, 10),
  (1, 6, 50, 10),
  (1, 7, 17, 5),
  (1, 8, 34, 5),
  (1, 9, 19, 10),
  (1, 10, 43, 5),
  (1, 11, 29, 10),
  (1, 12, 18, 10),
  (1, 13, 0, 5),
  (1, 14, 43, 10),
  (1, 15, 42, 10),
  (1, 16, 20, 10),
  (1, 17, 31, 10),
  (1, 18, 21, 10),
  (1, 19, 38, 5),
  (1, 20, 19, 10),
  (2, 1, 2, 5),
  (2, 2, 13, 5),
  (2, 4, 24, 10),
  (2, 8, 29, 5),
  (2, 13, 37, 5),
  (2, 16, 6, 10),
  (2, 19, 45, 5),
  (3, 4, 28, 10),
  (3, 6, 39, 10),
  (3, 7, 0, 5),
  (3, 10, 15, 5),
  (3, 18, 19, 10),
  (3, 19, 24, 5),
  (3, 20, 47, 10),
  (4, 6, 35, 10),
  (4, 11, 31, 10),
  (4, 14, 27, 10),
  (4, 15, 6, 10),
  (4, 17, 21, 10),
  (4, 18, 35, 10),
  (5, 10, 0, 5),
  (5, 11, 23, 10),
  (5, 15, 48, 10),
  (5, 16, 42, 10),
  (5, 17, 26, 10),
  (5, 19, 32, 5);

insert into orders (customer_id, store_id, order_date, status) values
  (1, 1, '2026-10-03 11:20:00', 'DELIVERED'),
  (2, 2, '2026-10-05 16:45:00', 'DELIVERED'),
  (3, 3, '2026-10-08 12:10:00', 'DELIVERED'),
  (4, 4, '2026-10-11 18:30:00', 'DELIVERED'),
  (5, 5, '2026-10-14 10:05:00', 'DELIVERED'),
  (6, 1, '2026-10-17 19:15:00', 'DELIVERED'),
  (7, 1, '2026-10-20 13:40:00', 'DELIVERED'),
  (8, 3, '2026-10-22 17:25:00', 'DELIVERED'),
  (9, 3, '2026-10-25 11:55:00', 'DELIVERED'),
  (10, 1, '2026-10-28 15:10:00', 'DELIVERED'),
  (11, 3, '2026-11-01 12:30:00', 'DELIVERED'),
  (12, 5, '2026-11-03 20:05:00', 'DELIVERED'),
  (13, 3, '2026-11-05 14:20:00', 'DELIVERED'),
  (14, 5, '2026-11-08 10:45:00', 'CANCELLED'),
  (15, 4, '2026-11-10 18:00:00', 'DELIVERED'),
  (16, 1, '2026-11-14 11:15:00', 'SHIPPED'),
  (17, 2, '2026-11-14 15:40:00', 'DELIVERED'),
  (18, 1, '2026-11-14 19:20:00', 'SHIPPED'),
  (19, 4, '2026-11-17 13:05:00', 'SHIPPED'),
  (20, 2, '2026-11-19 16:35:00', 'DELIVERED'),
  (1, 1, '2026-11-21 12:50:00', 'PENDING'),
  (8, 3, '2026-11-23 18:10:00', 'SHIPPED'),
  (13, 1, '2026-11-24 11:30:00', 'PENDING'),
  (5, 4, '2026-11-25 17:45:00', 'CANCELLED'),
  (18, 1, '2026-11-26 14:15:00', 'PENDING');

insert into order_items (order_id, product_id, quantity, unit_price_at_sale) values
  (1, 7, 1, 3499),
  (1, 14, 2, 699),
  (2, 2, 1, 6299),
  (2, 20, 1, 649),
  (3, 16, 1, 599),
  (4, 10, 3, 2199),
  (5, 2, 1, 6299),
  (5, 12, 2, 1899),
  (6, 4, 1, 1299),
  (6, 16, 1, 599),
  (7, 2, 1, 6299),
  (7, 4, 2, 1299),
  (7, 14, 3, 699),
  (8, 5, 1, 899),
  (8, 13, 1, 2499),
  (9, 8, 1, 2799),
  (9, 13, 2, 2499),
  (10, 10, 1, 2199),
  (10, 15, 1, 1999),
  (11, 2, 1, 6299),
  (11, 15, 3, 1999),
  (11, 18, 1, 999),
  (12, 7, 1, 3499),
  (12, 13, 2, 2499),
  (13, 8, 1, 2799),
  (14, 20, 1, 649),
  (15, 20, 3, 649),
  (16, 12, 1, 1899),
  (16, 16, 1, 599),
  (17, 4, 2, 1299),
  (17, 7, 1, 3499),
  (17, 15, 2, 1999),
  (18, 6, 2, 1149),
  (18, 13, 1, 2499),
  (18, 17, 1, 899),
  (19, 3, 1, 3999),
  (19, 9, 2, 749),
  (20, 10, 1, 2199),
  (20, 13, 1, 2499),
  (21, 2, 1, 6299),
  (21, 8, 1, 2799),
  (22, 1, 1, 8499),
  (22, 16, 2, 599),
  (23, 10, 2, 2199),
  (23, 12, 1, 1899),
  (24, 2, 1, 6299),
  (24, 13, 3, 2499),
  (25, 10, 1, 2199);

insert into payments (order_id, amount, payment_method, paid_at, status) values
  (1, 4897, 'Credit Card', '2026-10-03 11:20:00', 'COMPLETED'),
  (2, 6948, 'Debit Card', '2026-10-05 16:45:00', 'COMPLETED'),
  (3, 599, 'Cash', '2026-10-08 12:10:00', 'COMPLETED'),
  (4, 6597, 'Cash', '2026-10-11 18:30:00', 'COMPLETED'),
  (5, 10097, 'UPI', '2026-10-14 10:05:00', 'COMPLETED'),
  (6, 1898, 'UPI', '2026-10-17 19:15:00', 'COMPLETED'),
  (7, 10994, 'Credit Card', '2026-10-20 13:40:00', 'COMPLETED'),
  (8, 3398, 'UPI', '2026-10-22 17:25:00', 'COMPLETED'),
  (9, 7797, 'Cash', '2026-10-25 11:55:00', 'COMPLETED'),
  (10, 4198, 'Debit Card', '2026-10-28 15:10:00', 'COMPLETED'),
  (11, 13295, 'Net Banking', '2026-11-01 12:30:00', 'COMPLETED'),
  (12, 8497, 'Cash', '2026-11-03 20:05:00', 'COMPLETED'),
  (13, 2799, 'UPI', '2026-11-05 14:20:00', 'COMPLETED'),
  (14, 649, 'UPI', '2026-11-08 10:45:00', 'REFUNDED'),
  (15, 1947, 'Cash', '2026-11-10 18:00:00', 'COMPLETED'),
  (16, 2498, 'UPI', '2026-11-14 11:15:00', 'COMPLETED'),
  (17, 10095, 'Credit Card', '2026-11-14 15:40:00', 'COMPLETED'),
  (18, 5696, 'Debit Card', '2026-11-14 19:20:00', 'COMPLETED'),
  (19, 5497, 'Net Banking', '2026-11-17 13:05:00', 'COMPLETED'),
  (20, 4698, 'Cash', '2026-11-19 16:35:00', 'COMPLETED'),
  (21, 9098, 'Credit Card', '2026-11-21 12:50:00', 'FAILED'),
  (21, 9098, 'UPI', '2026-11-21 13:50:00', 'COMPLETED'),
  (22, 9697, 'UPI', '2026-11-23 18:10:00', 'COMPLETED'),
  (23, 6297, 'Cash on Delivery', '2026-11-24 11:30:00', 'PENDING'),
  (24, 13796, 'UPI', '2026-11-25 17:45:00', 'REFUNDED'),
  (25, 2199, 'Cash on Delivery', '2026-11-26 14:15:00', 'PENDING');

select 'customers' as table_name, count(*) as total_rows from customers
union all select 'suppliers', count(*) from suppliers
union all select 'categories', count(*) from categories
union all select 'products', count(*) from products
union all select 'stores', count(*) from stores
union all select 'inventory', count(*) from inventory
union all select 'orders', count(*) from orders
union all select 'order_items', count(*) from order_items
union all select 'payments', count(*) from payments;

select products.product_name, sum(order_items.quantity) as units_sold, sum(order_items.quantity * order_items.unit_price_at_sale) as revenue
from order_items
join products on order_items.product_id = products.product_id
where order_items.order_id not in (select order_id from orders where status = 'CANCELLED')
group by products.product_name
order by revenue desc;

select inventory.store_id, products.product_name, inventory.quantity_on_hand, inventory.reorder_level
from inventory
join products on inventory.product_id = products.product_id
where inventory.quantity_on_hand <= inventory.reorder_level;

select orders.order_id, orders.customer_id, orders.order_date, order_items.product_id, order_items.quantity
from orders
join order_items on orders.order_id = order_items.order_id
where date(orders.order_date) = '2026-11-14';

select * from products
where supplier_id = (select supplier_id from suppliers where supplier_code = 'S00123');