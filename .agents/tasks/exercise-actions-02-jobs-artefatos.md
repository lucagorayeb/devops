# GitHub Actions 02 — Jobs, artefatos e execução controlada

## Objetivo
Aprender dependências entre jobs, investigação de falhas e rastreabilidade.

## Pré-requisito
Actions 01 concluído. Não use secrets nem faça deploy para a VM.

## Desafio
1. Crie jobs independentes para Terraform e Ansible, seguidos de um job de empacotamento que depende do sucesso de ambos.
2. Monte uma matriz para validar as duas raízes Terraform de ambientes criadas no exercício 02.
3. Crie um artefato com conteúdo explicitamente selecionado para entrega: role/playbook, inventário de exemplo sem credenciais e um identificador do commit. Exclua state, planos, chaves, `.env` e arquivos Vault desnecessários.
4. Configure retenção curta para artefatos e timeout para jobs.
5. Provoque falha num job e observe quais continuam, falham ou são pulados. Compare com sua previsão.
6. Configure concorrência para cancelar validações antigas da mesma PR. Não generalize essa política para applies ou deploys.
7. Baixe o artefato de uma execução bem-sucedida e confirme conteúdo, commit e possibilidade de uso.
8. Explique por que passar lint/syntax-check não comprova que um playbook funcionará numa VM.

## Aceite
- [ ] A matriz valida ambos os ambientes.
- [ ] Falha de validação impede empacotar uma entrega como aprovada.
- [ ] Artefato contém somente os arquivos esperados e é associado ao commit.
- [ ] O comportamento de dependências e cancelamento foi observado, não apenas declarado.

## Documentação oficial
- https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/using-jobs-in-a-workflow
- https://docs.github.com/en/actions/using-jobs/using-a-matrix-for-your-jobs
- https://docs.github.com/en/actions/using-workflows/storing-workflow-data-as-artifacts
- https://docs.github.com/en/actions/using-jobs/using-concurrency
