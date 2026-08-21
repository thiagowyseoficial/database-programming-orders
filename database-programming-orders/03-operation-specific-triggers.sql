
-- =========================================================
-- TABELA DE LOG
-- =========================================================

CREATE TABLE IF NOT EXISTS log_pedidos (
    id SERIAL PRIMARY KEY,
    pedido_id INT,
    operacao VARCHAR(50),
    data_log TIMESTAMP
);

-- =========================================================
-- TRIGGER INSERT
-- =========================================================

CREATE OR REPLACE FUNCTION fn_trg_insert_pedido()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO log_pedidos (pedido_id, operacao, data_log)
    VALUES (NEW.id, 'INSERT', NOW());

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_insert_pedido
AFTER INSERT ON pedidos
FOR EACH ROW
EXECUTE FUNCTION fn_trg_insert_pedido();

-- =========================================================
-- TRIGGER UPDATE
-- =========================================================

CREATE OR REPLACE FUNCTION fn_trg_update_pedido()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.status_pedido IN ('Processado', 'Cancelado') THEN
        INSERT INTO log_pedidos (pedido_id, operacao, data_log)
        VALUES (NEW.id, 'UPDATE', NOW());
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_update_pedido
AFTER UPDATE ON pedidos
FOR EACH ROW
WHEN (OLD.status_pedido <> NEW.status_pedido)
EXECUTE FUNCTION fn_trg_update_pedido();

-- =========================================================
-- TRIGGER DELETE
-- =========================================================

CREATE OR REPLACE FUNCTION fn_trg_delete_pedido()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.status_pedido <> 'Pendente' THEN
        RAISE NOTICE 'Somente pedidos Pendentes podem ser deletados! ID: %, Status: %',
            OLD.id, OLD.status_pedido;

        RETURN NULL;
    END IF;

    RETURN OLD;
END;
$$;

CREATE TRIGGER trg_delete_pedido
BEFORE DELETE ON pedidos
FOR EACH ROW
EXECUTE FUNCTION fn_trg_delete_pedido();

-- =========================================================
-- TESTES
-- =========================================================

-- TESTE INSERT (gera log automaticamente)
INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido)
VALUES ('Teste INSERT', NOW(), 100.00, 'Pendente');

-- TESTE UPDATE (gera log quando status mudar para Processado ou Cancelado)
UPDATE pedidos
SET status_pedido = 'Processado'
WHERE cliente = 'Teste INSERT';

-- TESTE DELETE BLOQUEADO (não permite deletar pedido Processado)
DELETE FROM pedidos
WHERE cliente = 'Teste INSERT' AND status_pedido = 'Processado';

-- TESTE DELETE PERMITIDO (somente Pendente pode ser deletado)
INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido)
VALUES ('Teste DELETE', NOW(), 200.00, 'Pendente');

DELETE FROM pedidos
WHERE cliente = 'Teste DELETE' AND status_pedido = 'Pendente';

-- CONSULTA DOS LOGS GERADOS
SELECT * FROM log_pedidos;