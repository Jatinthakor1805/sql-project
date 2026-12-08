
mysql> CREATE database Data_Digger;
Query OK, 1 row affected (0.415 sec)

mysql> use Data_Digger;
Database changed
mysql> create table customers (
    -> customer_id INT PRIMARY KEY,
    -> name VARCHAR(30),
    -> email VARCHAR(30),
    -> address VARCHAR(30)
    -> );
Query OK, 0 rows affected (0.600 sec)

mysql> insert into customers VALUES (1, 'Jatin' ,  'jatin@gmail.com' , 'Ahemdabad' );
Query OK, 1 row affected (0.261 sec)

mysql> insert into customers VALUES (2, 'Milan' ,  'milan@gmail.com' , 'Bhavnagar' );
Query OK, 1 row affected (0.024 sec)

mysql> insert into customers VALUES (3, 'Khusi' ,  'khusi@gmail.com' , 'Surat' );
Query OK, 1 row affected (0.019 sec)

mysql> insert into customers VALUES (4, 'Harsh' ,  'harsh@gmail.com' , 'Rajkot' );
Query OK, 1 row affected (0.027 sec)

mysql> insert into customers VALUES (5, 'Parth' ,  'parth@gmail.com' , 'Ahemdabad' );
Query OK, 1 row affected (0.026 sec)

mysql> select *from customers;
+-------------+-------+-----------------+-----------+
| customer_id | name  | email           | address   |
+-------------+-------+-----------------+-----------+
|           1 | Jatin | jatin@gmail.com | Ahemdabad |
|           2 | Milan | milan@gmail.com | Bhavnagar |
|           3 | Khusi | khusi@gmail.com | Surat     |
|           4 | Harsh | harsh@gmail.com | Rajkot    |
|           5 | Parth | parth@gmail.com | Ahemdabad |
+-------------+-------+-----------------+-----------+
5 rows in set (0.016 sec)

mysql> UPDATE customers
    -> set address = 'Bhuj'
    -> where customer_id = 1;
Query OK, 1 row affected (0.252 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> Select *from customers ;
+-------------+-------+-----------------+-----------+
| customer_id | name  | email           | address   |
+-------------+-------+-----------------+-----------+
|           1 | Jatin | jatin@gmail.com | Bhuj      |
|           2 | Milan | milan@gmail.com | Bhavnagar |
|           3 | Khusi | khusi@gmail.com | Surat     |
|           4 | Harsh | harsh@gmail.com | Rajkot    |
|           5 | Parth | parth@gmail.com | Ahemdabad |
+-------------+-------+-----------------+-----------+
5 rows in set (0.012 sec)

mysql> select name from customers where name = 'Alice';
Empty set (0.017 sec)

mysql> UPDATE customers
    -> set name = 'Alice'
    -> where customer_id = 1;
Query OK, 1 row affected (0.262 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> select name;
ERROR 1054 (42S22): Unknown column 'name' in 'field list'
mysql> select name from customers where name = 'Alice';
+-------+
| name  |
+-------+
| Alice |
+-------+
1 row in set (0.014 sec)

mysql> create table orders(
    ->  order_id INT Primary key,
    ->  customer_id int REFERENCES customers(customer_id) ,
    ->  order_date date,
    ->  totalamount decimal(10,2)
    ->  );
Query OK, 0 rows affected (0.660 sec)

mysql> insert into customers VALUES (5, 'Parth' ,  'parth@gmail.com' , 'Ahemdabad' );
ERROR 1062 (23000): Duplicate entry '5' for key 'customers.PRIMARY'
mysql> insert into orders values (101, 1, '2026-11-10', 1500.00);
Query OK, 1 row affected (0.339 sec)

mysql> insert into orders values (102, 2, '2026-11-15', 3200.50);
Query OK, 1 row affected (0.022 sec)

mysql> insert into orders values (103, 3, '2026-11-20', 850.00);
Query OK, 1 row affected (0.029 sec)

mysql> insert into orders values (104, 4, '2026-11-25', 4500.00);
Query OK, 1 row affected (0.021 sec)

mysql> insert into orders values (105, 5, '2026-11-29', 2100.75);
Query OK, 1 row affected (0.205 sec)

mysql> SELECT *FROM orders;
+----------+-------------+------------+-------------+
| order_id | customer_id | order_date | totalamount |
+----------+-------------+------------+-------------+
|      101 |           1 | 2026-11-10 |     1500.00 |
|      102 |           2 | 2026-11-15 |     3200.50 |
|      103 |           3 | 2026-11-20 |      850.00 |
|      104 |           4 | 2026-11-25 |     4500.00 |
|      105 |           5 | 2026-11-29 |     2100.75 |
+----------+-------------+------------+-------------+
5 rows in set (0.170 sec)

mysql>  select *from orders where customer_id = 1;
+----------+-------------+------------+-------------+
| order_id | customer_id | order_date | totalamount |
+----------+-------------+------------+-------------+
|      101 |           1 | 2026-11-10 |     1500.00 |
+----------+-------------+------------+-------------+
1 row in set (0.294 sec)

mysql>  update orders
    ->  set totalamount = 999.99
    ->  where order_id = 103;
Query OK, 1 row affected (0.114 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>  select *from orders;
+----------+-------------+------------+-------------+
| order_id | customer_id | order_date | totalamount |
+----------+-------------+------------+-------------+
|      101 |           1 | 2026-11-10 |     1500.00 |
|      102 |           2 | 2026-11-15 |     3200.50 |
|      103 |           3 | 2026-11-20 |      999.99 |
|      104 |           4 | 2026-11-25 |     4500.00 |
|      105 |           5 | 2026-11-29 |     2100.75 |
+----------+-------------+------------+-------------+
5 rows in set (0.018 sec)

mysql>  delete from orders where order_id = 102;
Query OK, 1 row affected (0.265 sec)

mysql> select *from orders;
+----------+-------------+------------+-------------+
| order_id | customer_id | order_date | totalamount |
+----------+-------------+------------+-------------+
|      101 |           1 | 2026-11-10 |     1500.00 |
|      103 |           3 | 2026-11-20 |      999.99 |
|      104 |           4 | 2026-11-25 |     4500.00 |
|      105 |           5 | 2026-11-29 |     2100.75 |
+----------+-------------+------------+-------------+
4 rows in set (0.011 sec)

mysql>  select *from orders where order_date >= curdate ()-interval 30 day;
ERROR 1630 (42000): FUNCTION data_digger.curdate does not exist. Check the 'Function Name Parsing and Resolution' section in the Reference Manual
mysql>  select *from orders where order_date>=curdate()-interval 30 day;
+----------+-------------+------------+-------------+
| order_id | customer_id | order_date | totalamount |
+----------+-------------+------------+-------------+
|      101 |           1 | 2026-11-10 |     1500.00 |
|      103 |           3 | 2026-11-20 |      999.99 |
|      104 |           4 | 2026-11-25 |     4500.00 |
|      105 |           5 | 2026-11-29 |     2100.75 |
+----------+-------------+------------+-------------+
4 rows in set (0.313 sec)

mysql>  select max(totalamount) as hight,min(totalamount) as loest,avg(totalamount)as avreg from orders;
+---------+--------+-------------+
| hight   | loest  | avreg       |
+---------+--------+-------------+
| 4500.00 | 999.99 | 2275.185000 |
+---------+--------+-------------+
1 row in set (0.257 sec)

mysql> CREATE TABLE Products(
    ->  product_id INT primary key,
    ->  product_name varchar(30),
    ->  price decimal (10,2) not null ,
    ->  stock int
    ->  );
Query OK, 0 rows affected (0.450 sec)

mysql>  insert into products values (1, 'wireless mouse', 650.00, 25);
Query OK, 1 row affected (0.089 sec)

mysql> insert into products values (2, 'mechanical keyboard', 1850.00, 15);
Query OK, 1 row affected (0.019 sec)

mysql> insert into products values (3, 'usb hub', 450.00, 40);
Query OK, 1 row affected (0.015 sec)

mysql> insert into products values (4, 'gaming headset', 1299.00, 10);
Query OK, 1 row affected (0.016 sec)

mysql> insert into products values (5, 'webcam hd', 950.00, 0);
Query OK, 1 row affected (0.223 sec)

mysql> select *from products;
+------------+---------------------+---------+-------+
| product_id | product_name        | price   | stock |
+------------+---------------------+---------+-------+
|          1 | wireless mouse      |  650.00 |    25 |
|          2 | mechanical keyboard | 1850.00 |    15 |
|          3 | usb hub             |  450.00 |    40 |
|          4 | gaming headset      | 1299.00 |    10 |
|          5 | webcam hd           |  950.00 |     0 |
+------------+---------------------+---------+-------+
5 rows in set (0.017 sec)

mysql> select *from products order by price desc;
+------------+---------------------+---------+-------+
| product_id | product_name        | price   | stock |
+------------+---------------------+---------+-------+
|          2 | mechanical keyboard | 1850.00 |    15 |
|          4 | gaming headset      | 1299.00 |    10 |
|          5 | webcam hd           |  950.00 |     0 |
|          1 | wireless mouse      |  650.00 |    25 |
|          3 | usb hub             |  450.00 |    40 |
+------------+---------------------+---------+-------+
5 rows in set (0.216 sec)

mysql> update products set price = 500.00 where product_id = 3;
Query OK, 1 row affected (0.259 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> select *from products;
+------------+---------------------+---------+-------+
| product_id | product_name        | price   | stock |
+------------+---------------------+---------+-------+
|          1 | wireless mouse      |  650.00 |    25 |
|          2 | mechanical keyboard | 1850.00 |    15 |
|          3 | usb hub             |  500.00 |    40 |
|          4 | gaming headset      | 1299.00 |    10 |
|          5 | webcam hd           |  950.00 |     0 |
+------------+---------------------+---------+-------+
5 rows in set (0.010 sec)

mysql> delete from products where stock = 0;
Query OK, 1 row affected (0.256 sec)

mysql> select *from products;
+------------+---------------------+---------+-------+
| product_id | product_name        | price   | stock |
+------------+---------------------+---------+-------+
|          1 | wireless mouse      |  650.00 |    25 |
|          2 | mechanical keyboard | 1850.00 |    15 |
|          3 | usb hub             |  500.00 |    40 |
|          4 | gaming headset      | 1299.00 |    10 |
+------------+---------------------+---------+-------+
4 rows in set (0.013 sec)

mysql> select * from products where price between 500 and 2000;
+------------+---------------------+---------+-------+
| product_id | product_name        | price   | stock |
+------------+---------------------+---------+-------+
|          1 | wireless mouse      |  650.00 |    25 |
|          2 | mechanical keyboard | 1850.00 |    15 |
|          3 | usb hub             |  500.00 |    40 |
|          4 | gaming headset      | 1299.00 |    10 |
+------------+---------------------+---------+-------+
4 rows in set (0.226 sec)

mysql> select max(price) as expenciv , min(price) as chipest from products;
+----------+---------+
| expenciv | chipest |
+----------+---------+
|  1850.00 |  500.00 |
+----------+---------+
1 row in set (0.013 sec)

mysql>  create table odetails (
    ->  odetails_id int primary key,
    ->  order_id int REFERENCES orders(order_id),
    ->  product_id int REFERENCES products (product_id),
    ->  quantity int,
    ->  subtotal decimal (10,2)
    ->  );
Query OK, 0 rows affected (0.727 sec)

mysql>
mysql> insert into odetails values (1, 101, 1, 2, 1300.00);
Query OK, 1 row affected (0.278 sec)

mysql> insert into odetails values (2, 102, 2, 1, 1850.00);
ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails (`data_digger`.`odetails`, CONSTRAINT `odetails_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`))
mysql> insert into odetails values (3, 101, 3, 3, 1350.00);
Query OK, 1 row affected (0.020 sec)

mysql> insert into odetails values (4, 103, 4, 2, 2598.00);
Query OK, 1 row affected (0.019 sec)

mysql> insert into odetails values (5, 104, 1, 4, 2600.00);
Query OK, 1 row affected (0.122 sec)

mysql> select *from odetails;
+-------------+----------+------------+----------+----------+
| odetails_id | order_id | product_id | quantity | subtotal |
+-------------+----------+------------+----------+----------+
|           1 |      101 |          1 |        2 |  1300.00 |
|           3 |      101 |          3 |        3 |  1350.00 |
|           4 |      103 |          4 |        2 |  2598.00 |
|           5 |      104 |          1 |        4 |  2600.00 |
+-------------+----------+------------+----------+----------+
4 rows in set (0.012 sec)

mysql>  select *from odetails where order_id = 101;
+-------------+----------+------------+----------+----------+
| odetails_id | order_id | product_id | quantity | subtotal |
+-------------+----------+------------+----------+----------+
|           1 |      101 |          1 |        2 |  1300.00 |
|           3 |      101 |          3 |        3 |  1350.00 |
+-------------+----------+------------+----------+----------+
2 rows in set (0.019 sec)

mysql>  select sum(subtotal) as total_revanue from orders;
ERROR 1054 (42S22): Unknown column 'subtotal' in 'field list'
mysql>  select sum(totalamount) as total_revanue from orders;
+---------------+
| total_revanue |
+---------------+
|       9100.74 |
+---------------+
1 row in set (0.024 sec)

mysql>  =>select p.product_id, p.product_name, sum(od.quantity) as total_ordered_qty from products p join odetails od on p.product_id = od.product_id group by p.product_id, p.product_name order by total_ordered_qty desc limit 3;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '=>select p.product_id, p.product_name, sum(od.quantity) as total_ordered_qty fro' at line 1
mysql>  group by p.product_id, p.product_name order by total_ordered_qty desc limit 3;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'group by p.product_id, p.product_name order by total_ordered_qty desc limit 3' at line 1
mysql> SELECT
    ->     p.product_id,
    ->     p.product_name,
    ->     SUM(od.quantity) AS total_ordered_qty
    -> FROM products AS p
    -> INNER JOIN odetails AS od
    ->     ON p.product_id = od.product_id
    -> GROUP BY p.product_id, p.product_name
    -> ORDER BY total_ordered_qty DESC
    -> LIMIT 3;
+------------+----------------+-------------------+
| product_id | product_name   | total_ordered_qty |
+------------+----------------+-------------------+
|          1 | wireless mouse |                 6 |
|          3 | usb hub        |                 3 |
|          4 | gaming headset |                 2 |
+------------+----------------+-------------------+
3 rows in set (0.117 sec)

mysql> select product_id,count(*) as sold from odetails where product_id=1 group by product_id;
+------------+------+
| product_id | sold |
+------------+------+
|          1 |    2 |
+------------+------+
1 row in set (0.228 sec)

mysql>