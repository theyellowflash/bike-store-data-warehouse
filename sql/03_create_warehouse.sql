-- Star schema: one fact table (SalesFact) and six dimensions.
CREATE DATABASE BikeForSale_DW;
GO
USE BikeForSale_DW;
GO

CREATE TABLE Staff
(
    staff_key INT IDENTITY(1,1) PRIMARY KEY ,
    staff_id VARCHAR(5) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR (255) NOT NULL UNIQUE,
    phone VARCHAR (25),
    manager_id VARCHAR(5)
);

CREATE TABLE Store
(
    store_key INT IDENTITY(1,1) primary key,
    store_id VARCHAR(5) NOT NULL, 
    store_name VARCHAR (255) NOT NULL, 
    phone VARCHAR (25),
    email VARCHAR (255),
    street VARCHAR (255),
    city VARCHAR (255),
    state VARCHAR (10),
    zip_code VARCHAR (5)
);

CREATE TABLE Orders
(
    order_key INT IDENTITY(1,1) primary key,
    order_id VARCHAR(10) NOT NULL,
    order_status_name VARCHAR(20) NOT NULL,
    required_date DATE,
    shipped_date DATE
);

CREATE TABLE customer
(
    customer_key INT IDENTITY(1,1) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL, 
    first_name VARCHAR (255) NOT NULL, 
    last_name VARCHAR (255) NOT NULL, 
    phone VARCHAR (25),
    email VARCHAR (255) NOT NULL, 
    street VARCHAR (255),
    city VARCHAR (50),
    state VARCHAR (25),
    zip_code VARCHAR (5) 
);

CREATE TABLE Product
(
    product_key INT IDENTITY(1,1) PRIMARY KEY,
    product_id VARCHAR(10) NOT NULL, 
    product_name VARCHAR (255) NOT NULL, 
    brand_name VARCHAR(255) NOT NULL, 
    category_name VARCHAR(255) NOT NULL,
    model_year INT NOT NULL,
    list_price DECIMAL (10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    stock_quantity_date date NOT NULL
);

CREATE TABLE [Time]
(
    time_key INT IDENTITY(1,1) PRIMARY KEY,
    date date not null,
    dayOfMonth DECIMAL(2,0) NOT NULL,
    dayOfYear DECIMAL(3,0) NOT NULL,
    dayName VARCHAR(10) NOT NULL,
    quarterOfYear DECIMAL(1,0) NOT NULL,
    year DECIMAL(4,0) NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    isHoliday BIT NOT NULL
);

CREATE TABLE SalesFact
(
    staff_key INT NOT NULL foreign key references Staff(staff_key),
    customer_key INT NOT NULL foreign key references customer(customer_key),
    store_key INT NOT NULL foreign key references store(store_key),
    time_key INT NOT NULL foreign key references time(time_key),
    product_key INT NOT NULL foreign key references product(product_key),
    order_key INT NOT NULL foreign key references orders(order_key),
    quantity INT NOT NULL,
    discount FLOAT NOT NULL,
    CONSTRAINT SalesKey PRIMARY KEY (order_key, staff_key, customer_key, store_key, time_key, product_key)
);
