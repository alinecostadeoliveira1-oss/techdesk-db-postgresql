# TechDesk_DB — Sistema de Gestão de Chamados e Suporte Técnico (PostgreSQL)

Implementação física, povoamento, consultas relacionais e manutenção condicional do banco de dados **TechDesk_DB**, modelado e normalizado até a Terceira Forma Normal (3FN) utilizando **PostgreSQL** em ambiente cloud **Neon Serverless**.

---

## 📌 Visão Geral do Projeto

O **TechDesk_DB** representa a camada de dados de um sistema corporativo de *Service Desk* / Suporte Técnico Interno. A arquitetura foi projetada para controlar todo o ciclo de vida dos chamados técnicos: abertura pelos colaboradores, triagem por nível de atendimento (N1, N2 e N3), histórico cronológico de interações técnicas, controle de SLA por categoria e avaliação de satisfação pós-atendimento.

### Decisões de Modelagem (Normalização 3FN)
* **Primeira Forma Normal (1FN):** Os telefones dos colaboradores foram isolados na tabela `telefone_colaborador`, eliminando atributos multivalorados e garantindo atomicidade.
* **Segunda e Terceira Formas Normais (2FN e 3FN):** Uso de chaves primárias simples (`INT GENERATED ALWAYS AS IDENTITY`) em todas as 8 entidades, removendo dependências parciais e transitivas.
* **Integridade Referencial e Regras de Negócio:**
  * Chamados recém-abertos permitem `id_analista` nulo (`NULL`) até o momento da triagem.
  * Relacionamento `1:0..1` entre `chamado` e `avaliacao` garantido via restrição `UNIQUE` em `avaliacao.id_chamado`.
  * Validação de domínio via `CHECK` na nota de satisfação (`1` a `5`).

---

## 🗂️ Estrutura do Banco de Dados

| Nível | Tabela | Chave Primária (`PK`) | Chaves Estrangeiras (`FK`) | Descrição |
| :--- | :--- | :--- | :--- | :--- |
| **1 (Pai)** | `departamento` | `id_departamento` | — | Setores solicitantes e centros de custo |
| **1 (Pai)** | `categoria` | `id_categoria` | — | Classificação de incidentes e SLA padrão |
| **1 (Pai)** | `analista_suporte` | `id_analista` | — | Equipe técnica de suporte (N1, N2, N3) |
| **2 (Filha)** | `colaborador` | `id_colaborador` | `id_departamento` | Colaboradores internos solicitantes |
| **3 (Filha)** | `telefone_colaborador` | `id_telefone` | `id_colaborador` | Contatos telefónicos/ramais (1FN) |
| **3 (Filha)** | `chamado` | `id_chamado` | `id_colaborador`, `id_analista`, `id_categoria` | Registo principal de tickets e soluções |
| **4 (Filha)** | `interacao_atendimento` | `id_interacao` | `id_chamado`, `id_analista` | Histórico de tratativas técnicas |
| **4 (Filha)** | `avaliacao` | `id_avaliacao` | `id_chamado` (`UNIQUE`) | Pesquisa de satisfação do atendimento |

---

## 🛠️ Tecnologias Utilizadas

* **SGBD:** PostgreSQL 17
* **Infraestrutura Cloud:** Neon Serverless Postgres (`AWS South America East 1 — São Paulo`)
* **Linguagem:** SQL (DDL, DML e DQL)

---

## 🚀 Ordem de Execução dos Scripts

Para preservar as restrições de integridade referencial (`PRIMARY KEY` e `FOREIGN KEY`), execute os ficheiros da pasta `sql/` na seguinte sequência:

1. **`sql/01_ddl_create_tables.sql`** — Criação das 8 tabelas obedecendo à hierarquia de dependências.
2. **`sql/02_dml_insert_dados.sql`** — Carga inicial de dados (`INSERT`) das entidades independentes para as dependentes dentro de transação explícita (`BEGIN` / `COMMIT`).
3. **`sql/03_dml_select_consultas.sql`** — Consultas exploratórias com `INNER JOIN`, `LEFT JOIN`, `WHERE`, `ORDER BY` e `LIMIT`.
4. **`sql/04_dml_update_delete.sql`** — Atualizações e exclusões condicionais com cláusula `WHERE` restritiva e remoção segura na ordem **Filho → Pai**.

---

## 📁 Organização do Repositório

```text
techdesk-db-postgresql/
├── docs/
│   ├── modelo_logico_der.png
│   └── evidencia_consultas_neon.png
├── sql/
│   ├── 01_ddl_create_tables.sql
│   ├── 02_dml_insert_dados.sql
│   ├── 03_dml_select_consultas.sql
│   └── 04_dml_update_delete.sql
└── README.md
---
```

## 📊 Evidências de Execução (PostgreSQL / Neon)

### 1. Painel de Chamados Ativos (JOINs e Tratamento de Nulos)
![Painel de Chamados Ativos](docs/select_1_chamados_ativos.jpg)

### 2. Top 2 Chamados Concluídos com Avaliação (ORDER BY e LIMIT)
![Avaliações de Atendimento](docs/select_2_avaliacoes.jpg)

### 3. Histórico Cronológico de Interações Técnicas
![Interações Técnicas](docs/select_3_interacoes.jpg)

### 4. Diretório de Colaboradores e Telefones (Validação 1FN)
![Diretório de Colaboradores](docs/select_4_colaboradores.jpg)
