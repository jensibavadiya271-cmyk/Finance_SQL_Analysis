CREATE DATABASE finance_db;
USE finance_db;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    city VARCHAR(50)
);


CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO customers VALUES
(1,'Aarav','Surat',25),
(2,'Meera','Ahmedabad',30),
(3,'Dev','Mumbai',35),
(4,'Anaya','Surat',28),
(5,'Krish','Vadodara',40),
(6,'Siya','Mumbai',23);

INSERT INTO branches VALUES
(1,'Main Branch','Surat'),
(2,'City Branch','Ahmedabad'),
(3,'Central Branch','Mumbai'),
(4,'West Branch','Vadodara');

INSERT INTO accounts VALUES
(201,1,1,'Savings',50000),
(202,2,2,'Current',120000),
(203,3,3,'Savings',80000),
(204,4,1,'Savings',35000),
(205,5,4,'Current',200000),
(206,6,3,'Savings',65000);

INSERT INTO transactions VALUES
(1,201,'Deposit',10000,'2026-01-01','Success'),
(2,201,'Withdrawal',5000,'2026-01-02','Success'),
(3,202,'Deposit',25000,'2026-01-03','Success'),
(4,203,'Withdrawal',12000,'2026-01-04','Success'),
(5,204,'Deposit',8000,'2026-01-05','Failed'),
(6,205,'Deposit',50000,'2026-01-06','Success'),
(7,206,'Withdrawal',7000,'2026-01-07','Success'),
(8,202,'Withdrawal',15000,'2026-01-08','Success'),
(9,203,'Deposit',20000,'2026-01-09','Success'),
(10,205,'Withdrawal',30000,'2026-01-10','Success'),
(11,201,'Deposit',15000,'2026-01-11','Success'),
(12,206,'Deposit',10000,'2026-01-12','Failed');

-- 1. Find customers whose age is greater than 30.
select * from customers where age > 30;

-- 2. Find all successful transactions.
select * from transactions where status = "success";

-- 3. Calculate the total amount of deposits and withdrawals separately.
select sum(case 
       when transaction_type = "Deposit" and status="success" then amount
       else 0 
       end )as total_deposit,
       sum(case
       when transaction_type = "withdrawal" and status = "success" then amount
       else 0
       end) as total_withdrawal
from transactions;

-- 4. Display customer names with their account types and account balances.
select c.customer_name,a.account_type,sum(a.balance) as total_balance from customers c inner join accounts a on c.customer_id = a.customer_id 
group by c.customer_name,a.account_type;

-- 5. Find the total successful transaction amount for each customer.
select c.customer_name,sum(t.amount) as total_transaction from customers c inner join accounts a  on c.customer_id = a.customer_id inner join
transactions t on a.account_id = t.account_id where t.status = "success" group by c.customer_name;

-- 6. Find the city having the highest total account balance.
select c.city,sum(a.balance) as total_balance from customers c inner join accounts a on c.customer_id = a.customer_id group by c.city
order by total_balance desc limit 1; 

-- 7. Find customers who have made more than 2 successful transactions.
select c.customer_name,count(t.status) as total_transaction from customers c inner join accounts a  on c.customer_id = a.customer_id inner join
transactions t on a.account_id = t.account_id group by c.customer_name where t.status = "success"  having total_transaction > 2;

-- 8. Find customers whose account balance is greater than the average account balance.
with total_balance as (select c.customer_id,c.customer_name,sum(a.balance) as total_balance from customers c inner join accounts a on c.customer_id = a.customer_id
group by c.customer_id,c.customer_name order by total_balance desc) 
select * from total_balance where total_balance > (select avg(total_balance) from total_balance);

-- 9. Rank customers based on their account balance using DENSE_RANK().
select c.customer_id,c.customer_name,sum(a.balance),dense_rank() over(order by sum(a.balance) desc) as total_balance from customers c 
inner join accounts a on c.customer_id = a.customer_id group by c.customer_id,c.customer_name;

-- 10. Find each customer's latest successful transaction using a Window Function.
WITH latest_transaction AS (
    select
        c.customer_id,
        c.customer_name,
        t.transaction_id,
        t.transaction_type,
        t.amount,
        t.transaction_date,

        ROW_NUMBER() OVER(
            PARTITION BY c.customer_id
            ORDER BY t.transaction_date DESC
        ) AS rn

    from customers c
    inner join accounts a
        on c.customer_id = a.customer_id
    inner join transactions t
        on a.account_id = t.account_id

    where t.status = 'Success'
)

select
    customer_name,
    transaction_id,
    transaction_type,
    amount,
    transaction_date
from latest_transaction
where rn = 1;