# Exercício 08 — Entregar, operar e recuperar um serviço com dados

## Objetivo
Integrar as etapas anteriores em um projeto que demonstre engenharia de entrega e operação, não apenas instalação de ferramentas.

## Requisitos
- Integre sua aplicação, proxy/TLS, CI, infraestrutura declarada, observabilidade e um PostgreSQL com dados fictícios.
- Documente arquitetura, dependências, riscos, versões, procedimento de entrega e rollback. Não force componentes sem justificar a necessidade.
- Defina RPO e RTO de laboratório antes do teste. RPO mede perda aceitável de dados; RTO mede tempo para restaurar o serviço.
- Gere dados identificáveis e faça backup consistente. Armazene-o fora do volume que será usado para simular a falha.
- Restaure em uma instância separada e prove integridade por consultas e comportamento da aplicação, não apenas pela existência de um arquivo.
- Teste uma release defeituosa e um cenário de indisponibilidade de dados. Falhas destrutivas só podem atingir cópias descartáveis, após validar o backup.
- Explique quando rollback de imagem não desfaz uma migração de banco e proponha uma estratégia compatível de evolução de schema.
- Registre tempos, perda observada, alertas, mitigação e limites. Mantenha instruções de limpeza e inventário de recursos.

## Critérios de aceite
- [ ] Uma nova instalação funciona a partir da documentação.
- [ ] A CI rejeita uma regressão e a release válida é rastreável.
- [ ] O alerta detecta impacto e o runbook orienta a recuperação.
- [ ] A restauração comprovou dados recuperados e RPO/RTO observados.
- [ ] Há comparação entre metas e resultados, incluindo metas não atingidas.
- [ ] O projeto contém ao menos uma decisão arquitetural com alternativas e trade-offs.

## Adaptação
Se difícil, prove primeiro backup e restore do banco isolado. Se dominado, repita o ensaio a partir de ambiente novo sem consultar o histórico do terminal.

## Documentação oficial
- https://www.postgresql.org/docs/current/backup.html
- https://www.postgresql.org/docs/current/backup-dump.html
- https://sre.google/workbook/incident-response/
- https://sre.google/workbook/postmortem-culture/

## Depois desta etapa
Escolha a próxima lacuna pelas evidências: Linux e rede mais profundos, colaboração/revisão de mudanças, GitOps, segurança de supply chain ou uma única cloud. Cloud deve incluir IAM, redes, custos e recuperação; não apenas repetir o deploy em uma máquina paga.
