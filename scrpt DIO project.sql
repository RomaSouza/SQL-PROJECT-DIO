-- CRIAR BANCO DE DADOS DIO - PROJETO 1

CREATE database ecommerce; 
use ecommerce;

-- CRIAR TABELA DE CLIENTES

create table clients(
	idClient int auto_increment primary key,
    First_Name varchar (30),
    Middle_Name char (3),
    Last_Name varchar (15),
	CPF char (11) not null,
    CONSTRAINT unique_cpf_client unique (CPF),
    Birth_Date date not null
);
Alter Table clients
Add column CPF char (11) not null;
Alter Table clients
add column Birth_Date date not null;


-- CRIAR TABELA DE PRODUTOS

create table products(
	idProduct int auto_increment primary key,
    Prima_Name varchar (30),
    classification_kids bool default 0,
	Category enum('clothing','eletronics','toys'),
	Review float default 0,
    size varchar(10)
);
alter table products
modify Category enum('clothing','eletronics','toys','furniture');
-- CRIAR TABELA DE PEDIDOS

create table orders(
	idOrder int auto_increment primary key,
	idOrd_Client int,
	OrdStatus enum('Em processamento','Cancelado', 'Efetivado') default 'Em processamento' not null,
	OrdDescription varchar (255) not null,
	Cliente_idCliente  int,
	FreightValue float default 0,
	idpayment bool default false,
	constraint fk_orders_client foreign key (idOrd_Client) references clients (idClient)
);

-- CRIAR TABELA DE PAGAMENTOS

create table payment(
	idclient int,
    idPayment int,
    typePayment enum('Boleto','Cartão','Dois Cartões'),
    limitavailable float,
    primary key (idClient, idPayment)
);

-- CRIAR TABELA DE ESTOQUE

	create table ProductStorage(
		IdProdStorage int auto_increment primary key,
        StorageLocation varchar (255) not null,
        Quantity int default 0
    );
    
-- CRIAR TABELA DE FORNECEDOR

create table Supplier(
	IdSupplier int auto_increment primary key,
    SocialName varchar (255) not null,
    CNPJ char (15) not null,
    Contact char (11) not null,
    constraint unique_supplier unique (CNPJ)
);

-- CRIAR TABELA DE VENDEDOR	

create table Seller(
	IdSeller int auto_increment primary key,
    SocialName varchar (255) not null,
    AbstrName varchar (255),
    CNPJ char (15),
    CPF char (11),
    Contact char (11) not null,
    Location varchar (255),
    constraint unique_seller_cnpj unique (CNPJ),
    constraint unique_seller_cpf unique (CPF)
);

create table ProductSeller(
	IdPSeller int,
    IdPProduct int,
    ProdQuantity int default 1,
    primary key (IdPSeller, idPProduct),
    constraint fk_product_seller foreign key (IdPSeller) references Seller(idSeller),
    constraint fk_product_product foreign key (idPProduct) references products(idProduct)
);

create table ProductOrder(
	IdPOproduct int,
    IdPOorder int,
    PoQuantity int default 1,
    poStatus enum('Disponível','Sem Estoque') Default 'Disponível',
    primary key (IdPOproduct, IdPOorder),
    constraint fk_product_order_seller foreign key (IdPOproduct) references products(idProduct),
	constraint fk_product_order_product foreign key (IdPOorder) references orders(idOrder)
);

create table StorageLocation(
	 IdLproduct int,
     IdLstorage int,
     location varchar (255) not null,
     primary key (IdLproduct, IdLstorage),
     constraint fk_product_Location_seller foreign key (IdLproduct) references products(idProduct),
	 constraint fk_product_Location_product foreign key (IdLstorage) references ProductStorage(idProdStorage)
);

create table productSupplier(
	idPsupplier int,
    idPsProduct int,
    quantity int not null,
    primary key (idPsupplier, idPsProduct),
    constraint fk_product_supplier_supplier foreign key (idPsupplier) references supplier(idSupplier),
	constraint fk_product_supplier_product foreign key (idPsProduct) references products(idProduct)

);

show tables


