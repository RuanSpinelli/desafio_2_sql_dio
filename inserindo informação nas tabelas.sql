INSERT INTO clientes (nome, telefone, endereco) VALUES
('João Silva', '1199999-1111', 'Rua das Flores, 123'),
('Maria Oliveira', '2198888-2222', 'Av. Brasil, 456'),
('Carlos Santos', '3197777-3333', 'Rua Minas Gerais, 789');

INSERT INTO veiculos (placa, modelo, marca, ano, id_cliente) VALUES
('ABC1A23', 'Civic', 'Honda', 2018, 1),
('DEF4B56', 'Corolla', 'Toyota', 2020, 2),
('GHI7C89', 'Gol', 'Volkswagen', 2015, 3);

INSERT INTO mecanicos (nome, especialidade, telefone) VALUES
('Pedro Lima', 'Motor', '1195555-1111'),
('Ana Costa', 'Suspensão', '2195555-2222'),
('Lucas Rocha', 'Elétrica', '3195555-3333');

INSERT INTO equipes (nome_equipe) VALUES
('Equipe Alfa'),
('Equipe Beta');

INSERT INTO equipe_mecanicos (id_equipe, id_mecanico) VALUES
(1, 1),
(1, 2),
(2, 3);

INSERT INTO pecas (nome, valor_unitario, estoque) VALUES
('Filtro de Óleo', 35.00, 50),
('Pastilha de Freio', 120.00, 30),
('Bateria 60Ah', 450.00, 10);

INSERT INTO servicos (descricao, valor_mao_obra) VALUES
('Troca de Óleo', 80.00),
('Revisão de Freios', 150.00),
('Troca de Bateria', 60.00);

INSERT INTO ordens_servico (data_emissao, data_conclusao, valor_total, status, id_veiculo) VALUES
('2026-01-01', NULL, 0, 'ABERTA', 1),
('2026-01-02', '2026-01-03', 0, 'CONCLUIDA', 2),
('2026-01-03', NULL, 0, 'EM_ANDAMENTO', 3);

INSERT INTO equipe_ordens (id_equipe, id_os) VALUES
(1, 1),
(1, 2),
(2, 3);

INSERT INTO os_servicos (id_os, id_servico, quantidade) VALUES
(1, 1, 1), -- Troca de óleo
(2, 2, 1), -- Revisão de freios
(3, 3, 1); -- Troca de bateria

INSERT INTO os_pecas (id_os, id_peca, quantidade) VALUES
(1, 1, 1), -- Filtro de óleo
(2, 2, 2), -- Pastilhas de freio
(3, 3, 1); -- Bateria

