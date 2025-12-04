USE Dan_TechStore;

-- --- COMANDOS SELECT (CONSULTAS) ---

-- 1. Listar todos os produtos e suas categorias (JOIN)
SELECT p.nome AS Produto, p.preco_atual AS Preco, c.nome_categoria AS Categoria
FROM PRODUTO p
JOIN CATEGORIA c ON p.id_categoria = c.id_categoria
ORDER BY p.nome;

-- 2. Verificar produtos com estoque baixo (menor que 20 itens)
SELECT p.nome, e.quantidade_disponivel
FROM ESTOQUE e
JOIN PRODUTO p ON e.id_produto = p.id_produto
WHERE e.quantidade_disponivel < 20;

-- 3. Histórico de pedidos do cliente 'João Silva'
SELECT c.nome_completo, p.id_pedido, p.status_pedido, p.valor_total
FROM PEDIDO p
JOIN CLIENTE c ON p.id_cliente = c.id_cliente
WHERE c.nome_completo LIKE 'João%';


-- --- COMANDOS UPDATE (ATUALIZAÇÃO) ---

-- 1. Atualizar preço de um produto específico
UPDATE PRODUTO SET preco_atual = 3400.00 WHERE id_produto = 2;

-- 2. Dar baixa no estoque após uma venda (Simulação)
UPDATE ESTOQUE SET quantidade_disponivel = quantidade_disponivel - 1 WHERE id_produto = 2;

-- 3. Atualizar status do pedido para 'Enviado'
UPDATE PEDIDO SET status_pedido = 'Enviado' WHERE id_pedido = 1;


-- --- COMANDOS DELETE (EXCLUSÃO) ---

-- 1. Cancelar um item do pedido (se ainda não foi enviado)
DELETE FROM ITEM_PEDIDO WHERE id_pedido = 2 AND id_produto = 4;

-- 2. Excluir um pedido cancelado/vazio
DELETE FROM PEDIDO WHERE id_pedido = 2;

-- 3. Remover um endereço antigo do cliente
DELETE FROM ENDERECO WHERE id_cliente = 1 AND logradouro = 'Rua das Flores';