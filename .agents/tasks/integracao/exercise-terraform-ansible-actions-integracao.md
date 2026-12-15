# Integração — Validar, provisionar e configurar

## Objetivo
Combinar as três ferramentas sem confundir responsabilidades nem abrir sua máquina à internet.

## Quando começar
Depois dos seis exercícios Terraform, Ansible e Actions. Pode usar diretórios separados e um README que conecte as entregas; não precisa reorganizar o repositório inteiro.

## Arquitetura do laboratório
- Terraform gerencia o NGINX containerizado local dos primeiros exercícios.
- Ansible gerencia o NGINX da VM descartável dos exercícios seguintes.
- GitHub Actions valida o código e publica o artefato aprovado; a execução na máquina local é manual.
- Essa separação é intencional para não exigir uma cloud ou um runner com acesso privilegiado à sua rede. Nesta versão, Terraform não provisiona a VM.

## Desafio
1. Defina uma versão de entrega. Faça a página da VM identificar essa versão e associe o artefato ao commit.
2. Faça a CI aprovar Terraform e Ansible antes de publicar o pacote.
3. A partir do commit aprovado, revise o plano e aplique Terraform localmente.
4. Baixe o artefato correspondente e aplique o playbook na VM. Verifique ambos os serviços por HTTP.
5. Faça uma mudança válida e confirme a nova versão na VM.
6. Proponha configuração inválida do NGINX: caso passe na checagem de sintaxe do playbook, prove que a validação no alvo preserva o serviço. Não confunda sintaxe YAML com validade da configuração gerada.
7. Restaure uma versão anterior conhecida e confirme o resultado. Separe rollback de conteúdo/configuração de rollback de dados.
8. Limpe os recursos Terraform e, somente se criada exclusivamente para o laboratório, a VM.

## Aceite
- [ ] Cada ferramenta tem responsabilidade explícita.
- [ ] A entrega aplicada corresponde a um commit aprovado e artefato identificado.
- [ ] Falha controlada não interrompeu o serviço válido; a recuperação foi verificada.
- [ ] Não há secrets em logs/artefatos, portas SSH abertas à internet ou runner privilegiado em PRs.
- [ ] O registro tem apenas o necessário: previsão, comando/resultado, recuperação e limpeza.

## Extensão opcional, não obrigatória
Provisionar a VM com Terraform usando um provider apropriado ao hipervisor local. Faça isso apenas após entender permissões, storage e rede; exporte endereço e usuário como outputs, nunca a chave privada, e use-os para montar o inventário.

## Documentação oficial
- https://developer.hashicorp.com/terraform/cli/commands/plan
- https://docs.ansible.com/ansible/latest/playbook_guide/index.html
- https://docs.github.com/en/actions/using-workflows/storing-workflow-data-as-artifacts
