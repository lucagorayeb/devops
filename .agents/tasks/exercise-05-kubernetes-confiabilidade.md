# Exercício 05 — Kubernetes: da declaração à evidência

## Objetivo
Retomar os exercícios existentes de probes, tuning e PDB com uma aplicação cujo comportamento você consegue controlar.

## Requisitos
- Use um cluster local descartável e namespace dedicado. Trabalhe em `exercises/trilha-devops/05/`.
- Corrija os problemas de schema numa cópia do Deployment antigo. Valide na API e explique selector, labels e hierarquia.
- Implante a imagem da etapa 03 com versão identificável, Service, requests/limits e probes de startup, readiness e liveness justificadas.
- Defina estratégia de rollout e orçamento de término compatíveis com a aplicação. Não trate uma espera fixa em `preStop` como garantia.
- Gere tráfego pelo Service, não por um port-forward preso a um único Pod. Registre caminho, duração, concorrência, total, erros HTTP, erros de transporte e latência p95.
- Teste inicialização lenta, readiness negativa, release com imagem inválida e rollback. Um rollout travado não significa rollback automático.
- Só depois, retome PDB e anti-affinity em múltiplos workers. Analise capacidade para réplicas, surge e manutenção.
- Faça drain apenas em nó descartável, após verificar cargas e armazenamento locais; não use flags destrutivas sem compreender o efeito.

## Critérios de aceite
- [ ] Configuração passa validação de servidor e o estado observado corresponde ao contrato.
- [ ] Readiness retira a instância do tráfego e liveness reinicia apenas no cenário projetado.
- [ ] Há relatório de carga durante rollout e recuperação comprovada da release defeituosa.
- [ ] PDB foi testado via eviction, com limitações explícitas para falhas involuntárias e rollout.
- [ ] Se o ambiente não suporta múltiplos nós, essa parte fica pendente, sem alegar alta disponibilidade.

## Adaptação
Se difícil, use uma réplica e valide cada probe isoladamente. Se dominado, teste conexões persistentes e requisições longas durante rollout e manutenção.

## Documentação oficial
- https://kubernetes.io/docs/concepts/workloads/controllers/deployment/
- https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/
- https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-termination
- https://kubernetes.io/docs/concepts/workloads/pods/disruptions/
- https://kubernetes.io/docs/tasks/administer-cluster/safely-drain-node/
- https://kind.sigs.k8s.io/docs/user/quick-start/
