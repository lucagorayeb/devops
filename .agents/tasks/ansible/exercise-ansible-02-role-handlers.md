# Ansible 02 — Role, templates e alterações seguras

## Objetivo
Reutilizar a configuração e evitar que uma alteração inválida derrube o servidor.

## Pré-requisito
Ansible 01 concluído e VM descartável disponível. Trabalhe em `exercises/ansible/02/`.

## Desafio
1. Transforme a configuração em uma role com tasks, defaults, templates e handlers.
2. Parametrize conteúdo da página e uma opção do servidor. Use grupos de inventário para valores de ambientes.
3. Faça uma mudança de configuração notificar um handler, sem reload em toda execução.
4. Valide a configuração candidata antes de substituir a válida. Pesquise a opção `validate` do módulo template e a sintaxe de teste do NGINX.
5. Provoque erro de configuração controlado numa cópia do template. A aplicação deve falhar sem substituir a configuração válida nem interromper o serviço.
6. Corrija a entrada e repita. Observe quando o handler executa e confirme a mudança por HTTP.
7. Repita sem alterações e verifique idempotência.
8. Crie um arquivo com segredo fictício protegido por Ansible Vault e use `no_log` onde necessário. Não armazene a senha do Vault no Git; não inclua esse segredo na página.

## Aceite
- [ ] A role pode ser reutilizada apenas mudando variáveis.
- [ ] Sem mudança, não há reload; com configuração válida alterada, o handler é executado.
- [ ] A configuração inválida é rejeitada e o serviço permanece utilizável.
- [ ] O segredo fictício não aparece em texto aberto no repositório nem nos logs.

## Entrega mínima
Recaps das execuções, teste HTTP durante a falha e breve explicação de idempotência versus execução bem-sucedida.

## Documentação oficial
- https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_reuse_roles.html
- https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_handlers.html
- https://docs.ansible.com/ansible/latest/collections/ansible/builtin/template_module.html
- https://docs.ansible.com/ansible/latest/vault_guide/index.html
- https://nginx.org/en/docs/switches.html
