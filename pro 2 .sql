CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES 
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES 
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10, 2)
);


INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES 
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

=>select o.*,c.* from orders o join customers c on c.CustomerID=o.CustomerID 
=>select c.*,o.* from customers c left join orders o on c.CustomerId=o.CustomerId;
=>select o.*,c.* from orders o right join customers c on o.CustomerId=c.CustomerId;
=>select c.*,o.* from customers c left join orders o on c.CustomerId=o.CustomerId
UNION
select c.*,o.* from customers c right join orders o on o.CustomerId=c.CustomerId;	
=>select c.FirstName from customers c join orders o on c.CustomerID=o.CustomerID where o.TotalAmount>(select avg(TotalAmount) from orders);
=>select FirstName,salary from Employees where salary>(select avg(Salary) from Employees);
=>select OrderID,YEAR(OrderDate),MONTH(OrderDate) from orders;
=>select OrderID,OrderDate,Datediff(curdate(),OrderDate) from orders;
=>select OrderID,OrderDate,Date_format(OrderDate,'%d-%b-%Y') from orders;
=>select CustomerID,concat(FirstName, ' ', LastName) as fullname from Customers;
=>select CustomerID,replace(FirstName, 'John', 'Jonathan') as UpdatedFirstName from Customers;
=>select CustomerID,upper(FirstName) as UpperFirstName,lower(LastName) as LowerLastName from Customers;
=>select CustomerID,trim(Email) as CleanEmail from Customers;
=>select OrderID,CustomerID,OrderDate,TotalAmount,sum(TotalAmount) over (order by OrderID) as RunningTotal from Orders;
=>select OrderID,CustomerID,TotalAmount,rank() over (order by TotalAmount desc) as AmountRank from Orders;
=>select 
    OrderID,
    CustomerID,
    TotalAmount,
    case 
        when TotalAmount > 1000 THEN '10% off'
        when TotalAmount > 500 THEN '5% off'
        else '0% off'
    end as Discount
from Orders;
=>select 
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    case 
        when Salary >= 55000 then 'High'
        when Salary >= 50000 then 'Medium'
        else 'Low'
    end as SalaryCategory
from Employees;