DROP TABLE IF EXISTS pedidos CASCADE;

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente VARCHAR(100) NOT NULL,
    data_pedido TIMESTAMP,
    valor NUMERIC(10,2),
    status_pedido VARCHAR(20)
);

INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido) VALUES
('Saldanha', '2024-01-10 10:30:00', 500.00, 'Processado'),
('Saldanha', '2024-01-20 14:20:00', 1080.00, 'Processado'),
('Fulano', '2025-02-05 09:15:00', 600.00, 'Processado'),
('Fulano', '2025-02-18 16:40:00', 500.00, 'Processado'),
('Ciclano', '2024-03-12 11:00:00', 750.00, 'Pendente'),
('Ciclano', '2024-03-25 13:30:00', 1250.00, 'Processado'),
('Maria', '2024-04-02 08:45:00', 300.00, 'Processado'),
('Maria', '2024-04-15 17:10:00', 450.00, 'Cancelado'),
('João', '2024-05-10 12:00:00', 980.00, 'Processado'),
('João', '2024-05-22 15:25:00', 120.00, 'Processado'),
('Ana', '2024-06-05 10:10:00', 200.00, 'Pendente'),
('Ana', '2024-06-18 18:50:00', 900.00, 'Processado'),
('Carlos', '2025-01-08 09:00:00', 1100.00, 'Processado'),
('Carlos', '2025-01-20 14:00:00', 400.00, 'Cancelado'),
('Bruna', '2025-02-11 11:30:00', 700.00, 'Processado'),
('Bruna', '2025-02-25 16:20:00', 300.00, 'Processado'),
('Pedro', '2025-03-03 13:15:00', 1500.00, 'Processado'),
('Pedro', '2025-03-19 19:45:00', 200.00, 'Pendente'),
('Lucas', '2024-07-07 07:50:00', 650.00, 'Processado'),
('Lucas', '2024-07-21 20:10:00', 350.00, 'Processado');

CREATE OR REPLACE PROCEDURE registrar_pedido(
    nome_cliente VARCHAR(100),
    valor_pedido NUMERIC(10,2)
)
LANGUAGE plpgsql
AS $$
DECLARE
    id_gerado INT;
BEGIN
    INSERT INTO pedidos (cliente, data_pedido, valor, status_pedido)
    VALUES (nome_cliente, NOW(), valor_pedido, 'Pendente')
    RETURNING id INTO id_gerado;

    RAISE NOTICE 'ID do pedido criado: %', id_gerado;
END;
$$;

CALL registrar_pedido('Ferreira', 250.00);

SELECT * FROM pedidos;