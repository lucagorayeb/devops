# Ansible 01 — Configurar um servidor por SSH

## Objetivo
Entender inventário, conexão, módulos, privilégios e idempotência.

## Ambiente e segurança
- Trabalhe em `exercises/ansible/01/`. Use uma VM Linux descartável sua, local, com SSH e gerenciador de pacotes suportado.
- Não use o sistema principal como alvo e não presuma que containers mínimos têm systemd/SSH.
- Se não houver recursos para a VM, registre o bloqueio e faça primeiro Terraform e Actions.
- Use chave SSH fora do repositório. Verifique a identidade do host; não desative globalmente a checagem de host keys.

## Desafio
1. Crie inventário com um grupo `web`, usuário de conexão e endereço da VM.
2. Verifique conectividade com o módulo `ansible.builtin.ping`: descubra por que ele não é o mesmo que ping ICMP.
3. Crie um playbook para instalar NGINX, publicar uma página identificando o ambiente e manter o serviço ativo e habilitado.
4. Use módulos específicos, evitando `shell` para operações que já possuem módulo.
5. Use elevação de privilégios somente nas operações que precisam dela.
6. Execute validação de sintaxe, depois `--check --diff`; observe os limites da simulação numa máquina ainda não configurada.
7. Aplique de verdade, verifique HTTP e repita sem mudar entradas.
8. Altere manualmente apenas a página gerenciada e demonstre a reconciliação pelo Ansible.

## Aceite
- [ ] HTTP retorna a página esperada e o serviço está ativo.
- [ ] A segunda execução sem mudanças apresenta `changed=0`, sem usar artifícios para esconder alterações.
- [ ] A página alterada manualmente é recuperada.
- [ ] Nenhuma chave, senha ou saída sensível foi versionada.

## Documentação oficial
- https://docs.ansible.com/ansible/latest/getting_started/index.html
- https://docs.ansible.com/ansible/latest/inventory_guide/intro_inventory.html
- https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_checkmode.html
- https://docs.ansible.com/ansible/latest/collections/ansible/builtin/index.html
