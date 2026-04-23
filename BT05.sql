create database ShopeePay_DB;

use ShopeePay_DB;

create table Customers (
	customer_id int primary key,
    customer_name varchar(100)
);

create table Wallets (
	wallet_id int primary key,
    customer_id int not null,
    balance decimal(18, 2) not null check(balance >= 0) default 0,
    foreign key (customer_id) references Customers(customer_id)
);

create table paid_histories (
	paid_id int primary key not null,
    wallet_id int not null,
	type_of_paid varchar(20) not null check (type_of_paid In ('DEPOSIT','WITHDRAW','PAYMENT')),
    amount_paid decimal(18, 2) not null check (amount_paid > 0),
    paid_time timestamp not null default current_timestamp,
    paid_status varchar(50) not null check (paid_status In ('PENDING','SUCCESS','FAILED')),
    foreign key (wallet_id) references Wallets(wallet_id)
);