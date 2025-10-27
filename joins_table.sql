name-supriya priyadarsani pati;
Tasks-INNER JOIN,LEFT JOIN,RIGHT JOIN;

USE ecommerce_db;
create table customer(
customer_id int auto_increment primary key,
name varchar(100),
email varchar(100)
);
 create table orderss(
 order_id int auto_increment primary key,
 customer_id int,
 product_name varchar(50),
 order_date date,
 foreign key(customer_id) references customer (customer_id)
 );
 insert into customer (name,email) values 
 ('debapriya roul','debapriya@gmail.com'),
 ('swatisriya pattnaik','swatisriya@gmail.com'),
 ('maheswata barala','maheswata@gmail.com'),
 ('krisma pati','karisma@gmail.com');
 select * from customer;
 insert into customer (name,email) values
 ('biswarupa behera','biswarupa@gmail.com'),
 ('tirtha barala','barala@gmail.com');

 insert into orderss(customer_id,product_name,order_date) values
 (1,'laptop','2024-07-22'),
 (1,'mouse','2024-07-23'),
 (2,'connector','2025-01-07'),
 (3,'monitor','2025-03-25'),
 (4,'bag','2025-10-27'),
 (2,'watch','2025-01-22');
 
 
 
 select * from orderss;
 

 --- inner join ---
 select * from customer
 inner join 
 orderss
 on customer.customer_id=orderss.customer_id;
 
 --- left join ---
 select * from customer 
 left join 
 orderss
 on customer.customer_id=orderss.customer_id;
 --- right join ---
 select* from customer
 right join 
 orderss
 on customer.customer_id=orderss.customer_id;

 --- full join---

 select * from customer 
 left join 
 orderss
 on customer.customer_id=orderss.customer_id
 union
 select* from customer
 right join 
 orderss
 on customer.customer_id=orderss.customer_id;
 

 Tools Used - mysql workbench,vscode,git/github,youtube(video);