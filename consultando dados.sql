SELECT * FROM clientes;

SELECT * FROM veiculos;

SELECT id_servico, descricao, valor_mao_obra
FROM servicos;

SELECT *
FROM veiculos
WHERE marca = 'Toyota';

SELECT *
FROM ordens_servico
WHERE status = 'EM_ANDAMENTO';

SELECT *
FROM mecanicos
WHERE especialidade = 'Elétrica';

SELECT c.nome AS cliente, v.modelo, v.marca, v.placa
FROM clientes c
JOIN veiculos v ON v.id_cliente = c.id_cliente;

SELECT os.id_os, os.status, v.modelo, v.placa
FROM ordens_servico os
JOIN veiculos v ON v.id_veiculo = os.id_veiculo;

SELECT os.id_os, s.descricao, os_s.quantidade
FROM os_servicos os_s
JOIN servicos s ON s.id_servico = os_s.id_servico
JOIN ordens_servico os ON os.id_os = os_s.id_os;

SELECT 
    os.id_os,
    SUM(s.valor_mao_obra * os_s.quantidade) AS total_servicos
FROM os_servicos os_s
JOIN servicos s ON s.id_servico = os_s.id_servico
JOIN ordens_servico os ON os.id_os = os_s.id_os
GROUP BY os.id_os;


SELECT 
    os.id_os,
    SUM(p.valor_unitario * op.quantidade) AS total_pecas
FROM os_pecas op
JOIN pecas p ON p.id_peca = op.id_peca
JOIN ordens_servico os ON os.id_os = op.id_os
GROUP BY os.id_os;

SELECT 
    os.id_os,
    c.nome AS cliente,
    v.modelo,
    v.placa,
    COALESCE(SUM(s.valor_mao_obra * os_s.quantidade), 0) +
    COALESCE(SUM(p.valor_unitario * op.quantidade), 0) AS valor_total_calculado
FROM ordens_servico os
JOIN veiculos v ON v.id_veiculo = os.id_veiculo
JOIN clientes c ON c.id_cliente = v.id_cliente
LEFT JOIN os_servicos os_s ON os_s.id_os = os.id_os
LEFT JOIN servicos s ON s.id_servico = os_s.id_servico
LEFT JOIN os_pecas op ON op.id_os = os.id_os
LEFT JOIN pecas p ON p.id_peca = op.id_peca
GROUP BY os.id_os, c.nome, v.modelo, v.placa;

SELECT *
FROM ordens_servico
ORDER BY data_emissao DESC;

SELECT nome, valor_unitario
FROM pecas
ORDER BY valor_unitario DESC;

SELECT 
    os.id_os,
    SUM(s.valor_mao_obra * os_s.quantidade) AS total_servicos
FROM os_servicos os_s
JOIN servicos s ON s.id_servico = os_s.id_servico
JOIN ordens_servico os ON os.id_os = os_s.id_os
GROUP BY os.id_os
HAVING SUM(s.valor_mao_obra * os_s.quantidade) > 90;

SELECT 
    e.nome_equipe,
    COUNT(eo.id_os) AS total_ordens
FROM equipes e
JOIN equipe_ordens eo ON eo.id_equipe = e.id_equipe
GROUP BY e.nome_equipe
HAVING COUNT(eo.id_os) > 1;

SELECT DISTINCT m.nome
FROM mecanicos m
JOIN equipe_mecanicos em ON em.id_mecanico = m.id_mecanico
JOIN equipe_ordens eo ON eo.id_equipe = em.id_equipe
JOIN ordens_servico os ON os.id_os = eo.id_os
WHERE os.status = 'ABERTA';
