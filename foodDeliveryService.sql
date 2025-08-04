CREATE TABLE addresses (
    address_id INT PRIMARY KEY, 
    street VARCHAR(100), 
    house VARCHAR(20), 
    entrance VARCHAR(20), --подъезд 
    apartment VARCHAR(20), 
    city VARCHAR(50), 
    country VARCHAR(50) 
);

CREATE TABLE couriers ( 
    courier_id INT PRIMARY KEY, 
    first_name VARCHAR(50) NOT NULL, 
    last_name VARCHAR(50) NOT NULL, 
    phone VARCHAR(20) NOT NULL UNIQUE, 
    rating DECIMAL(2,2) 
);

CREATE TABLE users ( 
    user_id INT PRIMARY KEY, 
    first_name VARCHAR(50) NOT NULL, 
    last_name VARCHAR(50) NOT NULL, 
    email VARCHAR(100), 
    phone VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE restaurants ( 
    restaurant_id INT PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    cuisine VARCHAR(50), 
    phone VARCHAR(20), 
    working_hours VARCHAR(20), 
    rating DECIMAL(2,1)
);

CREATE TABLE user_addresses (
    user_id INT,
    address_id INT,
    is_primary INT DEFAULT, 
    PRIMARY KEY (user_id, address_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (address_id) REFERENCES addresses(address_id)
);

CREATE TABLE restaurant_addresses (
    restaurant_id INT,
    address_id INT,
    PRIMARY KEY (restaurant_id, address_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (address_id) REFERENCES addresses(address_id)
);

create table orders ( 
    order_id int primary key, 
    user_id int, 
    restaurant_id int, 
    courier_id int, 
    order_date date, --хранит и дату, и время 
    total_price decimal(10,2), 
    order_status varchar(20),
    payment_method varchar(20), 
    FOREIGN KEY (user_id) REFERENCES users(user_id), 
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id), 
    FOREIGN KEY (courier_id) REFERENCES couriers(courier_id) 
);

create table order_addresses (
    order_id int,
    address_id int,
    PRIMARY KEY (order_id, address_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (address_id) REFERENCES addresses(address_id)
);

CREATE TABLE menu ( 
    menu_item_id INT PRIMARY KEY,
    menu_item_name VARCHAR(255) NOT NULL,
    description VARCHAR(255), 
    price DECIMAL(10,2) NOT NULL, 
    category VARCHAR(50), 
    restaurant_id INT REFERENCES restaurants(restaurant_id) 
);

--что внутри заказа
CREATE TABLE order_items (
    order_items_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id), 
    menu_item_id INT REFERENCES menu(menu_item_id),
    quantity INT NOT NULL 
); 


INSERT INTO users VALUES (1, 'Anastasiya', 'Sitchenko', 'sitchenko.aa@gmail.com', '87083712423'); 
INSERT INTO users VALUES (2, 'Farukh', 'Iminov', 'juicenevereye@gmail.com', '87779460125'); 
INSERT INTO users VALUES (3, 'Igor', 'Ruzhilov', 'igor.ruzhilov@gmail.com', '87052345678'); 
INSERT INTO users VALUES (4, 'Emily', 'Williams', 'emilyw@gmail.com', '87772678910'); 
INSERT INTO users VALUES (5, 'David', 'Brown', 'davidbrown@gmail.com', '87051234567'); 
INSERT INTO users VALUES (6, 'Olivia', 'Davis', 'olivia.davis@gmail.com', '87775512125'); 
INSERT INTO users VALUES (7, 'James', 'Miller', 'jamesmiller@gmail.com', '87776543210'); 
INSERT INTO users VALUES (8, 'Ava', 'Wilson', 'avaw@gmail.com', '87051238745'); 
INSERT INTO users VALUES (9, 'Benjamin', 'Moore', 'benjaminmoore@gmail.com', '87779854321'); 
INSERT INTO users VALUES (10, 'Sophia', 'Taylor', 'sophia.taylor@gmail.com', '87058901234'); 
INSERT INTO users VALUES (11, 'William', 'Anderson', 'william.anderson@gmail.com', '87771257015'); 
INSERT INTO users VALUES (12, 'Charlotte', 'Thomas', 'charlotte.thomas@gmail.com', '87081098765'); 
INSERT INTO users VALUES (13, 'Oliver', 'Jackson', 'oliverjackson@gmail.com', '87052345679'); 
INSERT INTO users VALUES (14, 'Mia', 'White', 'miawhite@gmail.com', '87087078754'); 
INSERT INTO users VALUES (15, 'Ethan', 'Harris', 'ethanh@gmail.com', '87775551212'); 
INSERT INTO users VALUES (16, 'Amelia', 'Martin', 'ameliamartin@gmail.com', '87052347638'); 
INSERT INTO users VALUES (17, 'Noah', 'Thompson', 'noah.thompson@gmail.com', '87056543210'); 
INSERT INTO users VALUES (18, 'Ella', 'Walker', 'ellawalker@gmail.com', '87081272594'); 
INSERT INTO users VALUES (19, 'Liam', 'Lee', 'liamlee@gmail.com', '87087686576'); 
INSERT INTO users VALUES (20, 'Harper', 'Green', 'harpergreen@gmail.com', '87778304677');


INSERT INTO couriers VALUES (1, 'Abigail', 'Takahashi', '87010391419', 5.0); 
INSERT INTO couriers VALUES (2, 'Adrian', 'Lewis', '87011096829', 4.9); 
INSERT INTO couriers VALUES (3, 'Aiden', 'Kuznetsov', '87011898248', 4.9); 
INSERT INTO couriers VALUES (4, 'Henry', 'Ortega', '87015173741', 4.7); 
INSERT INTO couriers VALUES (5, 'Isabella', 'Stevenson', '87018824466', 5.0); 
INSERT INTO couriers VALUES (6, 'Bianca', 'Adams', '87051238807', 4.1); 
INSERT INTO couriers VALUES (7, 'Eliot', 'Young', '87051663034', 3.8); 
INSERT INTO couriers VALUES (8, 'Camila', 'Campbell', '87055463480', 4.0); 
INSERT INTO couriers VALUES (9, 'Lucas', 'Mitchell', '87057062670', 4.8); 
INSERT INTO couriers VALUES (10,'Gabriella', 'Hernandez', '87057220138', 5.0); 
INSERT INTO couriers VALUES (11,'Maya', 'Garcia', '87059088611', 4.0); 
INSERT INTO couriers VALUES (12,'Natalia', 'Evans', '87086811235', 4.5); 
INSERT INTO couriers VALUES (13,'Maria', 'Martinez', '87087311875', 4.2); 
INSERT INTO couriers VALUES (14,'Samuel', 'Roberts', '87088667600', 2.7); 
INSERT INTO couriers VALUES (15,'Matteo', 'Silva', '87089804442', 5.0); 
INSERT INTO couriers VALUES (16,'Sophie', 'Scott', '87771251337', 5.0); 
INSERT INTO couriers VALUES (17,'Victoria', 'Allen', '87772855873', 4.9); 
INSERT INTO couriers VALUES (18,'Serena', 'King', '87773746117', 4.5); 
INSERT INTO couriers VALUES (19,'Elle', 'Turner', '87774286570', 4.7); 
INSERT INTO couriers VALUES (20,'Zara', 'Ramirez', '87775379134', 3.5);


INSERT INTO addresses VALUES (1, 'Kabanbay Batyr St.', '12A', '3', '45', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (2, 'Abay Avenue', '105', '1', '12', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (3, 'Zheltoksan St.', '47', '2', '78', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (4, 'Satpayev St.', '60', '4', '30', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (5, 'Nazarbayev Avenue', '25', '5', '10', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (6, 'Dostyk Avenue', '89', '1', '56', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (7, 'Al-Farabi Avenue', '123', '2', '98', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (8, 'Tole Bi St.', '45', '3', '23', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (9, 'Bogenbai Batyr St.', '7', '4', '11', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (10, 'Pushkin St.', '32B', '6', '67', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (11, 'Zhandosov St.', '13', '2', '88', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (12, 'Seifullin Avenue', '96', '1', '5', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (13, 'Rayimbek Avenue', '140', '2', '45', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (14, 'Baitursynov St.', '52', '5', '33', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (15, 'Auezov St.', '66A', '3', '21', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (16, 'Kazybek Bi St.', '10', '4', '9', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (17, 'Abylai Khan Avenue', '27', '1', '49', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (18, 'Kurmangazy St.', '38', '2', '72', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (19, 'Zhibek Zholy St.', '14', '3', '25', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (20, 'Shevchenko St.', '9', '6', '15', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (21, 'Gogol St', '53', '2', '37', 'Almaty', 'Kazakhstan'); 
INSERT INTO addresses VALUES (22, 'Gogol St.', '87', NULL, NULL, 'Almaty', 'Kazakhstan');  --del papa
INSERT INTO addresses VALUES (23, 'Bukhar Zhyrau Boulevard', '66', null, null, 'Almaty', 'Kazakhstan');  --del papa
INSERT INTO addresses VALUES (24, 'Kunaev St.', '85', null, null, 'Almaty', 'Kazakhstan');  --daredzhani
INSERT INTO addresses VALUES (25, 'Dostyk Avenue', '71', null, null, 'Almaty', 'Kazakhstan');  --daredzhani
INSERT INTO addresses VALUES (26, 'Tole Bi St.', '64', null, null, 'Almaty', 'Kazakhstan');  --del cappuccino
INSERT INTO addresses VALUES (27, 'Abay Avenue', '17', null, null, 'Almaty', 'Kazakhstan'); --six coffee and wine 


INSERT INTO user_addresses VALUES (1, 5, 1); 
INSERT INTO user_addresses VALUES (1, 19, 0); 
INSERT INTO user_addresses VALUES (2, 7, 1); 
INSERT INTO user_addresses VALUES (3, 9, 1); 
INSERT INTO user_addresses VALUES (4, 1, 1); 
INSERT INTO user_addresses VALUES (5, 2, 1); 
INSERT INTO user_addresses VALUES (6,20, 1 ); 
INSERT INTO user_addresses VALUES (7, 3, 1); 
INSERT INTO user_addresses VALUES (8, 6, 1); 
INSERT INTO user_addresses VALUES (9, 4, 1); 
INSERT INTO user_addresses VALUES (10, 11, 1); 
INSERT INTO user_addresses VALUES (11, 17, 1); 
INSERT INTO user_addresses VALUES (12, 14, 1); 
INSERT INTO user_addresses VALUES (13, 8, 1); 
INSERT INTO user_addresses VALUES (14, 10, 1); 
INSERT INTO user_addresses VALUES (15, 16, 1); 
INSERT INTO user_addresses VALUES (16, 12, 1); 
INSERT INTO user_addresses VALUES (17, 13, 1); 
INSERT INTO user_addresses VALUES (18, 15, 1); 
INSERT INTO user_addresses VALUES (19, 18, 1); 
INSERT INTO user_addresses VALUES (20, 21, 1); 


INSERT INTO restaurants VALUES (1, 'Del Papa', 'Italian', '87717228231', '10:00-24:00', 4.9); 
INSERT INTO restaurants VALUES (2, 'Del Papa', 'Italian', '87717228221', '10:00-24:00', 4.4); 
INSERT INTO restaurants VALUES (3, 'Daredzhani', 'Georgian', '87717228291', '10:00-23:00', 5.0); 
INSERT INTO restaurants VALUES (4, 'Daredzhani', 'Georgian', '87717228295', '10:00-23:00', 4.1); 
INSERT INTO restaurants VALUES (5, 'Del Cappuccino', null, '87003366141', 'Around the clock', 4.5); 
INSERT INTO restaurants VALUES (6, 'Six Coffee and Wine', null, '87055688397', '08:00-01:00', 4.5); 


INSERT INTO restaurant_addresses VALUES (1, 22); 
INSERT INTO restaurant_addresses VALUES (2, 23); 
INSERT INTO restaurant_addresses VALUES (3, 24); 
INSERT INTO restaurant_addresses VALUES (4, 25); 
INSERT INTO restaurant_addresses VALUES (5, 26); 
INSERT INTO restaurant_addresses VALUES (6, 27);


INSERT INTO orders VALUES (1, 5, 2, 10, TO_DATE('01.09.2024', 'DD.MM.YYYY'), 12500.00, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (2, 1, 1, 15, TO_DATE('02.09.2024', 'DD.MM.YYYY'), 8500.50, 'completed', 'cash'); 
INSERT INTO orders VALUES (3, 10, 3, 7, TO_DATE('02.09.2024', 'DD.MM.YYYY'), 17500.75, 'pending', 'credit_card'); 
INSERT INTO orders VALUES (4, 8, 4, 18, TO_DATE('03.09.2024', 'DD.MM.YYYY'), 3000.00, 'completed', 'paypal'); 
INSERT INTO orders VALUES (5, 2, 6, 2, TO_DATE('04.09.2024', 'DD.MM.YYYY'), 5000.00, 'cancelled', 'credit_card'); 
INSERT INTO orders VALUES (6, 12, 1, 20, TO_DATE('05.09.2024', 'DD.MM.YYYY'), 21000.00, 'completed', 'cash'); 
INSERT INTO orders VALUES (7, 3, 2, 11, TO_DATE('05.09.2024', 'DD.MM.YYYY'), 14000.20, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (8, 15, 5, 8, TO_DATE('06.09.2024', 'DD.MM.YYYY'), 18000.00, 'pending', 'paypal'); 
INSERT INTO orders VALUES (9, 4, 3, 3, TO_DATE('07.09.2024', 'DD.MM.YYYY'), 6200.90, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (10, 6, 6, 16, TO_DATE('08.09.2024', 'DD.MM.YYYY'), 15000.00, 'completed', 'cash'); 
INSERT INTO orders VALUES (11, 7, 2, 4, TO_DATE('09.09.2024', 'DD.MM.YYYY'), 9400.40, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (12, 18, 1, 9, TO_DATE('10.09.2024', 'DD.MM.YYYY'), 11000.00, 'completed', 'paypal'); 
INSERT INTO orders VALUES (13, 14, 4, 14, TO_DATE('11.09.2024', 'DD.MM.YYYY'), 7300.30, 'pending', 'credit_card'); 
INSERT INTO orders VALUES (14, 13, 5, 1, TO_DATE('12.09.2024', 'DD.MM.YYYY'), 500.00, 'cancelled', 'cash'); 
INSERT INTO orders VALUES (15, 9, 3, 12, TO_DATE('13.09.2024', 'DD.MM.YYYY'), 23000.00, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (16, 19, 6, 19, TO_DATE('14.09.2024', 'DD.MM.YYYY'), 6000.00, 'completed', 'cash'); 
INSERT INTO orders VALUES (17, 16, 1, 17, TO_DATE('15.09.2024', 'DD.MM.YYYY'), 20000.00, 'completed', 'credit_card'); 
INSERT INTO orders VALUES (18, 11, 2, 6, TO_DATE('16.09.2024', 'DD.MM.YYYY'), 8900.00, 'completed', 'paypal'); 
INSERT INTO orders VALUES (19, 20, 4, 5, TO_DATE('17.09.2024', 'DD.MM.YYYY'), 12000.50, 'pending', 'credit_card'); 
INSERT INTO orders VALUES (20, 17, 5, 13, TO_DATE('18.09.2024', 'DD.MM.YYYY'), 4000.00, 'completed', 'cash'); 


INSERT INTO order_addresses VALUES (1, 5); 
INSERT INTO order_addresses VALUES (2, 3); 
INSERT INTO order_addresses VALUES (3, 1); 
INSERT INTO order_addresses VALUES (4, 7); 
INSERT INTO order_addresses VALUES (5, 2); 
INSERT INTO order_addresses VALUES (6, 11); 
INSERT INTO order_addresses VALUES (7, 4); 
INSERT INTO order_addresses VALUES (8, 18); 
INSERT INTO order_addresses VALUES (9, 10); 
INSERT INTO order_addresses VALUES (10, 15); 
INSERT INTO order_addresses VALUES (11, 19); 
INSERT INTO order_addresses VALUES (12, 21); 
INSERT INTO order_addresses VALUES (13, 16); 
INSERT INTO order_addresses VALUES (14, 17); 
INSERT INTO order_addresses VALUES (15, 1); 
INSERT INTO order_addresses VALUES (16, 2); 
INSERT INTO order_addresses VALUES (17, 3); 
INSERT INTO order_addresses VALUES (18, 4); 
INSERT INTO order_addresses VALUES (19, 5); 
INSERT INTO order_addresses VALUES (20, 6); 


INSERT INTO menu VALUES (1, 'Spaghetti Carbonara', 'Classic Italian pasta with eggs, cheese, pancetta, and pepper.', 2999.00, 'Pasta', 1); 
INSERT INTO menu VALUES (2, 'Margherita Pizza', 'Traditional pizza topped with fresh mozzarella, tomatoes, and basil.', 2499.00, 'Pizza', 1); 
INSERT INTO menu VALUES (3, 'Lasagna Bolognese', 'Layered pasta with meat sauce, béchamel, and cheese.', 3499.00, 'Pasta', 2); 
INSERT INTO menu VALUES (4, 'Tiramisu', 'Classic Italian dessert made with coffee, mascarpone, and cocoa.', 1999.00, 'Dessert', 2); 
INSERT INTO menu VALUES (5, 'Khachapuri', 'Georgian cheese bread filled with gooey cheese and egg.', 1999.00, 'Appetizer', 3); 
INSERT INTO menu VALUES (6, 'Khinkali', 'Juicy dumplings filled with spiced meat and herbs.', 2499.00, 'Main Course', 3); 
INSERT INTO menu VALUES (7, 'Beef Stroganoff', 'Tender beef in a creamy mushroom sauce served with rice.', 3999.00, 'Main Course', 4); 
INSERT INTO menu VALUES (8, 'Lobio', 'Traditional Georgian bean stew flavored with herbs and spices.', 1599.00, 'Side Dish', 4); 
INSERT INTO menu VALUES (9, 'Espresso', 'Strong coffee brewed by forcing hot water through finely-ground coffee.', 999.00, 'Beverage', 5); 
INSERT INTO menu VALUES (10, 'Cappuccino', 'Espresso with steamed milk and milk foam.', 1299.00, 'Beverage', 5); 
INSERT INTO menu VALUES (11, 'Cinnamon Roll', 'Soft roll topped with icing and cinnamon sugar.', 899.00, 'Pastry', 6); 
INSERT INTO menu VALUES (12, 'Fruit Tart', 'Delicious tart filled with custard and fresh fruits.', 1499.00, 'Dessert', 6); 
INSERT INTO menu VALUES (13, 'Risotto ai Funghi', 'Creamy risotto with wild mushrooms and parmesan.', 3599.00, 'Main Course', 1); 
INSERT INTO menu VALUES (14, 'Pesto Pasta', 'Pasta tossed with fresh basil pesto and parmesan.', 2499.00, 'Pasta', 2); 
INSERT INTO menu VALUES (15, 'Pork Khinkali', 'Juicy dumplings filled with spiced pork and herbs.', 2499.00, 'Main Course', 3); 
INSERT INTO menu VALUES (16, 'Cheese Platter', 'Selection of local and imported cheeses served with bread.', 2999.00, 'Appetizer', 4); 
INSERT INTO menu VALUES (17, 'Latte', 'Espresso with steamed milk and a layer of foam.', 1299.00, 'Beverage', 5); 
INSERT INTO menu VALUES (18, 'Tea Latte', 'Spiced tea mixed with steamed milk.', 1099.00, 'Beverage', 6); 
INSERT INTO menu VALUES (19, 'Pasta Primavera', 'Pasta with seasonal vegetables and olive oil.', 2999.00, 'Pasta', 1); 
INSERT INTO menu VALUES (20, 'Baklava', 'Sweet pastry filled with nuts and honey syrup.', 1599.00, 'Dessert', 6); 


INSERT INTO order_items VALUES (1, 1, 1, 2); 
INSERT INTO order_items VALUES (2, 1, 3, 1); 
INSERT INTO order_items VALUES (3, 2, 2, 4); 
INSERT INTO order_items VALUES (4, 2, 5, 2); 
INSERT INTO order_items VALUES (5, 3, 4, 3); 
INSERT INTO order_items VALUES (6, 3, 6, 1); 
INSERT INTO order_items VALUES (7, 4, 1, 5); 
INSERT INTO order_items VALUES (8, 4, 7, 2); 
INSERT INTO order_items VALUES (9, 5, 8, 1); 
INSERT INTO order_items VALUES (10, 5, 2, 3); 
INSERT INTO order_items VALUES (11, 6, 3, 2); 
INSERT INTO order_items VALUES (12, 6, 4, 1); 
INSERT INTO order_items VALUES (13, 7, 5, 2); 
INSERT INTO order_items VALUES (14, 7, 6, 4); 
INSERT INTO order_items VALUES (15, 8, 8, 3); 
INSERT INTO order_items VALUES (16, 9, 9, 2); 
INSERT INTO order_items VALUES (17, 10, 10, 4); 
INSERT INTO order_items VALUES (18, 11, 11, 1); 
INSERT INTO order_items VALUES (19, 12, 12, 3); 
INSERT INTO order_items VALUES (20, 13, 13, 2); 



--********************************************************************************************* 

-- LAB 2 


declare 
	f_name varchar(50); 
	l_name varchar(50); 
begin 
	select first_name, last_name into f_name, l_name from users 
    where user_id = 1; 
	DBMS_OUTPUT.PUT_LINE('User: ' || f_name || ' ' || l_name);
end; 



declare 
	num_of_restaurants int; 
begin 
	select count(*) into num_of_restaurants from restaurants; 
	DBMS_OUTPUT.PUT_LINE('Total number of restaurants: ' || num_of_restaurants); 
end; 



--1 cursor with for loop 
DECLARE
    CURSOR restaurant_cursor IS
        SELECT name, rating FROM restaurants WHERE rating > 4.0;
BEGIN
    FOR r IN restaurant_cursor LOOP
        DBMS_OUTPUT.PUT_LINE('Restaurant: ' || r.name || ', Rating: ' || r.rating);
    END LOOP;
END; 


--2 cursor with traditional way of processing  
--%type присваивает переменной тот же тип данных, что и в базе данных 
DECLARE
    CURSOR user_cursor IS
        SELECT first_name, phone FROM users;

    f_name	users.first_name%TYPE;
    phone_num	users.phone%TYPE;

BEGIN
    OPEN user_cursor;

    LOOP
        FETCH user_cursor INTO f_name, phone_num;

        EXIT WHEN user_cursor%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE('User: ' || f_name || ', Phone: ' || phone_num);
    END LOOP;

    CLOSE user_cursor; 
END;


--3 тоже традиционный способ, но с добавлением новой записи в таблицу 
declare 
	cursor courier_cursor is 
		select first_name, last_name, phone, rating from couriers;  

    f_name	couriers.first_name%type;  
    l_name	couriers.last_name%type; 
    phone_num	couriers.phone%type; 
    c_rating	couriers.rating%type; 
begin 
	insert into couriers values (111, 'Test2', 'Courier2', '87016389379', 4.7);  
    DBMS_OUTPUT.PUT_LINE('Test2 Courier2 added'); 

	open courier_cursor; 
	loop
    	fetch courier_cursor into f_name, l_name, phone_num, c_rating;  
    	exit when courier_cursor%notfound; 
        DBMS_OUTPUT.PUT_LINE('Courier: ' || f_name || ' ' || l_name || ', Phone Number: ' || phone_num || ', Rating: ' || c_rating);
	end loop; 

	close courier_cursor; 
end; 


--4 с параметром (определить в каких ресторанах есть определенные блюда) 
declare 
	cursor menu_cursor(restaurant_id_cursor int) is 
		select menu_item_name, price, category from menu where restaurant_id = restaurant_id_cursor; 

	item_name	varchar(50); 
    item_price	decimal(10,2); 
    item_category	varchar(50); 
	restaurant_id_cursor	int := 4; 

begin 
	open menu_cursor(restaurant_id_cursor); 
	loop 
		fetch menu_cursor into item_name, item_price, item_category; 
		exit when menu_cursor%notfound; 
        DBMS_OUTPUT.PUT_LINE('Dish: ' || item_name || ' | Dish Price: ' || item_price || ' | Dish Category: ' || item_category); 
	end loop; 

	close menu_cursor; 
end; 


--5 record 
declare 
	type restaurant_address_record is record (
    street	varchar(50), 
    house varchar(20), 
	city 	varchar(50)  
);  

	restaurant_address restaurant_address_record; 

begin 
	restaurant_address.street := 'Test St.'; 
	restaurant_address.house := '87'; 
	restaurant_address.city := 'Almaty'; 

    DBMS_OUTPUT.PUT_LINE('Restaurant address: ' || restaurant_address.street || ' ' || restaurant_address.house || ', ' || restaurant_address.city);

end; 

--6 if statement 
declare 
    cursor addresses_cursor is 
        select street, house from addresses;  
    
    check_address_street VARCHAR(50); 
    check_address_house   VARCHAR(20); 

begin 
    open addresses_cursor;  

    loop 
        fetch addresses_cursor into check_address_street, check_address_house; 
        exit when addresses_cursor%NOTFOUND;  

        if (check_address_street = 'Kunaev St.' and check_address_house = '85') then
            DBMS_OUTPUT.PUT_LINE('This is the restaurant`s address'); 
        end if; 
    end loop;  

    close addresses_cursor;  
end;  


--7 с использованием case 
declare 
	o_status varchar(50); 
	o_id int := 11; 

begin 
	select order_status, order_id into o_status, o_id from orders where o_id = order_id;  

	case o_status 
		when 'pending' then 
            DBMS_OUTPUT.PUT_LINE('Order ' || o_id || ' is currently pending.'); 
		when 'completed' then 
            DBMS_OUTPUT.PUT_LINE('Order ' || o_id || ' has been completed.'); 
		when 'cancelled' then 
            DBMS_OUTPUT.PUT_LINE('Order ' || o_id || ' has been cancelled.'); 
	end case; 
end; 



--8 с использованием index by table 
declare
    type restaurants_table is table of varchar2(50) index by PLS_INTEGER;
    restaurants restaurants_table;
begin 
    restaurants(1) := 'Restaurant A';
    restaurants(2) := 'Restaurant B';
    restaurants(3) := 'Restaurant C';
end;



--********************************************************************************************* 

-- LAB 3 


declare 
    type restaurants_record is record (
    r_name varchar(50),  
    r_rating decimal(3, 2)
); 
    
	restaurant restaurants_record; 

begin 
	restaurant.r_name := 'Test Name'; 
	restaurant.r_rating := 5.0; 
    DBMS_OUTPUT.PUT_LINE('Restaurant ' || restaurant.r_name || ' has has rating ' || restaurant.r_rating); 
end; 




declare
    user_row users%ROWTYPE;
begin
    user_row.user_id := 52;
    user_row.first_name := 'Test';
    user_row.last_name := 'User';
end;


--creating INDEX BY table 
DECLARE
    TYPE restaurants_table IS TABLE OF VARCHAR2(50) INDEX BY PLS_INTEGER;
    restaurants restaurants_table;
BEGIN
    restaurants(1) := 'Restaurant A';
    restaurants(2) := 'Restaurant B';
    restaurants(3) := 'Restaurant C';
END; 



DECLARE
   counter NUMBER := 1;
BEGIN
   LOOP
      DBMS_OUTPUT.PUT_LINE(counter);
      counter := counter + 1;
      EXIT WHEN counter > 5;
   END LOOP;
END; 


DECLARE
   counter NUMBER := 1;
BEGIN
   WHILE counter <= 5 LOOP
      DBMS_OUTPUT.PUT_LINE(counter);
      counter := counter + 1;
   END LOOP;
END; 


BEGIN
   FOR i IN 1..5 LOOP
      DBMS_OUTPUT.PUT_LINE(i);
   END LOOP;
END;


DECLARE
   CURSOR emp_cursor IS SELECT first_name FROM employees;
BEGIN
   FOR emp IN emp_cursor LOOP
      DBMS_OUTPUT.PUT_LINE(emp.first_name);
   END LOOP;
END; 




DECLARE
   order_status VARCHAR2(20) := 'completed';
BEGIN
   CASE order_status
       WHEN 'pending' THEN DBMS_OUTPUT.PUT_LINE('Order is pending');
       WHEN 'completed' THEN DBMS_OUTPUT.PUT_LINE('Order is completed');
       ELSE DBMS_OUTPUT.PUT_LINE('Unknown status');
   END CASE;
END; 


DECLARE
   order_total NUMBER := 200;
BEGIN
   CASE 
       WHEN order_total > 500 THEN DBMS_OUTPUT.PUT_LINE('Large order');
       WHEN order_total > 100 THEN DBMS_OUTPUT.PUT_LINE('Medium order');
       ELSE DBMS_OUTPUT.PUT_LINE('Small order');
   END CASE;
END;



INSERT INTO users VALUES (107, 'Test', 'User7', 'test@example.com', '+79123456789');

IF SQL%ROWCOUNT > 0 THEN
  DBMS_OUTPUT.PUT_LINE('New user added');
ELSE
  DBMS_OUTPUT.PUT_LINE('Error');
END IF;



DECLARE
  CURSOR user_cursor IS
    SELECT user_id, first_name, last_name FROM users;
  user_record user_cursor%ROWTYPE;
BEGIN
  OPEN user_cursor;
  LOOP
    FETCH user_cursor INTO user_record;
    EXIT WHEN user_cursor%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(user_record.first_name || ' ' || user_record.last_name);
  END LOOP;
  CLOSE user_cursor;
END; 




Lab 3 
1 pre-defined 
begin
    insert into couriers (courier_id, first_name, last_name, phone, rating)
    values (21, 'New', 'Courier', '87773746117', 4.5);
exception
    when dup_val_on_index then
        dbms_output.put_line('Error: duplicate telephone number (pre-defined exception).');
    when others then
        dbms_output.put_line('Error: ' || SQLERRM);
end; 


--2 non-predefined 
declare
    updated_rest_id int := 9999; 
begin
    update restaurants
    set rating = 5.0
    where restaurant_id = updated_rest_id;

    if SQL%ROWCOUNT = 0 then
        dbms_output.put_line('Error: Restaurant with id ' || updated_rest_id || ' is not found.');
    else
        dbms_output.put_line('Rating updated.');
    end if;
exception
    when others then
        dbms_output.put_line('Error: ' || SQLERRM);
end;
 

--3 user-defined 
declare
    courier_not_found exception; 
    courier_id_exc int := 9999; 
    courier_count int;
begin
    select count(*) into courier_count from couriers
    where courier_id = courier_id_exc; 

    if courier_count = 0 then
        raise courier_not_found;
    else
        update orders
        set courier_id = courier_id_exc
        where order_id = 1;
        dbms_output.put_line('The courier is assigned to the order. ');
    end if;
    
exception
    when courier_not_found then
        dbms_output.put_line('Error: Courier with id ' || courier_id_exc || ' doesn`t exist');
end;


--4 внедрить эксепшн в какой-нибудь анонимный блок из 2й лабы 
declare 
	cursor menu_cursor(restaurant_id_cursor int) is 
		select menu_item_name, price, category from menu where restaurant_id = restaurant_id_cursor; 

	item_name	varchar(50); 
    item_price	decimal(10,2); 
    item_category	varchar(50); 
	restaurant_id_cursor	int := 4; 

begin 
	open menu_cursor(restaurant_id_cursor); 
	loop 
		fetch menu_cursor into item_name, item_price, item_category; 
		exit when menu_cursor%notfound; 
        DBMS_OUTPUT.PUT_LINE('Dish: ' || item_name || ' | Dish Price: ' || item_price || ' | Dish Category: ' || item_category); 
	end loop; 

	close menu_cursor; 

	exception
    when NO_DATA_FOUND then
        DBMS_OUTPUT.PUT_LINE('Error: no data found for such restaurant_id.');

    when others then
        DBMS_OUTPUT.PUT_LINE('Error: ' || sqlerrm);
end; 



--********************************************************************************************* 

-- LAB 4 

--1 
create or replace procedure update_courier_rating(updated_rating in number) is
    modified_rows number := 0;
    ud_exception exception; 
begin 
    -- чекнуть на эксепшн 
    if updated_rating <= 0 or updated_rating > 5 then
        raise ud_exception; 
    end if;

    for courier in (select courier_id from couriers where rating < updated_rating) loop
        update couriers
        set rating = updated_rating
        where courier_id = courier.courier_id;
       
        modified_rows := modified_rows + sql%rowcount;

        DBMS_OUTPUT.PUT_LINE('Courier ID: ' || courier.courier_id || 
                             '; New Rating: ' || updated_rating);
    end loop;

    DBMS_OUTPUT.PUT_LINE('Total rows updated: ' || modified_rows);
exception
    when ud_exception then
        DBMS_OUTPUT.PUT_LINE('Error: Rating must be between 0 and 5.');
    when others then
        DBMS_OUTPUT.PUT_LINE('Error: ' || sqlerrm);
end;

begin
    update_courier_rating(updated_rating => 4.2);
end; 

select * from couriers



--2 
create or replace procedure low_rating_restaurants(
    enter_rating in number,
    err_code out number,
    err_message out varchar2
) is 
    cursor restaurants_cursor(rc_rating number) is
        select restaurant_id, name, rating
        from restaurants
        where rating < rc_rating;

    rest_id restaurants.restaurant_id%type;
    rest_name restaurants.name%type;
    rest_rating restaurants.rating%type;

begin
    open restaurants_cursor(enter_rating);

    loop
        fetch restaurants_cursor into rest_id, rest_name, rest_rating;

        exit when restaurants_cursor%notfound;

        dbms_output.put_line('Restaurant ID: ' || rest_id || '; Name: ' || rest_name || '; Rating: ' || rest_rating);
    end loop;

    close restaurants_cursor;

    err_code := 0;
    err_message := 'No errors';
    dbms_output.put_line('Success');
exception
    when others then
        err_code := sqlcode;
        err_message := sqlerrm;
        dbms_output.put_line('Error: ' || sqlerrm);
end;

declare
    err_code number;          
    err_message varchar2(255); 
begin
    low_rating_restaurants(enter_rating => 3.0, err_code => err_code, err_message => err_message);

    dbms_output.put_line('Error code: ' || err_code);
    dbms_output.put_line('Error message: ' || err_message);

end;


--3 
create or replace procedure update_rating(
    rest_id in out number,
    new_rating in out number) is 
    
    current_rating number;
begin 
    -- селектнуть нынешний рейтинг 
    select rating into current_rating
    from restaurants
    where restaurant_id = rest_id;

    case
        when current_rating < new_rating then
            new_rating := new_rating;
        else
            new_rating := current_rating;
    end case;

    update restaurants
    set rating = new_rating
    where restaurant_id = rest_id;

    dbms_output.put_line('Restaurant ID: ' || rest_id || ', Updated Rating: ' || new_rating);
exception
    when no_data_found then
        dbms_output.put_line('Error: No restaurant found with ID ' || rest_id);
        new_rating := null;
    when too_many_rows then
        dbms_output.put_line('Error: Multiple restaurants found with ID ' || rest_id);
        new_rating := null;
    when others then
        dbms_output.put_line('Unexpected Error: ' || sqlerrm);
        new_rating := null;
end;

declare
    rest_id number := 2;
    new_rating number := 4.5;
begin
    update_rating(rest_id => rest_id, new_rating => new_rating); 

    dbms_output.put_line('Final Rating: ' || new_rating);
end; 


--4 
create or replace procedure show_max_rating_restaurants is
    max_rating constant number := 5.0; 

    cursor max_rating_cursor is
        select restaurant_id, name
        from restaurants
        where rating = max_rating;

    rest_id restaurants.restaurant_id%type;
    rest_name restaurants.name%type;
begin
    dbms_output.put_line('Restaurants with max rating (' || max_rating || '): ');

    open max_rating_cursor;
    loop
        fetch max_rating_cursor into rest_id, rest_name; 

        exit when max_rating_cursor%notfound;

        dbms_output.put_line('ID: ' || rest_id || ', Name: ' || rest_name);
    end loop; 

    close max_rating_cursor; 

exception
    when others then
        dbms_output.put_line('Error: ' || sqlerrm);
end; 

begin
    show_max_rating_restaurants;
end; 



--********************************************************************************************* 

-- LAB 5 

--1 
create or replace function get_order_count(rest_name varchar2) return number as 
    total_orders number; 
begin 
    select count(o.order_id) into total_orders from restaurants r
    join orders o on r.restaurant_id = o.restaurant_id
    where r.name = rest_name;

    return total_orders; 
end; 

select get_order_count('Del Papa') as order_count from dual; 


--2 
create or replace function get_last_order_date(rest_name varchar2) return date as
    last_order_date date;
begin
    select max(o.order_date) into last_order_date from orders o
    join restaurants r on o.restaurant_id = r.restaurant_id
    where r.name = rest_name;

    return last_order_date; 
end; 

select * from orders 
where order_date = get_last_order_date('Del Papa') 


--3 
create or replace function is_high_rating(rest_id number) return boolean as
    rest_rating number;
begin
    select rating into rest_rating from restaurants
    where restaurant_id = rest_id;

    if rest_rating >= 4.5 then
        return true; 
    else
        return false; 
    end if; 
end; 

declare
    rest_id number := 4;
    check_rating boolean;
begin
    check_rating := is_high_rating(rest_id);

    if check_rating then
        dbms_output.put_line('The restaurant "' || rest_id || '" has a high rating.');
    else
        dbms_output.put_line('The restaurant "' || rest_id || '" does not have a high rating.');
    end if;
end; 



--4 
create or replace function extract_part(rest_name varchar2) return varchar2 as
    part varchar2(100);
begin
    part := substr(rest_name, 1, 4); 
    return part;
end; 

create or replace function part_length(rest_name varchar2) return number as
    extracted_part varchar2(100);
begin
    extracted_part := extract_part(rest_name); 
    return length(extracted_part);
end; 

select is_part_short('Daredzhani') as part_length from dual;


--5 
create or replace function get_current_date return date as
begin
    return sysdate;  
end; 

create or replace procedure show_current_date is
    current_date date;
begin
    current_date := get_current_date;

    dbms_output.put_line('Current Date and Time: ' || to_char(current_date, 'YYYY-MM-DD HH24:MI:SS'));
end; 

begin
    show_current_date;
end; 


--6 
create or replace function text_to_upper(user_fname varchar2) return varchar2 
    upper_text varchar2; 
begin  
    select upper(user_fname) into upper_text from users 
    where first_name = user_fname; 
    return upper_text; 
end; 

declare 
    user_fname users.first_name%type;
    upper_text varchar2(100);
begin
    for user_rec in (select first_name from users) loop
        upper_text := text_to_upper(user_rec.first_name);

        dbms_output.put_line('Uppercase: ' || upper_text);
    end loop;
end;


--7 
create or replace function least_rating(courier_id1 number, courier_id2 number) return number is 
    rating1 number; 
    rating2 number; 
    least_courier_rating number; 
begin 
    select rating into rating1 from couriers 
    where courier_id = courier_id1;

    select rating into rating2 from couriers 
    where courier_id = courier_id2;

    least_courier_rating = least(rating1, rating2); 
    return least_courier_rating; 
end; 


declare 
    courier_id1 number := 5; 
    courier_id2 number := 11; 
    lowest_rating number; 
begin 
    lowest_rating := least_rating(courier_id1, courier_id2); 
    dbms_output.put_line('The lowest rating between courier ' || courier_id1 || ' and courier ' || courier_id2 || ' is ' || lowest_rating || '*'); 
end; 


--8 
create or replace function get_entrance_value(add_id number) return number is
    entrance_value number;
begin
    select nvl(entrance, 0) into entrance_value from addresses
    where address_id = add_id;

    return entrance_value; 
end; 

declare
    add_id number := 23; 
    entrance_value number;
begin
    entrance_value := get_entrance_value(add_id);

    dbms_output.put_line('Entrance value for address ID ' || add_id || ' is: ' || entrance_value);
end;



--9 
create or replace function count_completed_orders return number is
    completed_orders_count number;
begin
    select count(*) into completed_orders_count from orders
    where order_status = 'completed';

    return completed_orders_count; 
end; 

declare
    completed_orders number;
begin
    completed_orders := count_completed_orders;
    dbms_output.put_line('The number of completed orders is: ' || completed_orders);
end; 



--10 
create or replace package orders_pkg as
    order_count number := 0;

    function get_completed_orders_count return number;
    procedure new_order(ord_id in number, rest_id in number, ord_status in varchar2);

end orders_pkg; 

create or replace package body orders_pkg as
    function get_completed_orders_count return number is
        completed_orders_count number;
    begin
        select count(*) into completed_orders_count 
        from orders
        where order_status = 'completed'; 
        
        return completed_orders_count;
    end get_completed_orders_count;

    procedure new_order(ord_id in number, rest_id in number, ord_status in varchar2) is
    begin
        insert into orders (order_id, restaurant_id, order_status) 
        values (ord_id, rest_id, ord_status);
        
        order_count := order_count + 1; 
    end new_order;
end orders_pkg; 

declare
    completed_orders number;
begin
    completed_orders := orders_pkg.get_completed_orders_count;
    dbms_output.put_line('The number of completed orders is: ' || completed_orders);
end; 

declare
    ord_id number := 101;
    rest_id number := 2;
    ord_status varchar2(10) := 'completed';
begin
    orders_pkg.new_order(ord_id, rest_id, ord_status);
    dbms_output.put_line('New order added!');
end; 



--********************************************************************************************* 

-- LAB 6 

--1 
create table department_history (
    history_id number generated always as identity,
    user_name varchar2(50),
    modification_date date,
    action_type varchar2(10),
    action_time timestamp,
    department_id number,
    department_name varchar2(30),
    location_id number,
    manager_id number
);


create or replace trigger before_departments before insert or update or delete on departments for each row
begin
    if inserting then
        insert into department_history 
        (user_name, modification_date, action_type, action_time, department_id, department_name, location_id, manager_id)
        values (user, sysdate, 'INSERT', systimestamp, :new.department_id, :new.department_name, :new.location_id, :new.manager_id);
    elsif updating then
        insert into department_history 
        (user_name, modification_date, action_type, action_time, department_id, department_name, location_id, manager_id)
        values (user, sysdate, 'UPDATE', systimestamp, :new.department_id, :new.department_name, :new.location_id, :new.manager_id);
    elsif deleting then
        insert into department_history 
        (user_name, modification_date, action_type, action_time, department_id, department_name, location_id, manager_id)
        values (user, sysdate, 'DELETE', systimestamp, :old.department_id, :old.department_name, :old.location_id, :old.manager_id);
    end if;
end;



--2 
create table employee_log (
    log_id number generated always as identity,
    action_date date,
    old_employee_id number,
    old_last_name varchar2(25),
    old_salary number(8,2),
    new_employee_id number,
    new_last_name varchar2(25),
    new_salary number(8,2)
);


create or replace trigger log_employees_changes after update on employees
for each row
begin
    insert into employee_log (action_date, old_employee_id, old_last_name, old_salary, new_employee_id, new_last_name, new_salary)
    values (sysdate, :old.employee_id, :old.last_name, :old.salary, :new.employee_id, :new.last_name, :new.salary);
end; 


--3 
create or replace trigger check_salary_changes before update on employees
for each row
begin
    if :new.salary - :old.salary > 5000 or :new.salary - :old.salary < -3000 then
        raise_application_error(-20001, 'Salary change is not allowed: >5000 or <3000.');
    end if;
end;


--4 
create or replace procedure check_salary_range(job_id in varchar2, new_salary in number) is
    min_salary number;
    max_salary number;
begin
    select min_salary, max_salary into min_salary, max_salary from jobs 
    where job_id = job_id;
    
    if new_salary < min_salary or new_salary > max_salary then
        raise_application_error(-20002, 'Salary change is out of range.');
    end if;
end;

create or replace trigger salary_range_check
before update on employees
for each row
begin
    check_salary_range(:new.job_id, :new.salary);
end; 


--5 
create or replace trigger default_salary before insert on employees
for each row
declare
    min_salary number;
    max_salary number;
begin
    select min_salary, max_salary into min_salary, max_salary from jobs where job_id = :new.job_id;
    if :new.salary is null or :new.salary = 0 then
        :new.salary := min_salary;
    elsif :new.salary > 0 then
        :new.salary := max_salary;
    end if;
end; 


--6 
create table s_emp_log (
    log_id number generated always as identity,
    change_time timestamp,
    employee_id number,
    last_name varchar2(25),
    salary number(8,2)
);

create or replace trigger emp_log_changes after update on employees
for each row
begin
    insert into s_emp_log (change_time, employee_id, last_name, salary)
    values (systimestamp, :old.employee_id, :old.last_name, :old.salary);
end; 


--7 
create or replace trigger emp_log_deletions before delete on employees
for each row
begin
    insert into s_emp_log (change_time, employee_id, last_name, salary)
    values (systimestamp, :old.employee_id, :old.last_name, :old.salary);
end; 



