-- ============================================================================
-- 03_dml_select_consultas.sql
-- Consultas relacionais com INNER JOIN, LEFT JOIN, WHERE, ORDER BY e LIMIT
-- ============================================================================

-- Consulta 1: Painel de chamados ativos (Aberto ou Em Atendimento)
SELECT 
    c.id_chamado,
    c.titulo,
    c.prioridade,
    c.status,
    col.nome_completo AS solicitante,
    dep.nome_departamento AS departamento,
    cat.nome_categoria AS categoria,
    cat.sla_horas_padrao AS sla_horas,
    COALESCE(anl.nome_analista, 'Aguardando Triagem') AS analista_responsavel,
    c.data_hora_abertura
FROM chamado c
INNER JOIN colaborador col ON c.id_colaborador = col.id_colaborador
INNER JOIN departamento dep ON col.id_departamento = dep.id_departamento
INNER JOIN categoria cat ON c.id_categoria = cat.id_categoria
LEFT JOIN analista_suporte anl ON c.id_analista = anl.id_analista
WHERE c.status IN ('Aberto', 'Em Atendimento')
ORDER BY c.data_hora_abertura ASC;

-- Consulta 2: Top 2 chamados concluídos mais recentes com avaliação (LIMIT)
SELECT 
    c.id_chamado,
    c.titulo,
    anl.nome_analista AS analista_atendimento,
    anl.nivel_atendimento,
    av.nota_satisfacao,
    av.comentario_feedback,
    av.data_hora_avaliacao
FROM chamado c
INNER JOIN analista_suporte anl ON c.id_analista = anl.id_analista
INNER JOIN avaliacao av ON c.id_chamado = av.id_chamado
WHERE c.status = 'Concluído'
ORDER BY av.data_hora_avaliacao DESC
LIMIT 2;

-- Consulta 3: Histórico cronológico de interações em chamados críticos
SELECT 
    c.id_chamado,
    c.titulo AS assunto_chamado,
    i.id_interacao,
    i.tipo_interacao,
    anl.nome_analista AS autor_registro,
    i.mensagem,
    i.data_hora_interacao
FROM interacao_atendimento i
INNER JOIN chamado c ON i.id_chamado = c.id_chamado
LEFT JOIN analista_suporte anl ON i.id_analista = anl.id_analista
WHERE c.prioridade = 'Alta'
ORDER BY c.id_chamado ASC, i.data_hora_interacao ASC;

-- Consulta 4: Diretório de colaboradores ativos e seus telefones (Validação 1FN)
SELECT 
    col.matricula,
    col.nome_completo,
    col.cargo,
    dep.nome_departamento,
    tel.tipo_telefone,
    tel.numero_telefone
FROM colaborador col
INNER JOIN departamento dep ON col.id_departamento = dep.id_departamento
INNER JOIN telefone_colaborador tel ON col.id_colaborador = tel.id_colaborador
WHERE col.ativo = TRUE
ORDER BY col.nome_completo ASC, tel.tipo_telefone ASC
LIMIT 3;
