# Framework de Segurança da Informação

## Não se protege o que não se conhece

- Tudo que está no parque de máquinas deve ser conhecido.

- Tudo que está na rede deve ser conhecido. 

- Na rede ou no parque de máquinas só deve ter aquilo que é essencial para a empresa.
O que for diferente disso dever ser removido para evitar falhas ou riscos 
desnecessários.

**O que deve ser feito?**

- Inventariar todos os dispositivos na rede.
- Registrar todos os softwares utilizados.
- Manter o inventário automatizado e atualizado.
- Detectar dispositivo desconhecido ativamente.
- Utilizar o invertário como gestão de vulnerabilidades.

## Segurança na empresa

- Possuir um firewall adequado para a rede.
- Possuir e manter um firewall bem dimensionado para a quantidade
de dispositivos e throughput da rede.
- Criar e dar manutenção na regras em conformidade com as boas práticas de 
segurança.

**O que deve ser feito?**

- Possuir um firewall dimensionado corretamente quanto à carga
da rede e número de dispositivos.
- Auditar periodicamente todas as regras  e serviços expostos.
- Permitir conexões remotas exclusivamente via VPN, com duplo fator 
de autenticação.
- Realizar análises preventivas e preditivas de regras do firewall e mantê-lo 
atualizado.
- Manter gerenciamento de mudanças documentado com auto, data e justificativa.

## Gerenciamento de antívirus

- Monitorar as ameaças em tempo real.
- Acompanhar diariamente as ameaças.
- Impedir a existência de dispositivos sem proteção
ativa no parque de TI.

**O que deve ser feito?**

- Possuir solução de antivírus com gerenciamento centralizado 
que impede alterações pelo usuário.
- Rotinas automáticas de verificação e varredura configuradas e 
executadas conforme política.
- Dispositivos sem comunicação com o painel de gerenciamento 
devem ser identificados e tratados.
- Existir regras claras para exceções e estas devem ser auditadas periodicamente.
- Ações automáticas com alertas para o time de segurança.

## Proteção de Email

- Proteger a camada de aplicação para o email.
- Bloquear vírus e infecções via email.
- Atuar para prevenir ataques de phishing.
- Gerenciar e alertar para credenciais e senhas vazadas.

**O que deve ser feito?**

- Possuir um sistema de proteção contra malware, spam e anexos maliciosos 
configurado e ativo.
- Possuir mecanismos de detecção e bloqueio de tentativas de phising.
- Utilizar criptografia em trânsito(TLS) e ativar DKIN/DMARC/SPF.
- Possuir processo documentado para gerenciamento de listas permissivas e 
restritivas.
- Possuir relatórios de quarentena acessíveis e revisados.

## Gerenciamento de Atualizações de software

- Atualizar sistemas operacionais e demais softwares
- Possuir apenas sistemas operacionais licenciados
- Possuir apenas software de aplicações licenciados
- Impedir ativamente o uso de aplicações piratas, crackeadas e/ou hackeadas.

**O que deve ser feito?**

- Existir política ou rotina formal de verificação e aplicação de 
atualizações em sistemas operacionais.
- Existir processo de atualização centralizado, automatizado e com 
visibilidade para a equipe de TI.
- Testar as atualizações previamente antes de serem aplicadas em 
ambientes críticos.
- Identificar dispositivos desatualizados e tratá-los como prioridade.
- Aplicar as atualizações com base em avaliação de criticidade e 
risco das vulnerabilidades.

## Backup

- Fazer backups com regularidade
- Manter, pelo menos um backup, fora das 
estrutura de rede e externo da empresa.
- Verificar regularmente a integridade dos arquivos de 
backup.
- Acompanhar em tempo real o status do backup.
- Efetuar tester frequentes de recuperação.

**O que deve ser feito?**

- Definir rotina para a realização de backup regulares.
- Armazenar os backups em local distinto da infraestrutura
principal, preferencialmente na nuvem.
- Realizar testes de restauração periódicos para garantir 
sua integridade.
- Criar política de retenção e versionamento de backups 
baseada em criticidade e tempo de retenção.
- Ter mecanismos de monitoramento e notificação automáticas 
de falhas ou alertas de backup.

>> Backup 3,2,1:

- Esse padrão de backup consiste em ter 3 backups de segurança, em dois 
ambientes distintos e ter um backup fora da rede, como na nuvem.

## Políticas de acesso

- Definir política de acesso.
- Limitar acesso de acordo com a função do colaborador.
- Fazer a gertão deos acessos constantemente, analisando 
e atuando sobre necessidades que podem variar.
- Manter o processo de desligamento e efetuar a remoção imediatamente
dos acessos de colaboradores que não estiverem mais na empresa.

**O que deve ser feito?**

- Possuir política de controle de acesso bem definida, clara e de 
conhecimento de todos.
- Implementar controles baseados no princípio do privilégio mínimo 
e separação de funções.
- Utilizar autenticação forte com identidade única para usuário.
- Revogar imediatamente os acessos de colaboradores desligados ou 
transferidos.
- Garantir os uso de senhas complexas, seguras e não compromentidas.

## Gestão de Pessoas

- Capacitar e conscientizar constantemente os colaboradores.
- Capacitar e conscientizar constantemente terceiros e parceiros,
se necessário.
- Fazer divulgações e workshops sobre segurança.
- Criar procedimentos e alinhamentos entre todas as áreas de empresa e,
em especial, o departamento de RH.

**O que deve ser feito?**

- Capacitar continuamente todos os colaboradores e terceiros 
sobre segurança da informação.
- Criar e manter informação documentada.
- Avaliar regurlamente o nível de conhecimento dos colaboradores
sobre riscos cibernéticos.
- Estabelecer integração formal entre RH e TI para a gestão da segurança
da informação.
- Divulgar orientações sobre fraudes financeiras, como boletos 
falsos, a colaboradores e clientes.

## Fazer o gerenciamento de tickets

- Fazer o monitoramento, gestão e acompanhamento ativo de 
tickets.
- Possuir e praticar gerenciamento de prioridades baseadas 
em risco e SLA (Service Level Agreement).
- Organizar e distribuir as responsabilidades entre os responsáveis pela TI.
- Criar procedimentos de inteligência de ameaça, evidenciando tendências e
antecipando soluções.

**O que deve ser feito?**

- Utilizar sistema formal para registro e acompanhamento
de tickets e incidentes.
- Definir e monitorar SLAs para o tempo de resposta e resolução
de tickets.
- Priorizar tickets com base em critérios de impacto, urgência e 
criticidade.
- Registrar evidências e ações tomadas e durante a análise e resposta
a incidentes.
- Analisar tendências de tickets para identificar falhas recorrentes 
e riscos.