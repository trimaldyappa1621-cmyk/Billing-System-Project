CREATE DATABASE billingsystem;
USE billingsystem;

create table customers(
CustomerID INT primary key auto_increment,
Name VARCHAR(100),
Email VARCHAR(100),
phone VARCHAR(15),
createdAT timestamp default current_timestamp
);

create table Invoices (
 InvoiceID INT primary key auto_increment,
 CustomerID INT,
 Amount decimal(10,2),
 status VARCHAR(20) default 'pending',
 CreatedAT timestamp default CURRENT_TIMESTAMP,
 foreign key (CustomerID) references customers(CustomerID)
);

create table Payments (
PaymentID INT primary key auto_increment,
InvoiceID INT,
Amountpaid VARCHAR(50),
foreign key(InvoiceID) references Invoices(InvoiceID)
);

INSERT INTO customers (CustomerID, name, Email, phone)
values
(521, 'trimal', 'trimaldyappa@gmail.com', 8530987529),
(235, 'Aditya', 'adityajagtap@gmail.com', 9586203214),
(505, 'Dia', 'diabhatacharya@gmail.com', 86648587962);

INSERT INTO Invoices (InvoiceID, CustomerID, Amount, status)
values
(2116, 521, 55000, 'pending'),
(2305, 235, 22000, 'paid'),
(2203, 505, 65000, 'pending');

INSERT INTO payments (PaymentID, InvoiceID, Amountpaid)
values
(1621, 2116, 30000),
(5023, 2305, 22000),
(3022, 2203, 30000);

DELIMITER //
	Create procedure generateInvoice(
    IN cust_id INT,
    IN Invoice_amount decimal(10,2)
    )
begin
	Insert into Invoices(CustomerID, amount)
    values (cust_id, invoice_amount);
END //

DELIMITER //

CREATE TRIGGER AfterPaymentInsert
AFTER INSERT ON Payments
FOR EACH ROW
BEGIN
    DECLARE total_paid DECIMAL(10,2);

    SELECT SUM(AmountPaid)
    INTO total_paid
    FROM Payments
    WHERE InvoiceID = NEW.InvoiceID;

    IF total_paid >= (SELECT Amount FROM Invoices WHERE InvoiceID = NEW.InvoiceID) THEN
        UPDATE Invoices
        SET Status = 'Paid'
        WHERE InvoiceID = NEW.InvoiceID;
    ELSE
        UPDATE Invoices
        SET Status = 'Partial'
        WHERE InvoiceID = NEW.InvoiceID;
    END IF;
END //

DELIMITER ;

create Index idx_customer ON invoices (CustomerID);
create Index idx_invoice ON payments(InvoiceID);

select InvoiceID, Amount, status from Invoices;

SELECT c.Name, i.InvoiceID, i.Amount, i.Status
FROM Customers c
JOIN Invoices i ON c.CustomerID = i.CustomerID;

Select * 
FROM Invoices 
where status = 'Pending'

Explain select * 
FROM Invoices 
where customerID = 1;

SET profiling = 1;

SELECT * FROM Invoices WHERE CustomerID = 1;

SHOW PROFILES;