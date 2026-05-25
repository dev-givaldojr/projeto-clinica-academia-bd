-- ===========================================
-- PROJETO DE DOCUMENTAÇÃO TÉCNICA - BANCO DE DADOS
-- TEMA: Sistemas para Clínicas de Academia
-- ===========================================

CREATE DATABASE IF NOT EXISTS clinica_academia;
USE clinica_academia;

-- ===========================================
-- CRIAÇÃO DAS TABELAS (10 Tabelas)
-- ===========================================


CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    data_nascimento DATE NOT NULL,
    genero CHAR(1),
    telefone VARCHAR(15),
    email VARCHAR(100),
    endereco VARCHAR(200)
);

CREATE TABLE especialidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao TEXT
);

CREATE TABLE profissional (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    crm_cref VARCHAR(20),
    telefone VARCHAR(15),
    especialidade_id INT,
    FOREIGN KEY (especialidade_id) REFERENCES especialidade(id)
);

CREATE TABLE servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    valor DECIMAL(10,2) NOT NULL,
    especialidade_id INT,
    FOREIGN KEY (especialidade_id) REFERENCES especialidade(id)
);

CREATE TABLE sala (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(10) NOT NULL,
    descricao VARCHAR(100),
    capacidade INT
);

CREATE TABLE agendamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL, -- Agendado, Cancelado, Realizado
    cliente_id INT,
    profissional_id INT,
    servico_id INT,
    sala_id INT,
    FOREIGN KEY (cliente_id) REFERENCES cliente(id),
    FOREIGN KEY (profissional_id) REFERENCES profissional(id),
    FOREIGN KEY (servico_id) REFERENCES servico(id),
    FOREIGN KEY (sala_id) REFERENCES sala(id)
);

CREATE TABLE prontuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    data_criacao DATE NOT NULL,
    observacoes_gerais TEXT,
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);

CREATE TABLE registro_clinico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prontuario_id INT NOT NULL,
    agendamento_id INT,
    descricao_atendimento TEXT,
    prescricao TEXT,
    data_registro DATETIME NOT NULL,
    FOREIGN KEY (prontuario_id) REFERENCES prontuario(id),
    FOREIGN KEY (agendamento_id) REFERENCES agendamento(id)
);

CREATE TABLE equipamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),
    data_aquisicao DATE,
    sala_id INT,
    FOREIGN KEY (sala_id) REFERENCES sala(id)
);

CREATE TABLE faturamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    agendamento_id INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,
    status_pagamento VARCHAR(20) NOT NULL, -- Pendente, Pago, Cancelado
    FOREIGN KEY (agendamento_id) REFERENCES agendamento(id)
);

-- ===========================================
-- INSERÇÃO DE DADOS (50 Registros por Tabela)
-- ===========================================

-- Inserindo 50 Clientes
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 1', '111.222.333-01', '1990-01-02', 'F', '81999990001', 'cliente1@email.com', 'Rua Cliente 1, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 2', '111.222.333-02', '1990-01-03', 'M', '81999990002', 'cliente2@email.com', 'Rua Cliente 2, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 3', '111.222.333-03', '1990-01-04', 'F', '81999990003', 'cliente3@email.com', 'Rua Cliente 3, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 4', '111.222.333-04', '1990-01-05', 'M', '81999990004', 'cliente4@email.com', 'Rua Cliente 4, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 5', '111.222.333-05', '1990-01-06', 'F', '81999990005', 'cliente5@email.com', 'Rua Cliente 5, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 6', '111.222.333-06', '1990-01-07', 'M', '81999990006', 'cliente6@email.com', 'Rua Cliente 6, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 7', '111.222.333-07', '1990-01-08', 'F', '81999990007', 'cliente7@email.com', 'Rua Cliente 7, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 8', '111.222.333-08', '1990-01-09', 'M', '81999990008', 'cliente8@email.com', 'Rua Cliente 8, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 9', '111.222.333-09', '1990-01-10', 'F', '81999990009', 'cliente9@email.com', 'Rua Cliente 9, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 10', '111.222.333-10', '1990-01-11', 'M', '81999990010', 'cliente10@email.com', 'Rua Cliente 10, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 11', '111.222.333-11', '1990-01-12', 'F', '81999990011', 'cliente11@email.com', 'Rua Cliente 11, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 12', '111.222.333-12', '1990-01-13', 'M', '81999990012', 'cliente12@email.com', 'Rua Cliente 12, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 13', '111.222.333-13', '1990-01-14', 'F', '81999990013', 'cliente13@email.com', 'Rua Cliente 13, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 14', '111.222.333-14', '1990-01-15', 'M', '81999990014', 'cliente14@email.com', 'Rua Cliente 14, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 15', '111.222.333-15', '1990-01-16', 'F', '81999990015', 'cliente15@email.com', 'Rua Cliente 15, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 16', '111.222.333-16', '1990-01-17', 'M', '81999990016', 'cliente16@email.com', 'Rua Cliente 16, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 17', '111.222.333-17', '1990-01-18', 'F', '81999990017', 'cliente17@email.com', 'Rua Cliente 17, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 18', '111.222.333-18', '1990-01-19', 'M', '81999990018', 'cliente18@email.com', 'Rua Cliente 18, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 19', '111.222.333-19', '1990-01-20', 'F', '81999990019', 'cliente19@email.com', 'Rua Cliente 19, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 20', '111.222.333-20', '1990-01-21', 'M', '81999990020', 'cliente20@email.com', 'Rua Cliente 20, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 21', '111.222.333-21', '1990-01-22', 'F', '81999990021', 'cliente21@email.com', 'Rua Cliente 21, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 22', '111.222.333-22', '1990-01-23', 'M', '81999990022', 'cliente22@email.com', 'Rua Cliente 22, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 23', '111.222.333-23', '1990-01-24', 'F', '81999990023', 'cliente23@email.com', 'Rua Cliente 23, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 24', '111.222.333-24', '1990-01-25', 'M', '81999990024', 'cliente24@email.com', 'Rua Cliente 24, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 25', '111.222.333-25', '1990-01-26', 'F', '81999990025', 'cliente25@email.com', 'Rua Cliente 25, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 26', '111.222.333-26', '1990-01-27', 'M', '81999990026', 'cliente26@email.com', 'Rua Cliente 26, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 27', '111.222.333-27', '1990-01-28', 'F', '81999990027', 'cliente27@email.com', 'Rua Cliente 27, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 28', '111.222.333-28', '1990-01-01', 'M', '81999990028', 'cliente28@email.com', 'Rua Cliente 28, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 29', '111.222.333-29', '1990-01-02', 'F', '81999990029', 'cliente29@email.com', 'Rua Cliente 29, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 30', '111.222.333-30', '1990-01-03', 'M', '81999990030', 'cliente30@email.com', 'Rua Cliente 30, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 31', '111.222.333-31', '1990-01-04', 'F', '81999990031', 'cliente31@email.com', 'Rua Cliente 31, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 32', '111.222.333-32', '1990-01-05', 'M', '81999990032', 'cliente32@email.com', 'Rua Cliente 32, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 33', '111.222.333-33', '1990-01-06', 'F', '81999990033', 'cliente33@email.com', 'Rua Cliente 33, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 34', '111.222.333-34', '1990-01-07', 'M', '81999990034', 'cliente34@email.com', 'Rua Cliente 34, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 35', '111.222.333-35', '1990-01-08', 'F', '81999990035', 'cliente35@email.com', 'Rua Cliente 35, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 36', '111.222.333-36', '1990-01-09', 'M', '81999990036', 'cliente36@email.com', 'Rua Cliente 36, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 37', '111.222.333-37', '1990-01-10', 'F', '81999990037', 'cliente37@email.com', 'Rua Cliente 37, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 38', '111.222.333-38', '1990-01-11', 'M', '81999990038', 'cliente38@email.com', 'Rua Cliente 38, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 39', '111.222.333-39', '1990-01-12', 'F', '81999990039', 'cliente39@email.com', 'Rua Cliente 39, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 40', '111.222.333-40', '1990-01-13', 'M', '81999990040', 'cliente40@email.com', 'Rua Cliente 40, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 41', '111.222.333-41', '1990-01-14', 'F', '81999990041', 'cliente41@email.com', 'Rua Cliente 41, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 42', '111.222.333-42', '1990-01-15', 'M', '81999990042', 'cliente42@email.com', 'Rua Cliente 42, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 43', '111.222.333-43', '1990-01-16', 'F', '81999990043', 'cliente43@email.com', 'Rua Cliente 43, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 44', '111.222.333-44', '1990-01-17', 'M', '81999990044', 'cliente44@email.com', 'Rua Cliente 44, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 45', '111.222.333-45', '1990-01-18', 'F', '81999990045', 'cliente45@email.com', 'Rua Cliente 45, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 46', '111.222.333-46', '1990-01-19', 'M', '81999990046', 'cliente46@email.com', 'Rua Cliente 46, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 47', '111.222.333-47', '1990-01-20', 'F', '81999990047', 'cliente47@email.com', 'Rua Cliente 47, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 48', '111.222.333-48', '1990-01-21', 'M', '81999990048', 'cliente48@email.com', 'Rua Cliente 48, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 49', '111.222.333-49', '1990-01-22', 'F', '81999990049', 'cliente49@email.com', 'Rua Cliente 49, Olinda');
INSERT INTO cliente (nome, cpf, data_nascimento, genero, telefone, email, endereco) VALUES ('Cliente Silva 50', '111.222.333-50', '1990-01-23', 'M', '81999990050', 'cliente50@email.com', 'Rua Cliente 50, Olinda');

-- Inserindo 50 Especialidades
INSERT INTO especialidade (nome, descricao) VALUES ('Nutrição Especialidade 1', 'Descrição da especialidade 1');
INSERT INTO especialidade (nome, descricao) VALUES ('Ortopedia Especialidade 2', 'Descrição da especialidade 2');
INSERT INTO especialidade (nome, descricao) VALUES ('Educação Física Especialidade 3', 'Descrição da especialidade 3');
INSERT INTO especialidade (nome, descricao) VALUES ('Acupuntura Especialidade 4', 'Descrição da especialidade 4');
INSERT INTO especialidade (nome, descricao) VALUES ('Massoterapia Especialidade 5', 'Descrição da especialidade 5');
INSERT INTO especialidade (nome, descricao) VALUES ('Psicologia Esportiva Especialidade 6', 'Descrição da especialidade 6');
INSERT INTO especialidade (nome, descricao) VALUES ('Medicina Esportiva Especialidade 7', 'Descrição da especialidade 7');
INSERT INTO especialidade (nome, descricao) VALUES ('Pilates Especialidade 8', 'Descrição da especialidade 8');
INSERT INTO especialidade (nome, descricao) VALUES ('Cardiologia Especialidade 9', 'Descrição da especialidade 9');
INSERT INTO especialidade (nome, descricao) VALUES ('Fisioterapia Especialidade 10', 'Descrição da especialidade 10');
INSERT INTO especialidade (nome, descricao) VALUES ('Nutrição Especialidade 11', 'Descrição da especialidade 11');
INSERT INTO especialidade (nome, descricao) VALUES ('Ortopedia Especialidade 12', 'Descrição da especialidade 12');
INSERT INTO especialidade (nome, descricao) VALUES ('Educação Física Especialidade 13', 'Descrição da especialidade 13');
INSERT INTO especialidade (nome, descricao) VALUES ('Acupuntura Especialidade 14', 'Descrição da especialidade 14');
INSERT INTO especialidade (nome, descricao) VALUES ('Massoterapia Especialidade 15', 'Descrição da especialidade 15');
INSERT INTO especialidade (nome, descricao) VALUES ('Psicologia Esportiva Especialidade 16', 'Descrição da especialidade 16');
INSERT INTO especialidade (nome, descricao) VALUES ('Medicina Esportiva Especialidade 17', 'Descrição da especialidade 17');
INSERT INTO especialidade (nome, descricao) VALUES ('Pilates Especialidade 18', 'Descrição da especialidade 18');
INSERT INTO especialidade (nome, descricao) VALUES ('Cardiologia Especialidade 19', 'Descrição da especialidade 19');
INSERT INTO especialidade (nome, descricao) VALUES ('Fisioterapia Especialidade 20', 'Descrição da especialidade 20');
INSERT INTO especialidade (nome, descricao) VALUES ('Nutrição Especialidade 21', 'Descrição da especialidade 21');
INSERT INTO especialidade (nome, descricao) VALUES ('Ortopedia Especialidade 22', 'Descrição da especialidade 22');
INSERT INTO especialidade (nome, descricao) VALUES ('Educação Física Especialidade 23', 'Descrição da especialidade 23');
INSERT INTO especialidade (nome, descricao) VALUES ('Acupuntura Especialidade 24', 'Descrição da especialidade 24');
INSERT INTO especialidade (nome, descricao) VALUES ('Massoterapia Especialidade 25', 'Descrição da especialidade 25');
INSERT INTO especialidade (nome, descricao) VALUES ('Psicologia Esportiva Especialidade 26', 'Descrição da especialidade 26');
INSERT INTO especialidade (nome, descricao) VALUES ('Medicina Esportiva Especialidade 27', 'Descrição da especialidade 27');
INSERT INTO especialidade (nome, descricao) VALUES ('Pilates Especialidade 28', 'Descrição da especialidade 28');
INSERT INTO especialidade (nome, descricao) VALUES ('Cardiologia Especialidade 29', 'Descrição da especialidade 29');
INSERT INTO especialidade (nome, descricao) VALUES ('Fisioterapia Especialidade 30', 'Descrição da especialidade 30');
INSERT INTO especialidade (nome, descricao) VALUES ('Nutrição Especialidade 31', 'Descrição da especialidade 31');
INSERT INTO especialidade (nome, descricao) VALUES ('Ortopedia Especialidade 32', 'Descrição da especialidade 32');
INSERT INTO especialidade (nome, descricao) VALUES ('Educação Física Especialidade 33', 'Descrição da especialidade 33');
INSERT INTO especialidade (nome, descricao) VALUES ('Acupuntura Especialidade 34', 'Descrição da especialidade 34');
INSERT INTO especialidade (nome, descricao) VALUES ('Massoterapia Especialidade 35', 'Descrição da especialidade 35');
INSERT INTO especialidade (nome, descricao) VALUES ('Psicologia Esportiva Especialidade 36', 'Descrição da especialidade 36');
INSERT INTO especialidade (nome, descricao) VALUES ('Medicina Esportiva Especialidade 37', 'Descrição da especialidade 37');
INSERT INTO especialidade (nome, descricao) VALUES ('Pilates Especialidade 38', 'Descrição da especialidade 38');
INSERT INTO especialidade (nome, descricao) VALUES ('Cardiologia Especialidade 39', 'Descrição da especialidade 39');
INSERT INTO especialidade (nome, descricao) VALUES ('Fisioterapia Especialidade 40', 'Descrição da especialidade 40');
INSERT INTO especialidade (nome, descricao) VALUES ('Nutrição Especialidade 41', 'Descrição da especialidade 41');
INSERT INTO especialidade (nome, descricao) VALUES ('Ortopedia Especialidade 42', 'Descrição da especialidade 42');
INSERT INTO especialidade (nome, descricao) VALUES ('Educação Física Especialidade 43', 'Descrição da especialidade 43');
INSERT INTO especialidade (nome, descricao) VALUES ('Acupuntura Especialidade 44', 'Descrição da especialidade 44');
INSERT INTO especialidade (nome, descricao) VALUES ('Massoterapia Especialidade 45', 'Descrição da especialidade 45');
INSERT INTO especialidade (nome, descricao) VALUES ('Psicologia Esportiva Especialidade 46', 'Descrição da especialidade 46');
INSERT INTO especialidade (nome, descricao) VALUES ('Medicina Esportiva Especialidade 47', 'Descrição da especialidade 47');
INSERT INTO especialidade (nome, descricao) VALUES ('Pilates Especialidade 48', 'Descrição da especialidade 48');
INSERT INTO especialidade (nome, descricao) VALUES ('Cardiologia Especialidade 49', 'Descrição da especialidade 49');
INSERT INTO especialidade (nome, descricao) VALUES ('Fisioterapia Especialidade 50', 'Descrição da especialidade 50');

-- Inserindo 50 Profissionais
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 1', '222.333.444-01', 'CRM-PE 1001', '81988880001', 2);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 2', '222.333.444-02', 'CRM-PE 1002', '81988880002', 3);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 3', '222.333.444-03', 'CRM-PE 1003', '81988880003', 4);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 4', '222.333.444-04', 'CRM-PE 1004', '81988880004', 5);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 5', '222.333.444-05', 'CRM-PE 1005', '81988880005', 6);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 6', '222.333.444-06', 'CRM-PE 1006', '81988880006', 7);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 7', '222.333.444-07', 'CRM-PE 1007', '81988880007', 8);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 8', '222.333.444-08', 'CRM-PE 1008', '81988880008', 9);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 9', '222.333.444-09', 'CRM-PE 1009', '81988880009', 10);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 10', '222.333.444-10', 'CRM-PE 1010', '81988880010', 11);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 11', '222.333.444-11', 'CRM-PE 1011', '81988880011', 12);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 12', '222.333.444-12', 'CRM-PE 1012', '81988880012', 13);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 13', '222.333.444-13', 'CRM-PE 1013', '81988880013', 14);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 14', '222.333.444-14', 'CRM-PE 1014', '81988880014', 15);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 15', '222.333.444-15', 'CRM-PE 1015', '81988880015', 16);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 16', '222.333.444-16', 'CRM-PE 1016', '81988880016', 17);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 17', '222.333.444-17', 'CRM-PE 1017', '81988880017', 18);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 18', '222.333.444-18', 'CRM-PE 1018', '81988880018', 19);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 19', '222.333.444-19', 'CRM-PE 1019', '81988880019', 20);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 20', '222.333.444-20', 'CRM-PE 1020', '81988880020', 21);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 21', '222.333.444-21', 'CRM-PE 1021', '81988880021', 22);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 22', '222.333.444-22', 'CRM-PE 1022', '81988880022', 23);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 23', '222.333.444-23', 'CRM-PE 1023', '81988880023', 24);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 24', '222.333.444-24', 'CRM-PE 1024', '81988880024', 25);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 25', '222.333.444-25', 'CRM-PE 1025', '81988880025', 26);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 26', '222.333.444-26', 'CRM-PE 1026', '81988880026', 27);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 27', '222.333.444-27', 'CRM-PE 1027', '81988880027', 28);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 28', '222.333.444-28', 'CRM-PE 1028', '81988880028', 29);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 29', '222.333.444-29', 'CRM-PE 1029', '81988880029', 30);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 30', '222.333.444-30', 'CRM-PE 1030', '81988880030', 31);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 31', '222.333.444-31', 'CRM-PE 1031', '81988880031', 32);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 32', '222.333.444-32', 'CRM-PE 1032', '81988880032', 33);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 33', '222.333.444-33', 'CRM-PE 1033', '81988880033', 34);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 34', '222.333.444-34', 'CRM-PE 1034', '81988880034', 35);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 35', '222.333.444-35', 'CRM-PE 1035', '81988880035', 36);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 36', '222.333.444-36', 'CRM-PE 1036', '81988880036', 37);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 37', '222.333.444-37', 'CRM-PE 1037', '81988880037', 38);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 38', '222.333.444-38', 'CRM-PE 1038', '81988880038', 39);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 39', '222.333.444-39', 'CRM-PE 1039', '81988880039', 40);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 40', '222.333.444-40', 'CRM-PE 1040', '81988880040', 41);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 41', '222.333.444-41', 'CRM-PE 1041', '81988880041', 42);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 42', '222.333.444-42', 'CRM-PE 1042', '81988880042', 43);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 43', '222.333.444-43', 'CRM-PE 1043', '81988880043', 44);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 44', '222.333.444-44', 'CRM-PE 1044', '81988880044', 45);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 45', '222.333.444-45', 'CRM-PE 1045', '81988880045', 46);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 46', '222.333.444-46', 'CRM-PE 1046', '81988880046', 47);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 47', '222.333.444-47', 'CRM-PE 1047', '81988880047', 48);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 48', '222.333.444-48', 'CRM-PE 1048', '81988880048', 49);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 49', '222.333.444-49', 'CRM-PE 1049', '81988880049', 50);
INSERT INTO profissional (nome, cpf, crm_cref, telefone, especialidade_id) VALUES ('Profissional 50', '222.333.444-50', 'CRM-PE 1050', '81988880050', 1);

-- Inserindo 50 Servicos
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 1', 'Atendimento padrão 1', 52.5, 2);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 2', 'Atendimento padrão 2', 55.0, 3);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 3', 'Atendimento padrão 3', 57.5, 4);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 4', 'Atendimento padrão 4', 60.0, 5);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 5', 'Atendimento padrão 5', 62.5, 6);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 6', 'Atendimento padrão 6', 65.0, 7);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 7', 'Atendimento padrão 7', 67.5, 8);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 8', 'Atendimento padrão 8', 70.0, 9);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 9', 'Atendimento padrão 9', 72.5, 10);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 10', 'Atendimento padrão 10', 75.0, 11);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 11', 'Atendimento padrão 11', 77.5, 12);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 12', 'Atendimento padrão 12', 80.0, 13);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 13', 'Atendimento padrão 13', 82.5, 14);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 14', 'Atendimento padrão 14', 85.0, 15);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 15', 'Atendimento padrão 15', 87.5, 16);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 16', 'Atendimento padrão 16', 90.0, 17);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 17', 'Atendimento padrão 17', 92.5, 18);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 18', 'Atendimento padrão 18', 95.0, 19);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 19', 'Atendimento padrão 19', 97.5, 20);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 20', 'Atendimento padrão 20', 100.0, 21);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 21', 'Atendimento padrão 21', 102.5, 22);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 22', 'Atendimento padrão 22', 105.0, 23);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 23', 'Atendimento padrão 23', 107.5, 24);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 24', 'Atendimento padrão 24', 110.0, 25);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 25', 'Atendimento padrão 25', 112.5, 26);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 26', 'Atendimento padrão 26', 115.0, 27);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 27', 'Atendimento padrão 27', 117.5, 28);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 28', 'Atendimento padrão 28', 120.0, 29);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 29', 'Atendimento padrão 29', 122.5, 30);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 30', 'Atendimento padrão 30', 125.0, 31);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 31', 'Atendimento padrão 31', 127.5, 32);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 32', 'Atendimento padrão 32', 130.0, 33);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 33', 'Atendimento padrão 33', 132.5, 34);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 34', 'Atendimento padrão 34', 135.0, 35);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 35', 'Atendimento padrão 35', 137.5, 36);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 36', 'Atendimento padrão 36', 140.0, 37);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 37', 'Atendimento padrão 37', 142.5, 38);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 38', 'Atendimento padrão 38', 145.0, 39);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 39', 'Atendimento padrão 39', 147.5, 40);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 40', 'Atendimento padrão 40', 150.0, 41);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 41', 'Atendimento padrão 41', 152.5, 42);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 42', 'Atendimento padrão 42', 155.0, 43);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 43', 'Atendimento padrão 43', 157.5, 44);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 44', 'Atendimento padrão 44', 160.0, 45);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 45', 'Atendimento padrão 45', 162.5, 46);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 46', 'Atendimento padrão 46', 165.0, 47);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 47', 'Atendimento padrão 47', 167.5, 48);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 48', 'Atendimento padrão 48', 170.0, 49);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 49', 'Atendimento padrão 49', 172.5, 50);
INSERT INTO servico (nome, descricao, valor, especialidade_id) VALUES ('Serviço de Saúde 50', 'Atendimento padrão 50', 175.0, 1);

-- Inserindo 50 Salas
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S001', 'Sala de Atendimento 1', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S002', 'Sala de Atendimento 2', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S003', 'Sala de Atendimento 3', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S004', 'Sala de Atendimento 4', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S005', 'Sala de Atendimento 5', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S006', 'Sala de Atendimento 6', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S007', 'Sala de Atendimento 7', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S008', 'Sala de Atendimento 8', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S009', 'Sala de Atendimento 9', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S010', 'Sala de Atendimento 10', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S011', 'Sala de Atendimento 11', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S012', 'Sala de Atendimento 12', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S013', 'Sala de Atendimento 13', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S014', 'Sala de Atendimento 14', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S015', 'Sala de Atendimento 15', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S016', 'Sala de Atendimento 16', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S017', 'Sala de Atendimento 17', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S018', 'Sala de Atendimento 18', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S019', 'Sala de Atendimento 19', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S020', 'Sala de Atendimento 20', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S021', 'Sala de Atendimento 21', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S022', 'Sala de Atendimento 22', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S023', 'Sala de Atendimento 23', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S024', 'Sala de Atendimento 24', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S025', 'Sala de Atendimento 25', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S026', 'Sala de Atendimento 26', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S027', 'Sala de Atendimento 27', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S028', 'Sala de Atendimento 28', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S029', 'Sala de Atendimento 29', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S030', 'Sala de Atendimento 30', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S031', 'Sala de Atendimento 31', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S032', 'Sala de Atendimento 32', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S033', 'Sala de Atendimento 33', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S034', 'Sala de Atendimento 34', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S035', 'Sala de Atendimento 35', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S036', 'Sala de Atendimento 36', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S037', 'Sala de Atendimento 37', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S038', 'Sala de Atendimento 38', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S039', 'Sala de Atendimento 39', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S040', 'Sala de Atendimento 40', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S041', 'Sala de Atendimento 41', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S042', 'Sala de Atendimento 42', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S043', 'Sala de Atendimento 43', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S044', 'Sala de Atendimento 44', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S045', 'Sala de Atendimento 45', 1);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S046', 'Sala de Atendimento 46', 2);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S047', 'Sala de Atendimento 47', 3);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S048', 'Sala de Atendimento 48', 4);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S049', 'Sala de Atendimento 49', 5);
INSERT INTO sala (numero, descricao, capacidade) VALUES ('S050', 'Sala de Atendimento 50', 1);

-- Inserindo 50 Agendamentos
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-02 14:00:00', 'Realizado', 1, 1, 1, 1);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-03 14:00:00', 'Realizado', 2, 2, 2, 2);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-04 14:00:00', 'Agendado', 3, 3, 3, 3);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-05 14:00:00', 'Realizado', 4, 4, 4, 4);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-06 14:00:00', 'Realizado', 5, 5, 5, 5);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-07 14:00:00', 'Agendado', 6, 6, 6, 6);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-08 14:00:00', 'Realizado', 7, 7, 7, 7);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-09 14:00:00', 'Realizado', 8, 8, 8, 8);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-10 14:00:00', 'Agendado', 9, 9, 9, 9);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-11 14:00:00', 'Realizado', 10, 10, 10, 10);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-12 14:00:00', 'Realizado', 11, 11, 11, 11);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-13 14:00:00', 'Agendado', 12, 12, 12, 12);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-14 14:00:00', 'Realizado', 13, 13, 13, 13);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-15 14:00:00', 'Realizado', 14, 14, 14, 14);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-16 14:00:00', 'Agendado', 15, 15, 15, 15);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-17 14:00:00', 'Realizado', 16, 16, 16, 16);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-18 14:00:00', 'Realizado', 17, 17, 17, 17);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-19 14:00:00', 'Agendado', 18, 18, 18, 18);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-20 14:00:00', 'Realizado', 19, 19, 19, 19);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-21 14:00:00', 'Realizado', 20, 20, 20, 20);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-22 14:00:00', 'Agendado', 21, 21, 21, 21);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-23 14:00:00', 'Realizado', 22, 22, 22, 22);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-24 14:00:00', 'Realizado', 23, 23, 23, 23);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-25 14:00:00', 'Agendado', 24, 24, 24, 24);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-26 14:00:00', 'Realizado', 25, 25, 25, 25);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-27 14:00:00', 'Realizado', 26, 26, 26, 26);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-28 14:00:00', 'Agendado', 27, 27, 27, 27);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-29 14:00:00', 'Realizado', 28, 28, 28, 28);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-30 14:00:00', 'Realizado', 29, 29, 29, 29);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-01 14:00:00', 'Agendado', 30, 30, 30, 30);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-02 14:00:00', 'Realizado', 31, 31, 31, 31);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-03 14:00:00', 'Realizado', 32, 32, 32, 32);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-04 14:00:00', 'Agendado', 33, 33, 33, 33);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-05 14:00:00', 'Realizado', 34, 34, 34, 34);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-06 14:00:00', 'Realizado', 35, 35, 35, 35);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-07 14:00:00', 'Agendado', 36, 36, 36, 36);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-08 14:00:00', 'Realizado', 37, 37, 37, 37);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-09 14:00:00', 'Realizado', 38, 38, 38, 38);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-10 14:00:00', 'Agendado', 39, 39, 39, 39);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-11 14:00:00', 'Realizado', 40, 40, 40, 40);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-12 14:00:00', 'Realizado', 41, 41, 41, 41);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-13 14:00:00', 'Agendado', 42, 42, 42, 42);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-14 14:00:00', 'Realizado', 43, 43, 43, 43);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-15 14:00:00', 'Realizado', 44, 44, 44, 44);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-16 14:00:00', 'Agendado', 45, 45, 45, 45);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-17 14:00:00', 'Realizado', 46, 46, 46, 46);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-18 14:00:00', 'Realizado', 47, 47, 47, 47);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-19 14:00:00', 'Agendado', 48, 48, 48, 48);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-20 14:00:00', 'Realizado', 49, 49, 49, 49);
INSERT INTO agendamento (data_hora, status, cliente_id, profissional_id, servico_id, sala_id) VALUES ('2026-06-21 14:00:00', 'Realizado', 50, 50, 50, 50);

-- Inserindo 50 Prontuários
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (1, '2026-01-02', 'Prontuário criado para acompanhamento 1');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (2, '2026-01-03', 'Prontuário criado para acompanhamento 2');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (3, '2026-01-04', 'Prontuário criado para acompanhamento 3');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (4, '2026-01-05', 'Prontuário criado para acompanhamento 4');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (5, '2026-01-06', 'Prontuário criado para acompanhamento 5');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (6, '2026-01-07', 'Prontuário criado para acompanhamento 6');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (7, '2026-01-08', 'Prontuário criado para acompanhamento 7');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (8, '2026-01-09', 'Prontuário criado para acompanhamento 8');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (9, '2026-01-10', 'Prontuário criado para acompanhamento 9');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (10, '2026-01-11', 'Prontuário criado para acompanhamento 10');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (11, '2026-01-12', 'Prontuário criado para acompanhamento 11');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (12, '2026-01-13', 'Prontuário criado para acompanhamento 12');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (13, '2026-01-14', 'Prontuário criado para acompanhamento 13');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (14, '2026-01-15', 'Prontuário criado para acompanhamento 14');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (15, '2026-01-16', 'Prontuário criado para acompanhamento 15');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (16, '2026-01-17', 'Prontuário criado para acompanhamento 16');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (17, '2026-01-18', 'Prontuário criado para acompanhamento 17');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (18, '2026-01-19', 'Prontuário criado para acompanhamento 18');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (19, '2026-01-20', 'Prontuário criado para acompanhamento 19');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (20, '2026-01-21', 'Prontuário criado para acompanhamento 20');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (21, '2026-01-22', 'Prontuário criado para acompanhamento 21');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (22, '2026-01-23', 'Prontuário criado para acompanhamento 22');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (23, '2026-01-24', 'Prontuário criado para acompanhamento 23');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (24, '2026-01-25', 'Prontuário criado para acompanhamento 24');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (25, '2026-01-26', 'Prontuário criado para acompanhamento 25');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (26, '2026-01-27', 'Prontuário criado para acompanhamento 26');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (27, '2026-01-28', 'Prontuário criado para acompanhamento 27');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (28, '2026-01-01', 'Prontuário criado para acompanhamento 28');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (29, '2026-01-02', 'Prontuário criado para acompanhamento 29');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (30, '2026-01-03', 'Prontuário criado para acompanhamento 30');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (31, '2026-01-04', 'Prontuário criado para acompanhamento 31');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (32, '2026-01-05', 'Prontuário criado para acompanhamento 32');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (33, '2026-01-06', 'Prontuário criado para acompanhamento 33');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (34, '2026-01-07', 'Prontuário criado para acompanhamento 34');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (35, '2026-01-08', 'Prontuário criado para acompanhamento 35');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (36, '2026-01-09', 'Prontuário criado para acompanhamento 36');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (37, '2026-01-10', 'Prontuário criado para acompanhamento 37');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (38, '2026-01-11', 'Prontuário criado para acompanhamento 38');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (39, '2026-01-12', 'Prontuário criado para acompanhamento 39');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (40, '2026-01-13', 'Prontuário criado para acompanhamento 40');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (41, '2026-01-14', 'Prontuário criado para acompanhamento 41');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (42, '2026-01-15', 'Prontuário criado para acompanhamento 42');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (43, '2026-01-16', 'Prontuário criado para acompanhamento 43');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (44, '2026-01-17', 'Prontuário criado para acompanhamento 44');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (45, '2026-01-18', 'Prontuário criado para acompanhamento 45');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (46, '2026-01-19', 'Prontuário criado para acompanhamento 46');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (47, '2026-01-20', 'Prontuário criado para acompanhamento 47');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (48, '2026-01-21', 'Prontuário criado para acompanhamento 48');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (49, '2026-01-22', 'Prontuário criado para acompanhamento 49');
INSERT INTO prontuario (cliente_id, data_criacao, observacoes_gerais) VALUES (50, '2026-01-23', 'Prontuário criado para acompanhamento 50');

-- Inserindo 50 Registros Clínicos
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (1, 1, 'Atendimento realizado sem intercorrências 1', 'Prescrição de exercícios 1', '2026-06-02 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (2, 2, 'Atendimento realizado sem intercorrências 2', 'Prescrição de exercícios 2', '2026-06-03 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (3, 3, 'Atendimento realizado sem intercorrências 3', 'Prescrição de exercícios 3', '2026-06-04 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (4, 4, 'Atendimento realizado sem intercorrências 4', 'Prescrição de exercícios 4', '2026-06-05 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (5, 5, 'Atendimento realizado sem intercorrências 5', 'Prescrição de exercícios 5', '2026-06-06 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (6, 6, 'Atendimento realizado sem intercorrências 6', 'Prescrição de exercícios 6', '2026-06-07 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (7, 7, 'Atendimento realizado sem intercorrências 7', 'Prescrição de exercícios 7', '2026-06-08 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (8, 8, 'Atendimento realizado sem intercorrências 8', 'Prescrição de exercícios 8', '2026-06-09 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (9, 9, 'Atendimento realizado sem intercorrências 9', 'Prescrição de exercícios 9', '2026-06-10 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (10, 10, 'Atendimento realizado sem intercorrências 10', 'Prescrição de exercícios 10', '2026-06-11 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (11, 11, 'Atendimento realizado sem intercorrências 11', 'Prescrição de exercícios 11', '2026-06-12 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (12, 12, 'Atendimento realizado sem intercorrências 12', 'Prescrição de exercícios 12', '2026-06-13 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (13, 13, 'Atendimento realizado sem intercorrências 13', 'Prescrição de exercícios 13', '2026-06-14 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (14, 14, 'Atendimento realizado sem intercorrências 14', 'Prescrição de exercícios 14', '2026-06-15 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (15, 15, 'Atendimento realizado sem intercorrências 15', 'Prescrição de exercícios 15', '2026-06-16 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (16, 16, 'Atendimento realizado sem intercorrências 16', 'Prescrição de exercícios 16', '2026-06-17 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (17, 17, 'Atendimento realizado sem intercorrências 17', 'Prescrição de exercícios 17', '2026-06-18 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (18, 18, 'Atendimento realizado sem intercorrências 18', 'Prescrição de exercícios 18', '2026-06-19 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (19, 19, 'Atendimento realizado sem intercorrências 19', 'Prescrição de exercícios 19', '2026-06-20 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (20, 20, 'Atendimento realizado sem intercorrências 20', 'Prescrição de exercícios 20', '2026-06-21 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (21, 21, 'Atendimento realizado sem intercorrências 21', 'Prescrição de exercícios 21', '2026-06-22 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (22, 22, 'Atendimento realizado sem intercorrências 22', 'Prescrição de exercícios 22', '2026-06-23 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (23, 23, 'Atendimento realizado sem intercorrências 23', 'Prescrição de exercícios 23', '2026-06-24 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (24, 24, 'Atendimento realizado sem intercorrências 24', 'Prescrição de exercícios 24', '2026-06-25 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (25, 25, 'Atendimento realizado sem intercorrências 25', 'Prescrição de exercícios 25', '2026-06-26 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (26, 26, 'Atendimento realizado sem intercorrências 26', 'Prescrição de exercícios 26', '2026-06-27 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (27, 27, 'Atendimento realizado sem intercorrências 27', 'Prescrição de exercícios 27', '2026-06-28 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (28, 28, 'Atendimento realizado sem intercorrências 28', 'Prescrição de exercícios 28', '2026-06-29 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (29, 29, 'Atendimento realizado sem intercorrências 29', 'Prescrição de exercícios 29', '2026-06-30 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (30, 30, 'Atendimento realizado sem intercorrências 30', 'Prescrição de exercícios 30', '2026-06-01 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (31, 31, 'Atendimento realizado sem intercorrências 31', 'Prescrição de exercícios 31', '2026-06-02 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (32, 32, 'Atendimento realizado sem intercorrências 32', 'Prescrição de exercícios 32', '2026-06-03 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (33, 33, 'Atendimento realizado sem intercorrências 33', 'Prescrição de exercícios 33', '2026-06-04 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (34, 34, 'Atendimento realizado sem intercorrências 34', 'Prescrição de exercícios 34', '2026-06-05 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (35, 35, 'Atendimento realizado sem intercorrências 35', 'Prescrição de exercícios 35', '2026-06-06 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (36, 36, 'Atendimento realizado sem intercorrências 36', 'Prescrição de exercícios 36', '2026-06-07 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (37, 37, 'Atendimento realizado sem intercorrências 37', 'Prescrição de exercícios 37', '2026-06-08 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (38, 38, 'Atendimento realizado sem intercorrências 38', 'Prescrição de exercícios 38', '2026-06-09 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (39, 39, 'Atendimento realizado sem intercorrências 39', 'Prescrição de exercícios 39', '2026-06-10 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (40, 40, 'Atendimento realizado sem intercorrências 40', 'Prescrição de exercícios 40', '2026-06-11 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (41, 41, 'Atendimento realizado sem intercorrências 41', 'Prescrição de exercícios 41', '2026-06-12 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (42, 42, 'Atendimento realizado sem intercorrências 42', 'Prescrição de exercícios 42', '2026-06-13 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (43, 43, 'Atendimento realizado sem intercorrências 43', 'Prescrição de exercícios 43', '2026-06-14 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (44, 44, 'Atendimento realizado sem intercorrências 44', 'Prescrição de exercícios 44', '2026-06-15 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (45, 45, 'Atendimento realizado sem intercorrências 45', 'Prescrição de exercícios 45', '2026-06-16 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (46, 46, 'Atendimento realizado sem intercorrências 46', 'Prescrição de exercícios 46', '2026-06-17 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (47, 47, 'Atendimento realizado sem intercorrências 47', 'Prescrição de exercícios 47', '2026-06-18 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (48, 48, 'Atendimento realizado sem intercorrências 48', 'Prescrição de exercícios 48', '2026-06-19 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (49, 49, 'Atendimento realizado sem intercorrências 49', 'Prescrição de exercícios 49', '2026-06-20 15:00:00');
INSERT INTO registro_clinico (prontuario_id, agendamento_id, descricao_atendimento, prescricao, data_registro) VALUES (50, 50, 'Atendimento realizado sem intercorrências 50', 'Prescrição de exercícios 50', '2026-06-21 15:00:00');

-- Inserindo 50 Equipamentos
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 1', 'Musculação', '2025-01-02', 1);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 2', 'Cardio', '2025-01-03', 2);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 3', 'Musculação', '2025-01-04', 3);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 4', 'Cardio', '2025-01-05', 4);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 5', 'Musculação', '2025-01-06', 5);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 6', 'Cardio', '2025-01-07', 6);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 7', 'Musculação', '2025-01-08', 7);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 8', 'Cardio', '2025-01-09', 8);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 9', 'Musculação', '2025-01-10', 9);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 10', 'Cardio', '2025-01-11', 10);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 11', 'Musculação', '2025-01-12', 11);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 12', 'Cardio', '2025-01-13', 12);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 13', 'Musculação', '2025-01-14', 13);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 14', 'Cardio', '2025-01-15', 14);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 15', 'Musculação', '2025-01-16', 15);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 16', 'Cardio', '2025-01-17', 16);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 17', 'Musculação', '2025-01-18', 17);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 18', 'Cardio', '2025-01-19', 18);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 19', 'Musculação', '2025-01-20', 19);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 20', 'Cardio', '2025-01-21', 20);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 21', 'Musculação', '2025-01-22', 21);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 22', 'Cardio', '2025-01-23', 22);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 23', 'Musculação', '2025-01-24', 23);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 24', 'Cardio', '2025-01-25', 24);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 25', 'Musculação', '2025-01-26', 25);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 26', 'Cardio', '2025-01-27', 26);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 27', 'Musculação', '2025-01-28', 27);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 28', 'Cardio', '2025-01-01', 28);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 29', 'Musculação', '2025-01-02', 29);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 30', 'Cardio', '2025-01-03', 30);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 31', 'Musculação', '2025-01-04', 31);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 32', 'Cardio', '2025-01-05', 32);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 33', 'Musculação', '2025-01-06', 33);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 34', 'Cardio', '2025-01-07', 34);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 35', 'Musculação', '2025-01-08', 35);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 36', 'Cardio', '2025-01-09', 36);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 37', 'Musculação', '2025-01-10', 37);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 38', 'Cardio', '2025-01-11', 38);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 39', 'Musculação', '2025-01-12', 39);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 40', 'Cardio', '2025-01-13', 40);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 41', 'Musculação', '2025-01-14', 41);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 42', 'Cardio', '2025-01-15', 42);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 43', 'Musculação', '2025-01-16', 43);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 44', 'Cardio', '2025-01-17', 44);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 45', 'Musculação', '2025-01-18', 45);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 46', 'Cardio', '2025-01-19', 46);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 47', 'Musculação', '2025-01-20', 47);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 48', 'Cardio', '2025-01-21', 48);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 49', 'Musculação', '2025-01-22', 49);
INSERT INTO equipamento (nome, tipo, data_aquisicao, sala_id) VALUES ('Equipamento 50', 'Cardio', '2025-01-23', 50);

-- Inserindo 50 Faturamentos
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (1, 52.5, '2026-07-02', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (2, 55.0, '2026-07-03', '2026-06-03', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (3, 57.5, '2026-07-04', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (4, 60.0, '2026-07-05', '2026-06-05', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (5, 62.5, '2026-07-06', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (6, 65.0, '2026-07-07', '2026-06-07', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (7, 67.5, '2026-07-08', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (8, 70.0, '2026-07-09', '2026-06-09', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (9, 72.5, '2026-07-10', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (10, 75.0, '2026-07-11', '2026-06-11', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (11, 77.5, '2026-07-12', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (12, 80.0, '2026-07-13', '2026-06-13', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (13, 82.5, '2026-07-14', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (14, 85.0, '2026-07-15', '2026-06-15', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (15, 87.5, '2026-07-16', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (16, 90.0, '2026-07-17', '2026-06-17', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (17, 92.5, '2026-07-18', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (18, 95.0, '2026-07-19', '2026-06-19', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (19, 97.5, '2026-07-20', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (20, 100.0, '2026-07-21', '2026-06-21', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (21, 102.5, '2026-07-22', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (22, 105.0, '2026-07-23', '2026-06-23', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (23, 107.5, '2026-07-24', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (24, 110.0, '2026-07-25', '2026-06-25', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (25, 112.5, '2026-07-26', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (26, 115.0, '2026-07-27', '2026-06-27', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (27, 117.5, '2026-07-28', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (28, 120.0, '2026-07-01', '2026-06-01', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (29, 122.5, '2026-07-02', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (30, 125.0, '2026-07-03', '2026-06-03', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (31, 127.5, '2026-07-04', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (32, 130.0, '2026-07-05', '2026-06-05', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (33, 132.5, '2026-07-06', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (34, 135.0, '2026-07-07', '2026-06-07', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (35, 137.5, '2026-07-08', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (36, 140.0, '2026-07-09', '2026-06-09', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (37, 142.5, '2026-07-10', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (38, 145.0, '2026-07-11', '2026-06-11', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (39, 147.5, '2026-07-12', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (40, 150.0, '2026-07-13', '2026-06-13', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (41, 152.5, '2026-07-14', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (42, 155.0, '2026-07-15', '2026-06-15', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (43, 157.5, '2026-07-16', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (44, 160.0, '2026-07-17', '2026-06-17', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (45, 162.5, '2026-07-18', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (46, 165.0, '2026-07-19', '2026-06-19', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (47, 167.5, '2026-07-20', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (48, 170.0, '2026-07-21', '2026-06-21', 'Pago');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (49, 172.5, '2026-07-22', NULL, 'Pendente');
INSERT INTO faturamento (agendamento_id, valor_total, data_vencimento, data_pagamento, status_pagamento) VALUES (50, 175.0, '2026-07-23', '2026-06-23', 'Pago');

-- ===========================================
-- 15 SELECT SIMPLES
-- ===========================================

SELECT * FROM cliente;
SELECT nome, cpf FROM cliente;
SELECT * FROM especialidade;
SELECT nome FROM especialidade;
SELECT * FROM profissional;
SELECT nome, crm_cref FROM profissional;
SELECT * FROM servico;
SELECT nome, valor FROM servico;
SELECT * FROM sala;
SELECT numero, capacidade FROM sala;
SELECT * FROM agendamento;
SELECT data_hora, status FROM agendamento;
SELECT * FROM prontuario;
SELECT * FROM equipamento;
SELECT * FROM faturamento;

-- ===========================================
-- 15 SELECT COM WHERE
-- ===========================================

SELECT * FROM cliente WHERE genero = 'F';
SELECT nome, email FROM cliente WHERE id > 25;
SELECT * FROM especialidade WHERE nome LIKE 'Fisioterapia%';
SELECT * FROM profissional WHERE especialidade_id = 1;
SELECT nome FROM profissional WHERE nome LIKE 'Profissional 1%';
SELECT * FROM servico WHERE valor > 100.00;
SELECT * FROM servico WHERE valor < 70.00;
SELECT * FROM sala WHERE capacidade >= 3;
SELECT * FROM agendamento WHERE status = 'Agendado';
SELECT * FROM agendamento WHERE data_hora > '2026-06-15';
SELECT * FROM prontuario WHERE cliente_id = 10;
SELECT * FROM registro_clinico WHERE agendamento_id = 5;
SELECT * FROM equipamento WHERE tipo = 'Musculação';
SELECT * FROM faturamento WHERE status_pagamento = 'Pendente';
SELECT * FROM faturamento WHERE valor_total > 150.00;

-- ===========================================
-- 10 JOINs
-- ===========================================

SELECT p.nome AS profissional, e.nome AS especialidade FROM profissional p JOIN especialidade e ON p.especialidade_id = e.id;
SELECT s.nome AS servico, e.nome AS especialidade FROM servico s JOIN especialidade e ON s.especialidade_id = e.id;
SELECT a.data_hora, c.nome AS cliente FROM agendamento a JOIN cliente c ON a.cliente_id = c.id;
SELECT a.data_hora, p.nome AS profissional FROM agendamento a JOIN profissional p ON a.profissional_id = p.id;
SELECT a.data_hora, s.nome AS servico FROM agendamento a JOIN servico s ON a.servico_id = s.id;
SELECT a.data_hora, sa.numero AS sala FROM agendamento a JOIN sala sa ON a.sala_id = sa.id;
SELECT pr.data_criacao, c.nome AS cliente FROM prontuario pr JOIN cliente c ON pr.cliente_id = c.id;
SELECT rc.descricao_atendimento, pr.observacoes_gerais FROM registro_clinico rc JOIN prontuario pr ON rc.prontuario_id = pr.id;
SELECT e.nome AS equipamento, s.numero AS sala FROM equipamento e JOIN sala s ON e.sala_id = s.id;
SELECT f.valor_total, c.nome AS cliente FROM faturamento f JOIN agendamento a ON f.agendamento_id = a.id JOIN cliente c ON a.cliente_id = c.id;

-- ===========================================
-- 3 FUNÇÕES DE CADA (COUNT, SUM, AVG) - Total 9
-- ===========================================

-- COUNT
SELECT COUNT(*) AS total_clientes FROM cliente;
SELECT especialidade_id, COUNT(*) AS qtd_profissionais FROM profissional GROUP BY especialidade_id;
SELECT status, COUNT(*) AS qtd_agendamentos FROM agendamento GROUP BY status;
-- SUM
SELECT SUM(valor_total) AS faturamento_total FROM faturamento WHERE status_pagamento = 'Pago';
SELECT SUM(valor) AS soma_servicos FROM servico;
SELECT c.nome, SUM(f.valor_total) AS total_gasto FROM faturamento f JOIN agendamento a ON f.agendamento_id = a.id JOIN cliente c ON a.cliente_id = c.id GROUP BY c.nome LIMIT 5;
-- AVG
SELECT AVG(valor) AS media_valor_servicos FROM servico;
SELECT AVG(valor_total) AS ticket_medio_faturamento FROM faturamento;
SELECT especialidade_id, AVG(valor) AS media_valor_por_especialidade FROM servico GROUP BY especialidade_id;

-- ===========================================
-- 10 UPDATEs
-- ===========================================

UPDATE cliente SET telefone = '81900000001' WHERE id = 1;
UPDATE especialidade SET descricao = 'Descrição Atualizada' WHERE id = 2;
UPDATE profissional SET crm_cref = 'CRM-PE 9999' WHERE id = 3;
UPDATE servico SET valor = 199.90 WHERE id = 4;
UPDATE sala SET capacidade = 10 WHERE id = 5;
UPDATE agendamento SET status = 'Cancelado' WHERE id = 6;
UPDATE prontuario SET observacoes_gerais = 'Paciente evoluiu bem' WHERE id = 7;
UPDATE registro_clinico SET prescricao = 'Manter exercícios leves' WHERE id = 8;
UPDATE equipamento SET tipo = 'Funcional' WHERE id = 9;
UPDATE faturamento SET status_pagamento = 'Pago', data_pagamento = '2026-06-25' WHERE id = 9;

-- ===========================================
-- 10 DELETEs
-- ===========================================

-- Excluindo registros filhos primeiro para evitar erro de Foreign Key
DELETE FROM faturamento WHERE id = 46;
DELETE FROM faturamento WHERE id = 47;
DELETE FROM faturamento WHERE id = 48;
DELETE FROM faturamento WHERE id = 49;
DELETE FROM faturamento WHERE id = 50;
-- Excluindo equipamentos (não possuem filhos vinculados para deletar neste momento)
DELETE FROM equipamento WHERE id = 46;
DELETE FROM equipamento WHERE id = 47;
DELETE FROM equipamento WHERE id = 48;
DELETE FROM equipamento WHERE id = 49;
DELETE FROM equipamento WHERE id = 50;