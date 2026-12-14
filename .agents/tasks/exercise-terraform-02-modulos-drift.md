# Terraform 02 — Módulos, ambientes e drift

## Objetivo
Reutilizar infraestrutura e diagnosticar diferença entre código, state e recursos reais.

## Pré-requisito
Terraform 01 concluído. Use exclusivamente recursos locais descartáveis.

## Desafio
1. Trabalhe em `exercises/terraform/02/`. Extraia a criação do servidor web para um módulo local com entradas e outputs úteis.
2. Crie raízes separadas para `dev` e `stage`, cada uma com state próprio, nomes e portas diferentes. Evite dois states gerenciando o mesmo recurso.
3. Aplique ambos e confirme que podem coexistir.
4. Remova manualmente apenas o container de `dev` para provocar drift.
5. Rode um plano normal: compare sua previsão com a proposta de recuperação e aplique a correção.
6. Confirme que `stage` não foi alterado.
7. Explique brevemente por que `terraform refresh` ou edição manual de state não são necessários para corrigir esse caso.
8. Investigue locking: seu backend tem qual proteção? Qual backend você escolheria para trabalho em equipe? Não execute applies concorrentes como teste.
9. Revise a destruição de cada ambiente e limpe o laboratório.

## Aceite
- [ ] Um módulo atende aos dois ambientes sem duplicar sua implementação.
- [ ] O drift foi detectado e reconciliado; `stage` permaneceu intacto.
- [ ] O plano final de cada ambiente não contém mudanças inesperadas.
- [ ] State, planos e credenciais não estão no Git.

## Entrega mínima
Árvore de diretórios, trecho do plano de recuperação e três decisões: isolamento, versionamento e state/locking.

## Documentação oficial
- https://developer.hashicorp.com/terraform/language/modules/develop
- https://developer.hashicorp.com/terraform/cli/commands/plan
- https://developer.hashicorp.com/terraform/language/state/locking
