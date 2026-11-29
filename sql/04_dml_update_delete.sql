-- ============================================================================
-- 04_dml_update_delete.sql
-- Atualizações e exclusões seguras com cláusula WHERE e integridade referencial
-- ============================================================================

BEGIN;

-- UPDATE 1: Atribuição de analista N1 a chamado aguardando triagem
UPDATE chamado
SET id_analista = 1,
    status      = 'Em Atendimento',
    prioridade  = 'Média'
WHERE id_chamado = 4
  AND status = 'Aberto';

-- UPDATE 2: Conclusão técnica de chamado em andamento
UPDATE chamado
SET status              = 'Concluído',
    data_hora_conclusao = '2026-11-29 14:15:00',
    solucao_tecnica     = 'Criado índice composto na tabela de faturamento e otimizada a consulta de comissões no ERP.'
WHERE id_chamado = 3
  AND status = 'Em Atendimento';

-- UPDATE 3: Atualização de cargo e e-mail corporativo de colaboradora promovida
UPDATE colaborador
SET cargo             = 'Coordenadora de Recursos Humanos',
    email_corporativo = 'mariana.costa@empresa.com.br'
WHERE matricula = 'COL-1001'
  AND ativo = TRUE;

-- DELETE 1: Remoção de ramal secundário desativado (Tabela-filha 1FN)
DELETE FROM telefone_colaborador
WHERE id_telefone = 2
  AND id_colaborador = 1
  AND tipo_telefone = 'Ramal Direto';

-- DELETE 2: Exclusão de avaliação registrada por engano
DELETE FROM avaliacao
WHERE id_avaliacao = 2
  AND id_chamado = 2;

-- DELETE 3: Exclusão controlada respeitando hierarquia (Filho -> Pai)
DELETE FROM interacao_atendimento
WHERE id_interacao = 3
  AND id_chamado = 3;

DELETE FROM chamado
WHERE id_chamado = 3
  AND id_colaborador = 3;

COMMIT;
