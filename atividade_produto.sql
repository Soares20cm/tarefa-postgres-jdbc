-- ==========================================
-- TAREFA: DDL e DML - TABELA PRODUTO
-- ==========================================
-- Observacao: o DROP TABLE foi movido para o final do script
-- para permitir a execucao completa dos comandos DML sem interrupcoes.

-- [PRINT 1] Criacao da Tabela (DDL)
CREATE TABLE produto (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

-- [PRINT 2] Alteracao da Tabela (DDL)
ALTER TABLE produto ADD COLUMN quantidade INTEGER;

-- [PRINT 3] Insercao de Dados (DML)
INSERT INTO produto (nome, preco, quantidade)
VALUES ('Teclado Mecânico', 250.00, 15);

-- Consulta para conferir a insercao
SELECT * FROM produto;

-- [PRINT 4] Atualizacao de Dados (DML)
UPDATE produto
SET preco = 220.00
WHERE nome = 'Teclado Mecânico';

-- [PRINT 5] Exclusao de uma linha (DML)
DELETE FROM produto
WHERE id = 1;

-- [PRINT 6] Exclusao da Tabela (DDL)
-- Executar apenas apos garantir todos os prints anteriores.
DROP TABLE produto;
