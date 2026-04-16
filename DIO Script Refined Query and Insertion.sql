use ecommerce_refined;

-- =============================================================
--  E-COMMERCE — INSERÇÃO DE DADOS DE EXEMPLO
--  Todos os dados estão em português brasileiro
-- =============================================================


-- -------------------------------------------------------------
--  CLIENTES — Pessoas Físicas
-- -------------------------------------------------------------
INSERT INTO clients (Company, FName, MName, LName, CPF, Birth_Date, ClientAddress) VALUES
  ('Não', 'Carlos',   'A.',  'Mendes',   '10020030040', '1990-04-15', 'Rua das Flores, nº 12, Bairro Pituba, Salvador BA'),
  ('Não', 'Fernanda', 'B.',  'Oliveira', '20030040050', '1985-09-22', 'Av. Atlântica, nº 300, Bairro Ondina, Salvador BA'),
  ('Não', 'Ricardo',  'C.',  'Souza',    '30040050060', '1998-01-08', 'Rua XV de Novembro, nº 88, Bairro Centro, Camaçari BA'),
  ('Não', 'Juliana',  'D.',  'Lima',     '40050060070', '2000-11-30', 'Rua Senador Teotônio Vilela, nº 45, Bairro Boa Viagem, Recife PE'),
  ('Não', 'Marcos',   'E.',  'Ferreira', '50060070080', '1978-06-17', 'Av. Paulista, nº 1500, Bairro Bela Vista, São Paulo SP'),
  ('Não', 'Aline',    'F.',  'Barbosa',  '60070080090', '1995-03-25', 'Rua das Acácias, nº 7, Bairro Jardim América, Goiânia GO'),
  ('Não', 'Thiago',   'G.',  'Ramos',    '70080090100', '1988-12-01', 'Rua Padre Anchieta, nº 22, Bairro São Brás, Belém PA');

-- -------------------------------------------------------------
--  CLIENTES — Pessoas Jurídicas
-- -------------------------------------------------------------
INSERT INTO clients (Company, CompanyName, CNPJ, ClientAddress) VALUES
  ('Sim', 'Tech Distribuidora LTDA',     '123456789000100', 'Av. Industrial, nº 500, Bairro Polo Industrial, Manaus AM'),
  ('Sim', 'Roupas & Cia ME',             '234567890000110', 'Rua do Comércio, nº 33, Bairro Centro, Fortaleza CE'),
  ('Sim', 'Brinquedos do Brasil EIRELI', '345678901000120', 'Rodovia BR-050, Km 12, Bairro Distrito Industrial, Uberlândia MG');


-- -------------------------------------------------------------
--  PRODUTOS
--  size preenchido apenas para móveis (furniture)
-- -------------------------------------------------------------
INSERT INTO products (Prima_Name, classification_kids, Category, Review, size) VALUES
  ('Camiseta Básica Branca',     0, 'clothing',     4.5, NULL),
  ('Calça Jeans Slim',           0, 'clothing',     4.2, NULL),
  ('Vestido Floral Infantil',    1, 'clothing',     4.8, NULL),
  ('Smartphone Galaxy X10',      0, 'electronics',  4.7, NULL),
  ('Fone de Ouvido Bluetooth',   0, 'electronics',  4.3, NULL),
  ('Tablet Infantil 7 pol',      1, 'electronics',  4.6, NULL),
  ('Carrinho Controle Remoto',   1, 'toys',         4.9, NULL),
  ('Boneca Interativa',          1, 'toys',         4.4, NULL),
  ('Quebra-Cabeça 500 Peças',    0, 'toys',         4.1, NULL),
  ('Estante Madeira 6 Nicho',   0, 'furniture',    4.6, '180x80x30cm'),
  ('Sofá 3 Lugares Retrátil',    0, 'furniture',    4.8, '220x90x95cm'),
  ('Mesa de Escritório Compacta',0, 'furniture',    4.3, '120x60x75cm'),
  ('Berço Deslizante Infantil',  1, 'furniture',    4.7, '130x70x100cm'),
  ('Prateleira Suspensa Dupla',  0, 'furniture',    4.2, '80x20x15cm');


-- -------------------------------------------------------------
--  ESTOQUE
--  StorageLocation no formato Cidade UF
-- -------------------------------------------------------------
INSERT INTO ProductStorage (StorageLocation, Quantity) VALUES
  ('Salvador BA',        350),
  ('São Paulo SP',       500),
  ('Manaus AM',          200),
  ('Fortaleza CE',       280),
  ('Belo Horizonte MG',  150),
  ('Curitiba PR',        180);


-- -------------------------------------------------------------
--  LOCALIZAÇÃO DOS PRODUTOS NO ESTOQUE
-- -------------------------------------------------------------
INSERT INTO StorageLocation (IdLproduct, IdLstorage, location) VALUES
  (1,  1, 'Salvador BA'),
  (2,  1, 'Salvador BA'),
  (3,  2, 'São Paulo SP'),
  (4,  2, 'São Paulo SP'),
  (5,  2, 'São Paulo SP'),
  (6,  3, 'Manaus AM'),
  (7,  4, 'Fortaleza CE'),
  (8,  4, 'Fortaleza CE'),
  (9,  4, 'Fortaleza CE'),
  (10, 5, 'Belo Horizonte MG'),
  (11, 5, 'Belo Horizonte MG'),
  (12, 6, 'Curitiba PR'),
  (13, 6, 'Curitiba PR'),
  (14, 6, 'Curitiba PR');


-- -------------------------------------------------------------
--  FORNECEDORES
-- -------------------------------------------------------------
INSERT INTO Supplier (SocialName, CNPJ, Contact) VALUES
  ('Confecções Norte LTDA',      '111222333000100', '71991110001'),
  ('Eletrônicos do Sul S/A',     '222333444000110', '51992220002'),
  ('Brinquedos Alegria EIRELI',  '333444555000120', '11993330003'),
  ('Móveis Residence ME',        '444555666000130', '21994440004');


-- -------------------------------------------------------------
--  PRODUTO × FORNECEDOR
-- -------------------------------------------------------------
INSERT INTO productSupplier (idPsupplier, idPsProduct, quantity) VALUES
  (1,  1,  500),   -- Confecções Norte  → Camiseta
  (1,  2,  300),   -- Confecções Norte  → Calça Jeans
  (1,  3,  200),   -- Confecções Norte  → Vestido Infantil
  (2,  4,  150),   -- Eletrônicos do Sul→ Smartphone
  (2,  5,  400),   -- Eletrônicos do Sul→ Fone Bluetooth
  (2,  6,  180),   -- Eletrônicos do Sul→ Tablet Infantil
  (3,  7,  250),   -- Brinquedos Alegria→ Carrinho RC
  (3,  8,  220),   -- Brinquedos Alegria→ Boneca
  (3,  9,  300),   -- Brinquedos Alegria→ Quebra-cabeça
  (4, 10,   80),   -- Móveis Residence  → Estante
  (4, 11,   40),   -- Móveis Residence  → Sofá
  (4, 12,  100),   -- Móveis Residence  → Mesa
  (4, 13,   60),   -- Móveis Residence  → Berço
  (4, 14,  120);   -- Móveis Residence  → Prateleira


-- -------------------------------------------------------------
--  VENDEDORES
-- -------------------------------------------------------------
-- Pessoas Jurídicas
INSERT INTO Seller (SocialName, AbstrName, CNPJ, Contact, Location) VALUES
  ('Moda Fácil Comércio LTDA', 'Moda Fácil', '555666777000100', '71988880001', 'Salvador BA'),
  ('Tech Vendas ME',            'TechVendas', '666777888000110', '11988880002', 'São Paulo SP');

-- Pessoas Físicas
INSERT INTO Seller (SocialName, AbstrName, CPF, Contact, Location) VALUES
  ('Ana Beatriz Ramos', 'Ana Ramos',   '60070080091', '71977770001', 'Feira de Santana BA'),
  ('Pedro Alves Costa', 'Pedro Costa', '70080090011', '31977770002', 'Belo Horizonte MG');

select * from productseller;
-- -------------------------------------------------------------
--  PRODUTO × VENDEDOR
-- -------------------------------------------------------------
INSERT INTO ProductSeller (IdPSeller, IdPProduct, ProdQuantity) VALUES
  (1,  1, 80),   -- Moda Fácil  → Camiseta
  (1,  2, 50),   -- Moda Fácil  → Calça Jeans
  (1,  3, 40),   -- Moda Fácil  → Vestido Infantil
  (2,  4, 30),   -- TechVendas  → Smartphone
  (2,  5, 60),   -- TechVendas  → Fone Bluetooth
  (2,  6, 25),   -- TechVendas  → Tablet Infantil
  (3,  7, 35),   -- Ana Ramos   → Carrinho RC
  (3,  8, 30),   -- Ana Ramos   → Boneca
  (4,  9, 20),   -- Pedro Costa → Quebra-cabeça
  (4, 10, 10),   -- Pedro Costa → Estante
  (4, 11,  5),   -- Pedro Costa → Sofá
  (4, 12, 15),   -- Pedro Costa → Mesa
  (3, 13, 18),   -- Ana Ramos   → Berço
  (4, 14, 22);   -- Pedro Costa → Prateleira


-- -------------------------------------------------------------
--  PAGAMENTO (limite por cliente)
-- -------------------------------------------------------------
INSERT INTO payment (idclient, limitavailable) VALUES
  (1, 2500.00),
  (2, 5000.00),
  (3, 1500.00),
  (4, 3000.00),
  (5, 8000.00),
  (6, 1200.00),
  (7, 4500.00);


-- -------------------------------------------------------------
--  FORMAS DE PAGAMENTO POR CLIENTE
--  1=pix | 2=cartao | 3=boleto | 4=crediario | 5=criptomoeda
-- -------------------------------------------------------------
INSERT INTO payment_method (idPayment, idPaymentForm) VALUES
  (1, 1),   -- Carlos   → pix
  (1, 2),   -- Carlos   → cartão
  (2, 1),   -- Fernanda → pix
  (2, 3),   -- Fernanda → boleto
  (3, 2),   -- Ricardo  → cartão
  (3, 4),   -- Ricardo  → crediário
  (4, 1),   -- Juliana  → pix
  (4, 4),   -- Juliana  → crediário
  (5, 2),   -- Marcos   → cartão
  (5, 5),   -- Marcos   → criptomoeda
  (6, 1),   -- Aline    → pix
  (6, 3),   -- Aline    → boleto
  (7, 2),   -- Thiago   → cartão
  (7, 1);   -- Thiago   → pix


-- -------------------------------------------------------------
--  PEDIDOS
-- -------------------------------------------------------------
INSERT INTO orders (idOrd_Client, OrdStatus, OrdDescription, FreightValue, idpayment) VALUES
  (1, 'Efetivado',       'Camiseta básica branca e calça jeans slim',         15.90, true),
  (2, 'Efetivado',       'Smartphone Galaxy X10 e fone de ouvido bluetooth',  19.90, true),
  (3, 'Em processamento','Carrinho de controle remoto',                        12.50, false),
  (4, 'Efetivado',       'Vestido floral infantil e boneca interativa',        10.00, true),
  (5, 'Cancelado',       'Pedido cancelado pelo cliente — sofá retrátil',       0.00, false),
  (1, 'Em processamento','Mesa de escritório compacta',                        35.00, false),
  (2, 'Efetivado',       'Estante de madeira 6 nichos',                        45.00, true),
  (3, 'Efetivado',       'Tablet infantil 7 polegadas',                        18.00, true),
  (6, 'Efetivado',       'Quebra-cabeça 500 peças',                             8.00, true),
  (7, 'Em processamento','Berço deslizante infantil e prateleira suspensa',    55.00, false);


-- -------------------------------------------------------------
--  PRODUTO × PEDIDO
-- -------------------------------------------------------------
INSERT INTO ProductOrder (IdPOproduct, IdPOorder, PoQuantity, poStatus) VALUES
  (1,  1, 2, 'Disponível'),    -- Camiseta → Pedido 1
  (2,  1, 1, 'Disponível'),    -- Calça Jeans → Pedido 1
  (4,  2, 1, 'Disponível'),    -- Smartphone → Pedido 2
  (5,  2, 1, 'Disponível'),    -- Fone Bluetooth → Pedido 2
  (7,  3, 1, 'Disponível'),    -- Carrinho RC → Pedido 3
  (3,  4, 1, 'Disponível'),    -- Vestido Infantil → Pedido 4
  (8,  4, 1, 'Disponível'),    -- Boneca → Pedido 4
  (11, 5, 1, 'Sem Estoque'),   -- Sofá → Pedido 5 (cancelado)
  (12, 6, 1, 'Disponível'),    -- Mesa → Pedido 6
  (10, 7, 1, 'Disponível'),    -- Estante → Pedido 7
  (6,  8, 1, 'Disponível'),    -- Tablet → Pedido 8
  (9,  9, 1, 'Disponível'),    -- Quebra-cabeça → Pedido 9
  (13,10, 1, 'Disponível'),    -- Berço → Pedido 10
  (14,10, 2, 'Disponível');    -- Prateleira → Pedido 10


-- -------------------------------------------------------------
--  ENVIOS / RASTREAMENTO
-- -------------------------------------------------------------
INSERT INTO shipping (idOrder, ShipStatus, TrackingCode) VALUES
  (1,  'entregue',    'BR123456780SA'),
  (2,  'entregue',    'BR234567891SA'),
  (3,  'em preparacao', NULL),
  (4,  'entregue',    'BR345678902SA'),
  (5,  'suspensa',    NULL),
  (6,  'a caminho',   'BR456789013SA'),
  (7,  'entregue',    'BR567890124SA'),
  (8,  'entregue',    'BR678901235SA'),
  (9,  'entregue',    'BR789012346SA'),
  (10, 'em preparacao', NULL);
  
  -- --------------------------------------------------------------
  
  -- =============================================================
--  E-COMMERCE — QUERIES DE CONSULTA
-- =============================================================
 
 
-- -------------------------------------------------------------
--  Q1: Quantos pedidos foram feitos por cada cliente?
--      Inclui clientes que nunca fizeram pedido (LEFT JOIN)
--      e exibe o nome completo ou razão social conforme o tipo.
-- -------------------------------------------------------------
SELECT
    c.idClient                                              AS id_cliente,
    CASE
        WHEN c.Company = 'Sim' THEN c.CompanyName
        ELSE CONCAT(c.FName, ' ', c.MName, ' ', c.LName)
    END                                                     AS nome_cliente,
    c.Company                                               AS pessoa_juridica,
    COUNT(o.idOrder)                                        AS total_pedidos
FROM clients c
LEFT JOIN orders o ON o.idOrd_Client = c.idClient
GROUP BY
    c.idClient,
    c.CompanyName,
    c.FName,
    c.MName,
    c.LName,
    c.Company
ORDER BY total_pedidos DESC, nome_cliente;
 
 
-- -------------------------------------------------------------
--  Q2: Algum vendedor também é fornecedor?
--      Compara CNPJ e CPF entre as tabelas Seller e Supplier.
--      Fornecedores só têm CNPJ; vendedores podem ter ambos.
-- -------------------------------------------------------------

SELECT
    CASE
        WHEN su.IdSupplier IS NOT NULL THEN 'SIM'
        ELSE 'NÃO'
    END                         AS tambem_fornecedor,
    se.SocialName               AS vendedor,
    se.CNPJ                     AS cnpj_vendedor,
    su.SocialName               AS fornecedor_correspondente
FROM Seller   se
LEFT JOIN Supplier su ON su.CNPJ = se.CNPJ
ORDER BY tambem_fornecedor DESC, se.SocialName;
 
 
-- -------------------------------------------------------------
--  Q3: Relação de produtos, fornecedores e estoques
--      Mostra para cada produto: quem fornece, quanto foi
--      fornecido, em qual depósito está armazenado e a
--      quantidade disponível no estoque.
-- -------------------------------------------------------------
SELECT
    p.idProduct                 AS id_produto,
    p.Prima_Name                AS produto,
    p.Category                  AS categoria,
    su.SocialName               AS fornecedor,
    ps.quantity                 AS qtd_fornecida,
    sl.location                 AS cidade_estoque,
    pst.Quantity                AS qtd_em_estoque
FROM products        p
LEFT JOIN productSupplier  ps  ON ps.idPsProduct  = p.idProduct
LEFT JOIN Supplier         su  ON su.IdSupplier   = ps.idPsupplier
LEFT JOIN StorageLocation  sl  ON sl.IdLproduct   = p.idProduct
LEFT JOIN ProductStorage   pst ON pst.IdProdStorage = sl.IdLstorage
ORDER BY p.Category, p.Prima_Name;
 
 
-- -------------------------------------------------------------
--  Q4: Relação de nomes dos fornecedores e nomes dos produtos
--      Lista todos os produtos de cada fornecedor com
--      informações de contato e quantidade fornecida.
-- -------------------------------------------------------------
SELECT
    su.SocialName               AS fornecedor,
    su.CNPJ                     AS cnpj,
    su.Contact                  AS contato,
    p.Prima_Name                AS produto,
    p.Category                  AS categoria,
    ps.quantity                 AS quantidade_fornecida
FROM Supplier       su
INNER JOIN productSupplier ps ON ps.idPsupplier = su.IdSupplier
INNER JOIN products        p  ON p.idProduct    = ps.idPsProduct
ORDER BY su.SocialName, p.Category, p.Prima_Name;
 
select * from productstorage;
SELECT * FROM products WHERE idProduct = 2;