use day8training;
CREATE TABLE Customers (
    ID INT PRIMARY KEY,
    Name VARCHAR(30),
    City VARCHAR(30),
    Age INT
);
INSERT INTO Customers VALUES
(1, 'Rahul', 'Chennai', 22),
(2, 'Anita', 'Mumbai', 25),
(3, 'Kiran', 'Delhi', 21),
(4, 'Priya', 'Bangalore', 24);

select * from customers;
alter table customers drop primary key;
alter table customers modify id int auto_increment primary key;

-- Question 1: Create a stored procedure to add a new customer.

delimiter $$ 
create procedure addCustomers(_name varchar(30),_city varchar(30),_age int)
begin 
insert into customers(name,city,age)values(_name,_city,_age);
end$$
delimiter ;

call addCustomers("Mythria","Chennai",20);

select * from customers;

-- Question 2: Create a stored procedure to retrieve customer details by CustomerID.

delimiter $$ 
create procedure showCustomers(in _id int)
begin
select name,city,age from customers where id=_id;
end$$
delimiter ;
drop procedure showCustomers;

call showCustomers(2);

-- Question 3: Create a stored procedure to update a customer's email and phone number.

alter table customers add email varchar(50);
alter table customers add phone int;
update customers set email='mv1@gmail.com',phone = 936 where id=1;
update customers set email='sjd@gmail.com',phone = 643 where id=2;
update customers set email='zds@gmail.com',phone = 987 where id=3;
update customers set email='mhi2@gmail.com',phone = 989 where id=4;
select * from customers;
update customers set email='mv17@gmail.com',phone = 672 where id=5;
select * from customers;


delimiter $$
create procedure UpdateEmailandPhone(_id int,_email varchar(50),_phone int)
begin
update customers set email=_email,phone=_phone where id=_id;

end$$
delimiter ;
drop procedure UpdateEmailandPhone;

call UpdateEmailandPhone(5,'mythriavishal1@gmail.com',936);
select * from customers;

-- Question 4: Create a stored procedure to get all customers from a specific city.

delimiter $$ 
create procedure SelectFromCity(_city varchar(30))
begin
select * from customers where city=_city;

end$$ 
delimiter ;

drop procedure SelectFromCity;

call SelectFromCity("Chennai");

-- Question 5: Create a stored procedure to delete a customer by CustomerID.

delimiter $$
create procedure DeleteCustomer(_id int)
begin 
delete from customers where id=_id;
end$$
delimiter ;

call DeleteCustomer(1);
select * from customers;

-- Question 6: Create a stored procedure to list customers registered within a given date range.

alter table customers add RegistrationDate Date;
update customers set RegistrationDate='2022-01-02' where id=2;
update customers set RegistrationDate='2022-03-22' where id=3;
update customers set RegistrationDate='2022-05-07' where id=4;
update customers set RegistrationDate='2022-12-24' where id=5;
select * from customers;


delimiter $$ 
create procedure FilterDates(_start date,_end date)
begin
select * from customers where RegistrationDate between _start and _end;
end$$
delimiter ;

call FilterDates('2022-01-02','2022-05-08');

-- Question 7: Create a stored procedure to search for customers by partial FirstName or LastName.

delimiter $$
create procedure SearchByName(in _text varchar(30))
begin
select *  from customers where name like concat('%',_text,'%');
end$$
delimiter ;

call SearchByName('th');
call SearchByName('my');
call SearchByName('ani');

-- Question 8: Create a stored procedure to update a customer's entire address.

alter table customers add Address varchar (30);
desc customers;
select * from customers;
update customers set address = 'MGR NAGAR ' where id = 2;
update customers set address = 'BOAT HOUSE ' where id = 3;
update customers set address = 'POES GARDEN' where id = 4;
update customers set address = 'SECRETRIATE COLONY ' where id = 5;
select * from customers;


delimiter $$
create procedure UpdateAddress(_id int,_address varchar(30))
begin
update customers set address=_address where id=_id;
end$$
delimiter ;

call UpdateAddress(5,'AMBATTUR');
select * from customers;

-- Question 9: Create a stored procedure that returns the total number of customers.

delimiter $$
create procedure TotalCount()
begin
select count(id) from customers;
end$$
delimiter ;

call TotalCount();

-- Question 10: Create a stored procedure to retrieve customers who have not provided an email address.

select * from customers;

update customers set email=null where id=4;
select * from customers;

delimiter $$
create procedure FindNullEmail()
begin 
select * from customers where email is null;
end$$
delimiter ;



call FindNullEmail();


















 






