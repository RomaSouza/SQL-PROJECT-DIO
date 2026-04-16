-- CRIAR BANCO DE DADOS DIO - PROJETO 1

CREATE database ecommerce_refined; 
use ecommerce_refined;

-- CRIAR TABELA DE CLIENTES PF e PJ

create table clients(
	idClient int auto_increment primary key,
    Company enum ('Sim', 'Não') default 'Não',
    CompanyName varchar (120),
    FName varchar (30),
    MName char (3),
    LName varchar (15),
	CPF char (11),
    CNPJ char (15),
	Birth_Date date,
    ClientAddress varchar (255) not null,
    CONSTRAINT unique_cpf_client unique (CPF),
    CONSTRAINT unique_cnpj_client unique (CNPJ),
    CONSTRAINT clienttype check(
		(Company ='Sim' and 
        CPF is null and
        Fname is null and
        Mname is null and
        Lname is null and
        Birth_Date is null and
        CNPJ is not null and
        CompanyName is not null)
        or
        (Company = 'Não' and
        CNPJ is null and
        CompanyName is null and
        CPF is not null and
        Fname is not null and
        Mname is not null and
        Lname is not null and
		Birth_Date is not null)
        )
);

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
modify Category enum('clothing','electronics','toys','furniture'),
modify size varchar (15);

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

create table payment_form(
	idPaymentForm int auto_increment primary key,
    PaymentName varchar (20)
);
-- -------------------------------------------
Insert into payment_form (PaymentName) 
values 
	('pix'),
	('cartao'),
	('boleto'),
	('crediario'),
	('criptomoeda');
-- -------------------------------------------
create table payment(
	idclient int,
    idPayment int auto_increment primary key,
    limitavailable float,
    CONSTRAINT fk_payment_clients foreign key (idclient) references clients(idClient)
);

create table payment_method (
    idPayment INT,
    idPaymentForm INT,
    PRIMARY KEY (idPayment, idPaymentForm),
    FOREIGN KEY (idPayment) REFERENCES payment(idPayment),
    FOREIGN KEY (idPaymentForm) REFERENCES payment_form(idPaymentForm)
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

create table shipping(
idShipment int auto_increment primary key,
idOrder int,
ShipStatus enum('em preparacao', 'a caminho', 'entregue', 'suspensa'),
TrackingCode varchar (50),
CONSTRAINT fk_order_shipment foreign key (idOrder) references orders(idOrder)

);