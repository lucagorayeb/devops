# Exercício 07 — Infraestrutura reproduzível e acesso mínimo

## Objetivo
Evoluir `terraform_estudos/main.tf` e provar controles de acesso. Não há necessidade de cloud paga.

## Requisitos
- Crie uma configuração própria em `exercises/trilha-devops/07/`, com o provider Docker já estudado ou outro alvo local justificado.
- Use variáveis, outputs, restrições de versão e lockfile de dependências. Não versione state, planos sensíveis ou credenciais.
- Explique `init`, `fmt`, `validate`, `plan`, `apply` e o papel do state. Registre o segundo plano após aplicar.
- Produza drift controlado em um recurso exclusivo do laboratório e explique a reconciliação proposta antes de aplicá-la.
- Documente o risco de duas pessoas alterarem o mesmo state e a necessidade de backend com locking adequado; não simule concorrência destrutiva sobre state valioso.
- No namespace da etapa 05, crie uma identidade de aplicação com RBAC mínimo. Demonstre uma operação autorizada e outra negada.
- Restrinja tráfego entre aplicação e dependência com NetworkPolicy. Verifique se o plugin de rede aplica as políticas; aceitação do YAML não prova enforcement.
- Revise permissões e exposição externa, sem usar segredos reais.

## Critérios de aceite
- [ ] Após aplicar, o próximo plano não propõe alterações inesperadas.
- [ ] Drift aparece no plano e foi reconciliado com evidências.
- [ ] Há teste positivo e negativo de RBAC e de rede.
- [ ] O state tem local e proteção documentados; há procedimento de recuperação, sem exclusão improvisada.
- [ ] A remoção afeta somente recursos explicitamente criados no laboratório.

## Adaptação
Se difícil, complete primeiro o ciclo Terraform local e depois o controle de acesso. Se dominado, separe ambientes e explique isolamento de state, blast radius e revisão de planos.

## Documentação oficial
- https://developer.hashicorp.com/terraform/cli/commands
- https://developer.hashicorp.com/terraform/language/state
- https://developer.hashicorp.com/terraform/language/state/locking
- https://developer.hashicorp.com/terraform/language/files/dependency-lock
- https://kubernetes.io/docs/reference/access-authn-authz/rbac/
- https://kubernetes.io/docs/concepts/services-networking/network-policies/
