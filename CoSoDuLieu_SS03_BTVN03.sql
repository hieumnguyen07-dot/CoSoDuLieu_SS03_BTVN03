create database customerManager;
use customerManager;

create table CUSTOMERS (
    CustomerID int auto_increment primary key,
    FullName varchar(100),
    Email varchar(100),
    City varchar(50),
    LastPurchaseDate date, 
    Status varchar(20),    
    Gender varchar(10),
    DateOfBirth date,
    Points int,
    Address varchar(255)
);

insert into CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
values
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),  
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),  
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); 

select Fullname, Email from CUSTOMERS
where Email is not null and LastPurchaseDate <= '2025-10-01' and City = 'Hà Nội' and Status = 'Active';