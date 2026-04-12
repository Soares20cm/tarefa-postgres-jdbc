-- ==========================================
-- TAREFA: DDL e DML - TABELA PRODUTO
-- ==========================================
-- Execute os blocos abaixo na ordem para gerar os prints da atividade.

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
VALUES ('Notebook', 3500.00, 10);

SELECT * FROM produto;

-- [PRINT 4] Atualizacao de Dados (DML)
UPDATE produto
SET preco = 3200.00
WHERE nome = 'Notebook';

SELECT * FROM produto;

-- [PRINT 5] Exclusao de uma linha (DML)
DELETE FROM produto
WHERE nome = 'Notebook';

SELECT * FROM produto;

-- [PRINT 6] Exclusao da Tabela (DDL)
DROP TABLE produto;
