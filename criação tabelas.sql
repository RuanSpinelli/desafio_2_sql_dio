/* Script de Criação de Tabelas - Oficina Mecânica */

-- Tabela de Clientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(200)
);

-- Tabela de Veículos
CREATE TABLE veiculos (
    id_veiculo SERIAL PRIMARY KEY,
    placa VARCHAR(10) UNIQUE NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    ano INTEGER CHECK (ano >= 1900 AND ano <= EXTRACT(YEAR FROM CURRENT_DATE) + 1),
    id_cliente INTEGER NOT NULL,
    
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE RESTRICT
);

-- Tabela de Mecânicos
CREATE TABLE mecanicos (
    id_mecanico SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    telefone VARCHAR(20)
);

-- Tabela de Equipes
CREATE TABLE equipes (
    id_equipe SERIAL PRIMARY KEY,
    nome_equipe VARCHAR(100) NOT NULL
);

-- Tabela de Peças
CREATE TABLE pecas (
    id_peca SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL CHECK (valor_unitario >= 0),
    estoque INTEGER DEFAULT 0 CHECK (estoque >= 0)
);

-- Tabela de Serviços
CREATE TABLE servicos (
    id_servico SERIAL PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    valor_mao_obra DECIMAL(10,2) NOT NULL CHECK (valor_mao_obra >= 0)
);

-- Tabela de Ordens de Serviço
CREATE TABLE ordens_servico (
    id_os SERIAL PRIMARY KEY,
    data_emissao DATE DEFAULT CURRENT_DATE NOT NULL,
    data_conclusao DATE,
    valor_total DECIMAL(10,2) DEFAULT 0 CHECK (valor_total >= 0),
    status VARCHAR(20) DEFAULT 'ABERTA' CHECK (status IN ('ABERTA', 'EM_ANDAMENTO', 'CONCLUIDA', 'CANCELADA')),
    id_veiculo INTEGER NOT NULL,
    
    FOREIGN KEY (id_veiculo) REFERENCES veiculos(id_veiculo)
        ON DELETE RESTRICT,
    CONSTRAINT chk_datas CHECK (data_conclusao IS NULL OR data_conclusao >= data_emissao)
);

-- Tabela de Relacionamento: Mecânicos nas Equipes
CREATE TABLE equipe_mecanicos (
    id_equipe INTEGER,
    id_mecanico INTEGER,
    
    PRIMARY KEY (id_equipe, id_mecanico),
    FOREIGN KEY (id_equipe) REFERENCES equipes(id_equipe)
        ON DELETE CASCADE,
    FOREIGN KEY (id_mecanico) REFERENCES mecanicos(id_mecanico)
        ON DELETE CASCADE
);

-- Tabela de Relacionamento: Equipes responsáveis pelas Ordens de Serviço
CREATE TABLE equipe_ordens (
    id_equipe INTEGER,
    id_os INTEGER,
    
    PRIMARY KEY (id_equipe, id_os),
    FOREIGN KEY (id_equipe) REFERENCES equipes(id_equipe)
        ON DELETE CASCADE,
    FOREIGN KEY (id_os) REFERENCES ordens_servico(id_os)
        ON DELETE CASCADE
);

-- Tabela de Relacionamento: Serviços executados nas Ordens de Serviço
CREATE TABLE os_servicos (
    id_os INTEGER,
    id_servico INTEGER,
    quantidade INTEGER DEFAULT 1 CHECK (quantidade > 0),
    
    PRIMARY KEY (id_os, id_servico),
    FOREIGN KEY (id_os) REFERENCES ordens_servico(id_os)
        ON DELETE CASCADE,
    FOREIGN KEY (id_servico) REFERENCES servicos(id_servico)
        ON DELETE RESTRICT
);

-- Tabela de Relacionamento: Peças utilizadas nas Ordens de Serviço
CREATE TABLE os_pecas (
    id_os INTEGER,
    id_peca INTEGER,
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    
    PRIMARY KEY (id_os, id_peca),
    FOREIGN KEY (id_os) REFERENCES ordens_servico(id_os)
        ON DELETE CASCADE,
    FOREIGN KEY (id_peca) REFERENCES pecas(id_peca)
        ON DELETE RESTRICT
);