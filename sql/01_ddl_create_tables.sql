-- ============================================================================
-- 01_ddl_create_tables.sql
-- Projeto: TechDesk_DB (Sistema de Gestão de Chamados e Suporte Técnico)
-- SGBD: PostgreSQL (Neon Serverless) | Normalização: 3FN
-- ============================================================================

CREATE TABLE departamento (
    id_departamento   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_departamento VARCHAR(100) NOT NULL,
    centro_custo      VARCHAR(20)  NOT NULL,
    ramal_principal   VARCHAR(15)
);

CREATE TABLE categoria (
    id_categoria        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_categoria      VARCHAR(80)  NOT NULL,
    descricao_categoria VARCHAR(255),
    sla_horas_padrao    INT          NOT NULL
);

CREATE TABLE analista_suporte (
    id_analista        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    matricula_analista VARCHAR(20)  NOT NULL UNIQUE,
    nome_analista      VARCHAR(120) NOT NULL,
    nivel_atendimento  VARCHAR(20)  NOT NULL,
    email_analista     VARCHAR(120) NOT NULL UNIQUE,
    especialidade      VARCHAR(80)
);

CREATE TABLE colaborador (
    id_colaborador    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_departamento   INT          NOT NULL,
    email_corporativo VARCHAR(120) NOT NULL UNIQUE,
    matricula         VARCHAR(20)  NOT NULL UNIQUE,
    cargo             VARCHAR(80)  NOT NULL,
    ativo             BOOLEAN      NOT NULL DEFAULT TRUE,
    nome_completo     VARCHAR(120) NOT NULL,
    CONSTRAINT fk_colab_depto FOREIGN KEY (id_departamento)
        REFERENCES departamento (id_departamento)
);

CREATE TABLE telefone_colaborador (
    id_telefone     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_colaborador  INT         NOT NULL,
    numero_telefone VARCHAR(20) NOT NULL,
    tipo_telefone   VARCHAR(20) NOT NULL,
    CONSTRAINT fk_tel_colab FOREIGN KEY (id_colaborador)
        REFERENCES colaborador (id_colaborador)
);

CREATE TABLE chamado (
    id_chamado          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_colaborador      INT          NOT NULL,
    id_analista         INT,
    id_categoria        INT          NOT NULL,
    titulo              VARCHAR(150) NOT NULL,
    descricao_problema  TEXT         NOT NULL,
    data_hora_abertura  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_hora_conclusao TIMESTAMP,
    prioridade          VARCHAR(20)  NOT NULL,
    status              VARCHAR(30)  NOT NULL,
    solucao_tecnica     TEXT,
    CONSTRAINT fk_chamado_colab FOREIGN KEY (id_colaborador)
        REFERENCES colaborador (id_colaborador),
    CONSTRAINT fk_chamado_analista FOREIGN KEY (id_analista)
        REFERENCES analista_suporte (id_analista),
    CONSTRAINT fk_chamado_cat FOREIGN KEY (id_categoria)
        REFERENCES categoria (id_categoria)
);

CREATE TABLE interacao_atendimento (
    id_interacao        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_chamado          INT         NOT NULL,
    id_analista         INT,
    data_hora_interacao TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    mensagem            TEXT        NOT NULL,
    tipo_interacao      VARCHAR(30) NOT NULL,
    CONSTRAINT fk_inter_chamado FOREIGN KEY (id_chamado)
        REFERENCES chamado (id_chamado),
    CONSTRAINT fk_inter_analista FOREIGN KEY (id_analista)
        REFERENCES analista_suporte (id_analista)
);

CREATE TABLE avaliacao (
    id_avaliacao        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_chamado          INT       NOT NULL UNIQUE,
    nota_satisfacao     INT       NOT NULL CHECK (nota_satisfacao BETWEEN 1 AND 5),
    comentario_feedback TEXT,
    data_hora_avaliacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_aval_chamado FOREIGN KEY (id_chamado)
        REFERENCES chamado (id_chamado)
);
