DROP PROCEDURE IF EXISTS relatorios_vendas(TIMESTAMP, TIMESTAMP);

CREATE OR REPLACE PROCEDURE relatorios_vendas(
    p_data_inicio TIMESTAMP,
    p_data_fim TIMESTAMP
)
LANGUAGE plpgsql
AS $$
DECLARE
    r RECORD;
    v_mes_nome TEXT;
BEGIN
    FOR r IN
        SELECT
            cliente,
            EXTRACT(YEAR FROM data_pedido)::INT AS ano,
            EXTRACT(MONTH FROM data_pedido)::INT AS mes,
            SUM(valor) AS total_valor
        FROM pedidos
        WHERE data_pedido BETWEEN p_data_inicio AND p_data_fim
          AND status_pedido NOT IN ('Cancelado', 'Pendente')
        GROUP BY cliente, ano, mes
        ORDER BY total_valor DESC
    LOOP

        v_mes_nome := CASE r.mes
            WHEN 1 THEN 'Janeiro'
            WHEN 2 THEN 'Fevereiro'
            WHEN 3 THEN 'Março'
            WHEN 4 THEN 'Abril'
            WHEN 5 THEN 'Maio'
            WHEN 6 THEN 'Junho'
            WHEN 7 THEN 'Julho'
            WHEN 8 THEN 'Agosto'
            WHEN 9 THEN 'Setembro'
            WHEN 10 THEN 'Outubro'
            WHEN 11 THEN 'Novembro'
            WHEN 12 THEN 'Dezembro'
        END;

        RAISE NOTICE '% - %/% - %',
            r.cliente,
            v_mes_nome,
            r.ano,
            TO_CHAR(r.total_valor, 'FM999999990D00');
    END LOOP;
END;
$$;

CALL relatorios_vendas('2024-01-01', '2025-12-31');