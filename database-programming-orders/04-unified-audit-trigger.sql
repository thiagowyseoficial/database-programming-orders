-- =========================================================
-- QUESTÃO 4 - TRIGGER ÚNICA PARA MONITORAMENTO
-- =========================================================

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
-- FUNÇÃO ÚNICA (INSERT / UPDATE / DELETE)
-- =========================================================

CREATE OR REPLACE FUNCTION fn_trg_all_pedido()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    -- INSERT: registra log após inserção (AFTER garante que NEW.id já existe)
    IF TG_OP = 'INSERT' THEN
        INSERT INTO log_pedidos (pedido_id, operacao, data_log)
        VALUES (NEW.id, 'INSERT', NOW());
        RETURN NEW;

    -- UPDATE: registra log quando status muda para Processado ou Cancelado
    ELSIF TG_OP = 'UPDATE' THEN
        IF NEW.status_pedido IN ('Processado', 'Cancelado')
           AND OLD.status_pedido <> NEW.status_pedido THEN

            INSERT INTO log_pedidos (pedido_id, operacao, data_log)
            VALUES (
                NEW.id,
                'UPDATE: ' || OLD.status_pedido || ' -> ' || NEW.status_pedido,
                NOW()
            );
        END IF;

        RETURN NEW;

    -- DELETE: bloqueia se não for Pendente; registra log se permitido
    ELSIF TG_OP = 'DELETE' THEN
        IF OLD.status_pedido <> 'Pendente' THEN
            RAISE NOTICE 'Somente pedidos Pendentes podem ser deletados! ID: %, Status: %',
                OLD.id, OLD.status_pedido;

            RETURN NULL; -- cancela o DELETE
        ELSE
            INSERT INTO log_pedidos (pedido_id, operacao, data_log)
            VALUES (OLD.id, 'DELETE', NOW());
        END IF;

        RETURN OLD;
    END IF;

END;
$$;

-- =========================================================
-- TRIGGER PARA INSERT E UPDATE (AFTER - garante NEW.id gerado)
-- =========================================================

CREATE TRIGGER trg_all_pedido_ins_upd
AFTER INSERT OR UPDATE ON pedidos
FOR EACH ROW
EXECUTE FUNCTION fn_trg_all_pedido();

-- =========================================================
-- TRIGGER PARA DELETE (BEFORE - permite cancelar a operação)
-- =========================================================

CREATE TRIGGER trg_all_pedido_del
BEFORE DELETE ON pedidos
FOR EACH ROW
EXECUTE FUNCTION fn_trg_all_pedido();

-- =========================================================
-- TESTES
-- =========================================================

-- TESTE INSERT (gera log automático)
INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido)
VALUES ('Teste Q4 INSERT', NOW(), 150.00, 'Pendente');

-- TESTE UPDATE (gera log ao mudar para Processado ou Cancelado)
UPDATE pedidos
SET status_pedido = 'Processado'
WHERE cliente = 'Teste Q4 INSERT';

-- TESTE DELETE BLOQUEADO (não permite deletar Processado)
DELETE FROM pedidos
WHERE cliente = 'Teste Q4 INSERT' AND status_pedido = 'Processado';

-- TESTE DELETE PERMITIDO (somente Pendente pode ser deletado)
INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido)
VALUES ('Teste Q4 DELETE', NOW(), 200.00, 'Pendente');

DELETE FROM pedidos
WHERE cliente = 'Teste Q4 DELETE' AND status_pedido = 'Pendente';

-- CONSULTAR LOGS
SELECT * FROM log_pedidos;