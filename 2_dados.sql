USE Dan_TechStore;

-- Inserindo Categorias
INSERT INTO CATEGORIA (nome_categoria, descricao) VALUES 
('Hardware', 'Peças e componentes internos'),
('Periféricos', 'Teclados, mouses e acessórios'),
('Notebooks', 'Computadores portáteis');

-- Inserindo Produtos
INSERT INTO PRODUTO (nome, descricao_tecnica, preco_atual, id_categoria) VALUES 
('Mouse Logitech', 'Sem fio, ergonômico', 150.00, 2),
('Notebook Dell', 'Inspiron 15, i5, 8GB RAM', 3500.00, 3),
('Processador Intel i7', '12ª Geração', 1800.00, 1),
('Teclado Mecânico', 'Switch Blue RGB', 250.00, 2);

-- Inicializando Estoque
INSERT INTO ESTOQUE (quantidade_disponivel, id_produto) VALUES 
(50, 1), -- 50 Mouses
(10, 2), -- 10 Notebooks
(20, 3), -- 20 Processadores
(15, 4); -- 15 Teclados

-- Cadastrando Clientes
INSERT INTO CLIENTE (nome_completo, email, senha, cpf, telefone) VALUES 
('João Silva', 'joao@email.com', 'senha123', '111.222.333-44', '11999990000'),
('Maria Oliveira', 'maria@email.com', 'senha456', '555.666.777-88', '21988881111');

-- Cadastrando Endereços
INSERT INTO ENDERECO (logradouro, numero, cep, cidade, estado, id_cliente) VALUES 
('Rua das Flores', '123', '01001000', 'São Paulo', 'SP', 1),
('Av. Atlântica', '500', '20000000', 'Rio de Janeiro', 'RJ', 2);

-- Simulando um Pedido Pago
INSERT INTO PEDIDO (status_pedido, valor_total, id_cliente) VALUES ('Pago', 3650.00, 1);
INSERT INTO ITEM_PEDIDO (quantidade, preco_unitario_venda, id_pedido, id_produto) VALUES 
(1, 3500.00, 1, 2), -- 1 Notebook
(1, 150.00, 1, 1);  -- 1 Mouse
INSERT INTO PAGAMENTO (data_pagamento, valor_pago, metodo_pagamento, status_pagamento, id_pedido) VALUES 
(NOW(), 3650.00, 'Cartão de Crédito', 'Aprovado', 1);

-- Simulando um Pedido Pendente
INSERT INTO PEDIDO (status_pedido, valor_total, id_cliente) VALUES ('Pendente', 250.00, 2);
INSERT INTO ITEM_PEDIDO (quantidade, preco_unitario_venda, id_pedido, id_produto) VALUES 
(1, 250.00, 2, 4); -- 1 Teclado