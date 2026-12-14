# GitHub Actions 01 — Uma PR que pode falhar

## Objetivo
Criar CI que detecta um defeito real em vez de apenas imprimir mensagens.

## Ambiente e segurança
- Use um repositório de laboratório seu e confira a disponibilidade/cobrança de minutos da sua conta.
- Este repositório ignora `.github/`. Verifique o rastreamento com `git check-ignore -v` e `git ls-files`; ajuste somente o necessário, sem incluir arquivos indiscriminadamente.
- Não use credenciais de cloud, acesso à VM nem secrets neste exercício.

## Desafio
1. Configure um workflow para pull requests e execução manual.
2. Faça checkout, instale versões explícitas das ferramentas e valide apenas seus exercícios, não todos os exemplos de terceiros.
3. Execute `terraform fmt -check` e `terraform validate` nas raízes locais. Prepare providers com inicialização sem backend quando apropriado; não execute apply.
4. Execute `ansible-playbook --syntax-check` com inventário de teste e sem conectar à VM.
5. Use permissões mínimas, timeout e actions externas fixadas por SHA completo. Não use `pull_request_target` para executar código da PR.
6. Envie uma PR com erro intencional de sintaxe e observe a falha. Corrija e confirme o sucesso.
7. Se sua conta/repositório permitir, torne o check obrigatório para merge; caso contrário, registre essa parte como não testada.

## Aceite
- [ ] A PR ruim falha pelo defeito previsto, não por problema de instalação ou rede.
- [ ] A correção faz o check passar sem ignorar códigos de saída.
- [ ] O workflow está realmente no Git e sua execução identifica o commit.
- [ ] Você distingue “check falhou” de “GitHub bloqueou o merge”.

## Documentação oficial
- https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions
- https://docs.github.com/en/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions
- https://developer.hashicorp.com/terraform/cli/commands/validate
- https://docs.ansible.com/ansible/latest/cli/ansible-playbook.html
