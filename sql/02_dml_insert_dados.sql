-- ============================================================================
-- 02_dml_insert_dados.sql
-- Povoamento respeitando a hierarquia das chaves estrangeiras (Pai -> Filho)
-- ============================================================================

BEGIN;

-- 1. Entidades Independentes
INSERT INTO departamento (nome_departamento, centro_custo, ramal_principal) VALUES
('Recursos Humanos', 'CC-101', '2101'),
('Financeiro e Contabilidade', 'CC-102', '2102'),
('Comercial e Vendas', 'CC-103', '2103'),
('Operações e Logística', 'CC-104', '2104');

INSERT INTO categoria (nome_categoria, descricao_categoria, sla_horas_padrao) VALUES
('Infraestrutura e Rede', 'Falhas de Wi-Fi, VPN, cabeamento e acesso à rede interna', 4),
('Sistemas e ERP', 'Erros em sistemas corporativos, permissões e módulos internos', 8),
('Hardware e Periféricos', 'Manutenção de notebooks, monitores, impressoras e teclados', 24),
('Acessos e Segurança', 'Reset de senha, bloqueio de conta e autenticação MFA', 2);

INSERT INTO analista_suporte (matricula_analista, nome_analista, nivel_atendimento, email_analista, especialidade) VALUES
('ANL-001', 'Lucas Mendes Ferreira', 'N1', 'lucas.ferreira@techdesk.com.br', 'Suporte Geral e Acessos'),
('ANL-002', 'Camila Rocha Azevedo', 'N2', 'camila.azevedo@techdesk.com.br', 'Redes, VPN e Infraestrutura'),
('ANL-003', 'Rafael Nogueira Lima', 'N3', 'rafael.lima@techdesk.com.br', 'Sistemas ERP e Banco de Dados');

-- 2. Colaboradores (FK: id_departamento)
INSERT INTO colaborador (id_departamento, email_corporativo, matricula, cargo, ativo, nome_completo) VALUES
(1, 'mariana.silva@empresa.com.br', 'COL-1001', 'Analista de RH', TRUE, 'Mariana Costa da Silva'),
(2, 'carlos.eduardo@empresa.com.br', 'COL-1002', 'Coordenador Financeiro', TRUE, 'Carlos Eduardo Santos'),
(3, 'fernanda.alves@empresa.com.br', 'COL-1003', 'Executiva de Contas', TRUE, 'Fernanda Oliveira Alves'),
(4, 'roberto.dias@empresa.com.br', 'COL-1004', 'Supervisor de Logística', TRUE, 'Roberto Almeida Dias');

-- 3. Telefones (1FN - FK: id_colaborador)
INSERT INTO telefone_colaborador (id_colaborador, numero_telefone, tipo_telefone) VALUES
(1, '(21) 99811-2233', 'Celular Corporativo'),
(1, '(21) 3500-2101', 'Ramal Direto'),
(2, '(21) 99744-5566', 'Celular Corporativo'),
(3, '(21) 99633-7788', 'WhatsApp Comercial');

-- 4. Chamados (FKs: id_colaborador, id_analista, id_categoria)
INSERT INTO chamado (id_colaborador, id_analista, id_categoria, titulo, descricao_problema, data_hora_abertura, data_hora_conclusao, prioridade, status, solucao_tecnica) VALUES
(2, 2, 1, 'Queda intermitente na conexão VPN', 'Ao tentar acessar o servidor financeiro remotamente via VPN, a conexão cai a cada 5 minutos.', '2026-11-25 09:15:00', '2026-11-25 11:40:00', 'Alta', 'Concluído', 'Atualizado certificado do cliente VPN e redefinido perfil de roteamento de rede do usuário.'),
(1, 1, 4, 'Bloqueio de conta após troca de senha', 'Usuário bloqueado no portal corporativo após três tentativas incorretas de login.', '2026-11-26 14:00:00', '2026-11-26 14:35:00', 'Média', 'Concluído', 'Desbloqueio realizado no Active Directory e reconfiguração do token MFA concluída.'),
(3, 3, 2, 'Erro ao gerar relatório de comissões no ERP', 'O módulo comercial retorna erro de timeout ao exportar o fechamento mensal.', '2026-11-28 10:20:00', NULL, 'Alta', 'Em Atendimento', NULL),
(4, NULL, 3, 'Monitor secundário não dá vídeo', 'Cabo HDMI conectado na docking station, mas a segunda tela permanece sem sinal.', '2026-11-29 08:50:00', NULL, 'Baixa', 'Aberto', NULL);

-- 5. Interações e Avaliações (FKs: id_chamado, id_analista)
INSERT INTO interacao_atendimento (id_chamado, id_analista, data_hora_interacao, mensagem, tipo_interacao) VALUES
(1, 2, '2026-11-25 09:30:00', 'Iniciado diagnóstico remoto nos logs do cliente VPN.', 'Diagnóstico Técnico'),
(1, 2, '2026-11-25 11:35:00', 'Certificado renovado e conexão estabilizada. Solicitada validação do usuário.', 'Resolução'),
(3, 3, '2026-11-28 11:00:00', 'Analisando consulta SQL do relatório de comissões em ambiente de homologação.', 'Andamento');

INSERT INTO avaliacao (id_chamado, nota_satisfacao, comentario_feedback, data_hora_avaliacao) VALUES
(1, 5, 'Atendimento muito rápido e problema resolvido antes do prazo.', '2026-11-25 12:10:00'),
(2, 4, 'Suporte ágil no desbloqueio do acesso.', '2026-11-26 15:00:00');

COMMIT;
