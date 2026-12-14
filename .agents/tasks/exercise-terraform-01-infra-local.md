# Terraform 01 — Criar, alterar e remover infraestrutura local

## Objetivo
Aprender o ciclo do Terraform sem depender de cloud paga.

## Ambiente e segurança
- Trabalhe em `exercises/terraform/01/`, separado de `terraform_estudos/`.
- Use Docker local com o provider `kreuzwerker/docker`. Docker precisa estar instalado e acessível; não mude permissões do socket indiscriminadamente.
- O arquivo atual `terraform_estudos/main.tf` aponta para AWS. Não o aplique para este exercício; uma instância micro não é garantia de gratuidade.
- Não versione `.terraform/`, state, backups de state ou planos salvos. Versione `.terraform.lock.hcl`.

## Desafio
1. Declare uma imagem NGINX com versão fixa e um container com nome exclusivo do laboratório.
2. Publique uma porta somente na interface de loopback do host.
3. Crie variáveis para nome e porta, validando a faixa da porta. Crie um output com a URL.
4. Execute `init`, `fmt -check`, `validate` e `plan`. Preveja quais recursos serão criados antes de aplicar.
5. Aplique e teste uma resposta HTTP. Rode outro plano sem alterar a configuração.
6. Mude a porta no código: examine o plano e identifique se haverá atualização ou substituição.
7. Remova somente os recursos deste diretório após revisar o plano de destruição.

## Aceite
- [ ] A URL responde; a porta não foi publicada em todas as interfaces.
- [ ] O plano após aplicar não contém mudanças inesperadas.
- [ ] Você identificou corretamente o efeito da mudança da porta.
- [ ] Os recursos do laboratório foram removidos, sem afetar containers preexistentes.

## Entrega mínima
Um `resultado.md` com previsão, saída relevante, resultado HTTP e limpeza. Não precisa de relatório longo.

## Documentação oficial
- https://developer.hashicorp.com/terraform/tutorials/docker-get-started
- https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs
- https://developer.hashicorp.com/terraform/language/values/variables
