

CREATE TABLE item_types(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE items(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL UNIQUE,
item_type_id  INT NOT NULL,

FOREIGN KEY (item_type_id)
REFERENCES item_types(id)
);


CREATE TABLE cities(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL 
);
CREATE TABLE customers(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
birthday DATE,
city_id INT NOT NULL,

FOREIGN KEY (city_id)
REFERENCES cities (id)
);


CREATE TABLE orders(
id  INT PRIMARY KEY AUTO_INCREMENT,
customer_id  INT NOT NULL,
FOREIGN KEY (customer_id)
REFERENCES customers (id)
);

CREATE TABLE order_items(
 order_id INT,
 item_id INT,
 PRIMARY KEY(order_id,item_id),
 
 FOREIGN KEY (order_id)
 REFERENCES orders(id),
 
 FOREIGN KEY (item_id)
 REFERENCES items(id)
);