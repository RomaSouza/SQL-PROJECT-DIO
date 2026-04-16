-- ================= CLIENTES =================
INSERT INTO clients (Fname, Mname, Lname, CPF, Birth_Date) VALUES
('João','A','Silva','10000000001','1990-01-10'),
('Maria','B','Souza','10000000002','1985-02-15'),
('Carlos','C','Oliveira','10000000003','1992-03-20'),
('Ana','D','Santos','10000000004','1998-04-25'),
('Pedro','E','Lima','10000000005','1980-05-30'),
('Lucas','F','Costa','10000000006','1995-06-12'),
('Juliana','G','Pereira','10000000007','1987-07-18'),
('Rafael','H','Almeida','10000000008','1993-08-22'),
('Fernanda','I','Gomes','10000000009','1999-09-05'),
('Bruno','J','Ribeiro','10000000010','1982-10-10'),
('Patricia','K','Martins','10000000011','1991-11-11'),
('Ricardo','L','Rocha','10000000012','1988-12-12'),
('Camila','M','Barbosa','10000000013','1996-01-01'),
('Diego','N','Teixeira','10000000014','1994-02-02'),
('Larissa','O','Fernandes','10000000015','2000-03-03');

-- ================= PRODUTOS =================
INSERT INTO products (Prima_Name, classification_kids, Category, Review, size) VALUES
('Camiseta',0,'clothing',4.5,NULL),
('Calça Jeans',0,'clothing',4.6,NULL),
('Vestido',0,'clothing',4.7,NULL),
('Notebook',0,'eletronics',4.8,NULL),
('Smartphone',0,'eletronics',4.9,NULL),
('Tablet',0,'eletronics',4.4,NULL),
('Carrinho',1,'toys',4.8,NULL),
('Boneca',1,'toys',4.7,NULL),
('Quebra-Cabeça',1,'toys',4.5,NULL),
('Sofá 3 Lugares',0,'furniture',4.6,'200x90x85'),
('Mesa de Jantar',0,'furniture',4.5,'160x90x75'),
('Cadeira',0,'furniture',4.3,'45x45x90'),
('Guarda-Roupa',0,'furniture',4.4,'180x60x220'),
('Estante',0,'furniture',4.2,'80x30x180'),
('Cama Casal',0,'furniture',4.7,'190x140x50');

-- ================= PEDIDOS =================
INSERT INTO orders (idOrd_Client, OrdStatus, OrdDescription, Cliente_idCliente, FreightValue, idpayment) VALUES
(1,'Em processamento','Compra roupa',1,10,1),
(2,'Efetivado','Compra celular',2,15,1),
(3,'Cancelado','Compra brinquedo',3,5,0),
(4,'Efetivado','Compra notebook',4,20,1),
(5,'Em processamento','Compra sofá',5,50,1),
(6,'Efetivado','Compra mesa',6,40,1),
(7,'Cancelado','Compra cadeira',7,30,0),
(8,'Efetivado','Compra cama',8,60,1),
(9,'Em processamento','Compra estante',9,25,1),
(10,'Efetivado','Compra tablet',10,15,1),
(11,'Em processamento','Compra jeans',11,10,1),
(12,'Efetivado','Compra vestido',12,12,1),
(13,'Cancelado','Compra boneca',13,8,0),
(14,'Efetivado','Compra puzzle',14,6,1),
(15,'Em processamento','Compra guarda-roupa',15,55,1);

-- ================= PAGAMENTOS =================
INSERT INTO payment (idclient, idPayment, typePayment, limitavailable) VALUES
(1,1,'Cartão',1000),
(2,1,'Boleto',500),
(3,1,'Dois Cartões',1500),
(4,1,'Cartão',2000),
(5,1,'Cartão',1200),
(6,1,'Boleto',800),
(7,1,'Cartão',900),
(8,1,'Dois Cartões',3000),
(9,1,'Cartão',1100),
(10,1,'Boleto',700),
(11,1,'Cartão',950),
(12,1,'Cartão',1300),
(13,1,'Boleto',600),
(14,1,'Cartão',1400),
(15,1,'Dois Cartões',2500);

-- ================= ESTOQUE =================
INSERT INTO ProductStorage (StorageLocation, Quantity) VALUES
('A1',100),('A2',80),('A3',60),('A4',40),('A5',20),
('B1',200),('B2',180),('B3',160),('B4',140),('B5',120),
('C1',300),('C2',280),('C3',260),('C4',240),('C5',220);

-- ================= FORNECEDORES =================
INSERT INTO Supplier (SocialName, CNPJ, Contact) VALUES
('Fornecedor 1','20000000000001','71900000001'),
('Fornecedor 2','20000000000002','71900000002'),
('Fornecedor 3','20000000000003','71900000003'),
('Fornecedor 4','20000000000004','71900000004'),
('Fornecedor 5','20000000000005','71900000005'),
('Fornecedor 6','20000000000006','71900000006'),
('Fornecedor 7','20000000000007','71900000007'),
('Fornecedor 8','20000000000008','71900000008'),
('Fornecedor 9','20000000000009','71900000009'),
('Fornecedor 10','20000000000010','71900000010'),
('Fornecedor 11','20000000000011','71900000011'),
('Fornecedor 12','20000000000012','71900000012'),
('Fornecedor 13','20000000000013','71900000013'),
('Fornecedor 14','20000000000014','71900000014'),
('Fornecedor 15','20000000000015','71900000015');

-- ================= VENDEDORES =================
INSERT INTO Seller (SocialName, AbstrName, CNPJ, CPF, Contact, Location) VALUES
('Vendedor 1','Loja1','30000000000001',NULL,'71910000001','Salvador'),
('Vendedor 2','Loja2',NULL,'30000000001','71910000002','Camaçari'),
('Vendedor 3','Loja3','30000000000003',NULL,'71910000003','Feira'),
('Vendedor 4','Loja4',NULL,'30000000002','71910000004','Lauro'),
('Vendedor 5','Loja5','30000000000005',NULL,'71910000005','Salvador'),
('Vendedor 6','Loja6',NULL,'30000000003','71910000006','Camaçari'),
('Vendedor 7','Loja7','30000000000007',NULL,'71910000007','Feira'),
('Vendedor 8','Loja8',NULL,'30000000004','71910000008','Lauro'),
('Vendedor 9','Loja9','30000000000009',NULL,'71910000009','Salvador'),
('Vendedor 10','Loja10',NULL,'30000000005','71910000010','Camaçari'),
('Vendedor 11','Loja11','30000000000011',NULL,'71910000011','Feira'),
('Vendedor 12','Loja12',NULL,'30000000006','71910000012','Lauro'),
('Vendedor 13','Loja13','30000000000013',NULL,'71910000013','Salvador'),
('Vendedor 14','Loja14',NULL,'30000000007','71910000014','Camaçari'),
('Vendedor 15','Loja15','30000000000015',NULL,'71910000015','Feira');

-- ================= PRODUCT SELLER =================
INSERT INTO ProductSeller VALUES
(1,1,10),(2,2,5),(3,3,8),(4,4,6),(5,5,7),
(6,6,9),(7,7,4),(8,8,3),(9,9,2),(10,10,5),
(11,11,6),(12,12,7),(13,13,8),(14,14,9),(15,15,10);

-- ================= PRODUCT ORDER =================
INSERT INTO ProductOrder VALUES
(1,1,2,'Disponível'),
(2,2,1,'Disponível'),
(3,3,1,'Sem Estoque'),
(4,4,1,'Disponível'),
(5,5,2,'Disponível'),
(6,6,1,'Disponível'),
(7,7,1,'Sem Estoque'),
(8,8,1,'Disponível'),
(9,9,1,'Disponível'),
(10,10,1,'Disponível'),
(11,11,2,'Disponível'),
(12,12,1,'Disponível'),
(13,13,1,'Sem Estoque'),
(14,14,1,'Disponível'),
(15,15,1,'Disponível');

-- ================= STORAGE LOCATION =================
INSERT INTO StorageLocation VALUES
(1,1,'A1'),(2,2,'A2'),(3,3,'A3'),(4,4,'A4'),(5,5,'A5'),
(6,6,'B1'),(7,7,'B2'),(8,8,'B3'),(9,9,'B4'),(10,10,'B5'),
(11,11,'C1'),(12,12,'C2'),(13,13,'C3'),(14,14,'C4'),(15,15,'C5');

-- ================= PRODUCT SUPPLIER =================
INSERT INTO productSupplier VALUES
(1,1,50),(2,2,40),(3,3,30),(4,4,20),(5,5,10),
(6,6,60),(7,7,70),(8,8,80),(9,9,90),(10,10,100),
(11,11,110),(12,12,120),(13,13,130),(14,14,140),(15,15,150);

-- ============================= Queries =======================

select * from orders where OrdStatus = 'Efetivado';

select * from seller where Location = 'salvador';
    
select * from clients order by Birth_Date;
	
select sum(limitavailable) as totalLimit
from payment;
    
select count(idClient) as totalClients
from clients;

 select floor(
	 (select sum(limitavailable) from payment) / (select count(idClient) from clients) 
    ) as AverageLimit;
    
