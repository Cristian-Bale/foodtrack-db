CREATE DATABASE FoodTrack_DB

USE FoodTrack_DB;

--Creación de tablas


--- hay que empezar de nuevo.. falta los foreign y primero va foodtracks


-- 1- Tabla de Foodtracks
CREATE TABLE foodtrucks (
	foodtruck_id INT PRIMARY KEY,
	name NVARCHAR(50) NOT NULL,
	cuisine_type NVARCHAR(50) NOT NULL,
	city NVARCHAR (50)
     );
	

-- 2. Tabla Locations (Ubicaciones)
CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    foodtruck_id INT NOT NULL,
    location_date DATE,
    zone NVARCHAR(100),
    CONSTRAINT FK_locations_foodtrucks FOREIGN KEY (foodtruck_id) 
        REFERENCES foodtrucks (foodtruck_id)
);


--3- Tabla de productos
CREATE TABLE products (
	product_id INT PRIMARY KEY,
	foodtruck_id INT NOT NULL,
	name NVARCHAR(50) NOT NULL,
	price DECIMAL (10,2) NOT NULL,
	stock INT NOT NULL,
	 CONSTRAINT FK_products_foodtrucks FOREIGN KEY (foodtruck_id) 
        REFERENCES foodtrucks(foodtruck_id)
	);

--4 Tabla de ordenes
CREATE TABLE orders (
	order_id INT PRIMARY KEY,
	foodtruck_id INT NOT NULL,
	order_date DATE NOT NULL,
	status NVARCHAR (50) NOT NULL,
	total DECIMAL (10,2) NOT NULL,
	CONSTRAINT FK_orders_foodtrucks FOREIGN KEY (foodtruck_id) 
        REFERENCES foodtrucks(foodtruck_id)
	);
	
--5 Tabla de items en orden
CREATE TABLE order_items (
	order_item_id INT PRIMARY KEY,
	order_id INT,
	product_id INT,
	quantity INT,
	CONSTRAINT FK_orders_items_orders FOREIGN KEY (order_id) 
        REFERENCES orders(order_id),
	CONSTRAINT FK_orders_items_product FOREIGN KEY (product_id) 
        REFERENCES products(product_id)

);

--Agregar columna de tiempo en order_items

ALTER TABLE order_items
	ADD order_time DATETIME  NOT NULL DEFAULT GETDATE()


	
	
