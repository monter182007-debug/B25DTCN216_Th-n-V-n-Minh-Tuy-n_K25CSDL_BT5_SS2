-- Cac rui ro co the xay ra
-- Rui ro 1 : Nguoi dung co the mo 2-3 vi de huong uu dai(uniquess)
-- Rui ro 2: So du am (check)   
-- Rui ro 3 : giao dich vo danh (not null/ foreign key ) : 1 giao dich tao ra ko bt thuoc vi nao

-- KHoi tao database 
create database wallet_management;
use wallet_management;

-- Tao bang(quan li vi)
create table wallets(
-- Khoa chinh duy nhat 
	walletId int primary key,
    
-- Buoc phai biet vi cua khanh hang nao va 1 khach hang 1 vi
	customerId int not null unique,
    
-- So du ko duoc am
	balance decimal(15,2) not null default 0 check(balance >=0)
);
 
 -- Tao bang (quan li lich su giao dich)
 create table transactions(
	transactionId int primary key, --  Ma giao dich duy nhat
    walletId int not null, -- foreign key khoa ngoai
    foreign key (walletId) references wallets(walletId),
	
    transactionType varchar(20) not null,-- Loai giao dich ko de trong
    amount decimal(15,2) not null check(amount>0),-- So tien giao dich >0
    
    transactionDate datetime default current_timestamp,-- Neu ko dien tu dong lay ngay thang hien tai
    stautus varchar(20) not null
 );
 select * from wallets;
 select *from transactions;