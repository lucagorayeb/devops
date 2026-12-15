# Sua trajetória e trilha prática de DevOps

## Avaliação baseada no repositório

Esta análise considera o histórico de commits de maio a setembro de 2026 e os arquivos locais disponíveis durante a revisão. Não é uma avaliação do seu desempenho profissional. Não executei aplicações, scripts ou clusters; checkboxes e anotações não equivalem a resultados reproduzidos.

### Sua evolução

1. **Maio — automação e operação Linux.** O histórico registra verificação de serviços, Bash, lockfiles e backups. Em `scripts/bash_scripts/` você explora processos, logs, sinais, argumentos e tratamento de erros. É uma base relevante: DevOps exige entender o que a automação está fazendo ao sistema.
2. **Julho e agosto — integração contínua.** Os commits mostram experimentação repetida com workflows. `ci_cd/ci_cd.md` demonstra estudo de testes e pequenas mudanças. Ainda falta demonstrar uma esteira que impeça uma alteração defeituosa de avançar.
3. **Setembro — redes, TLS e proxy reverso.** O laboratório em `exercises/exercise-reverse-proxy-tls/` conecta isolamento de backends, balanceamento, certificados e cabeçalhos. É um avanço de comandos isolados para um sistema com componentes que interagem.
4. **Depois — Kubernetes e fundamentos distribuídos.** Há exercícios de probes, rollout, PDB e anti-affinity, além de anotações sobre arquitetura e disponibilidade. Você começou a perguntar não apenas “como subir”, mas “como continuar atendendo quando algo muda ou quebra”.

**Minha leitura:** você está construindo uma base de operação e automação, com experimentação inicial em entrega e orquestração. Não é honesto inferir senioridade por quantidade de arquivos. Há material de cursos em `docker/` e `kubernetes/devops-directive-kubernetes-course/`; sua presença não comprova implementação independente.

### Pontos fortes que já aparecem

- Você registra o aprendizado com suas palavras.
- Estuda fundamentos de redes e sistemas, não apenas ferramentas.
- Tenta integrar conhecimentos em laboratórios.
- Reconhece problemas no próprio código em `scripts/bash_scripts/melhorias.md`.
- Já explora temas importantes de confiabilidade: locks, probes e encerramento.

### O que precisa amadurecer, com evidências

| Área | Evidência observada | Próxima competência |
| --- | --- | --- |
| Automação segura | `lockfile.sh` verifica existência antes de criar e agenda remover o lock de uma execução concorrente | Exclusão mútua atômica, propriedade do lock e testes concorrentes |
| Backup | `safe_backup.sh` move o arquivo para o temporário removido ao sair; o trap é registrado depois da operação | Separar artefato persistente de temporário e provar restauração |
| CI | `.github/workflows/treinando.yml` apenas imprime mensagens | Testes, validações e bloqueio de regressões |
| Kubernetes | `nginx-deployment.yaml` contém `metadate`, `espec` e hierarquia incorreta | Validação de schema e estado observado antes de declarar sucesso |
| Evidências | Há checklist de rollout concluído, mas tarefa de tuning ainda sem medição e manifesto atual inválido | Associar aprovação a commit, ambiente e resultados |
| Reprodutibilidade | Compose e Terraform usam imagens sem versão fixa ou `latest` | Versões explícitas e identificação dos artefatos |
| Observabilidade e recuperação | Não identifiquei, nos laboratórios próprios analisados, demonstração completa com SLI, alertas e restore | Medir sintomas do usuário e ensaiar recuperação |

Esses problemas são oportunidades concretas de prática, não um julgamento sobre sua capacidade. Arquivos podem estar em fases diferentes ou não representar o ambiente em execução.

### Ajustes conceituais importantes

- **CI não exige implantar em produção a cada commit.** Integração frequente com validação automatizada é distinta de continuous delivery e continuous deployment.
- **Terraform é uma ferramenta de infraestrutura como código; HCL é uma linguagem de configuração usada por ela.** Usar `main.tf` é convencional, não uma má prática. `init` prepara diretório, providers e backend; não cria a infraestrutura declarada.
- **Três réplicas não garantem alta disponibilidade.** É necessário considerar capacidade, distribuição, dependências e falhas correlacionadas.
- **Zero erros em um teste não prova “zero downtime” universal.** Descreva carga, duração, caminho de rede e limites da observação.
- **`preStop` com espera não resolve sozinho encerramento seguro.** A aplicação precisa tratar sinais, drenar trabalho e respeitar o prazo de término.
- **PDB limita certas disrupções voluntárias via eviction.** Não impede falha física nem controla o rolling update do Deployment.
- **`curl -k` demonstra conexão, não valida confiança no certificado.** O aceite deve incluir verificação de cadeia/confiança e hostname.

## Como esta trilha vai evoluir

Use um único serviço durante a trilha: primeiro um backend existente, depois uma API pequena em Python ou Go. Você não precisa aprender duas linguagens simultaneamente. Faça um exercício por vez, sem prazo obrigatório.

| Ordem | Exercício | Resultado esperado |
| --- | --- | --- |
| 00 | [Diagnóstico e evidências](exercise-00-diagnostico-devops.md) | Saber demonstrar o que funciona e o que ainda não funciona |
| 01 | [Bash, locks e backup](exercise-01-automacao-segura.md) | Automatizar sem perder dados e restaurar com integridade |
| 02 | [Redes e TLS verificáveis](exercise-02-redes-tls-verificaveis.md) | Diagnosticar a cadeia cliente → proxy → backend |
| 03 | [Serviço e container operáveis](exercise-03-servico-container-operavel.md) | Testar, observar e encerrar uma aplicação |
| 04 | [CI como barreira de qualidade](exercise-04-ci-barreira-qualidade.md) | Demonstrar que código defeituoso não avança |
| 05 | [Kubernetes com evidências](exercise-05-kubernetes-confiabilidade.md) | Validar rollout, falhas e rollback sob carga |
| 06 | [Observabilidade e incidentes](exercise-06-observabilidade-incidentes.md) | Detectar impacto e recuperar usando um runbook |
| 07 | [Terraform e acesso mínimo](exercise-07-iac-acesso-minimo.md) | Recriar infraestrutura e comprovar isolamento |
| 08 | [Projeto final e recuperação](exercise-08-projeto-final-recuperacao.md) | Entregar uma mudança e recuperar o serviço com dados |

### Regra de progressão

Avalie cada dimensão de 0 a 2:

1. **Explicação:** consegue justificar decisões e limitações?
2. **Reprodução:** consegue repetir o procedimento a partir de ambiente limpo?
3. **Falha e recuperação:** consegue diagnosticar a falha proposta e recuperar?
4. **Evidências:** testes, saídas e métricas sustentam o resultado?

0 = ausente ou incorreto; 1 = parcial ou dependente de instruções passo a passo; 2 = completo, compreendido e verificável.

- **7–8, sem zero:** avance; acrescente uma variação não ensaiada.
- **5–6:** repita apenas a dimensão fraca, mudando uma variável.
- **0–4 ou qualquer zero:** reduza o cenário a um componente e refaça a base.
- Consultar documentação é esperado. Usar ajuda não invalida o exercício, mas registre onde precisou dela.
- Uma etapa sem evidências permanece **não avaliada**, não “reprovada”.

### Registro para cada entrega

Crie `exercises/trilha-devops/NN/evidencias.md` ao começar a etapa, contendo:

- Commit ou diff avaliado, data, versões e ambiente; diferencie material próprio e de curso.
- Objetivo, hipótese, decisões e comandos usados, sem credenciais.
- Resultado esperado e observado, incluindo falhas.
- Como reproduzir, como desfazer e quais recursos foram criados.
- Evidência de recuperação e autoavaliação nas quatro dimensões.
- Uma dúvida e um próximo experimento.

Ao pedir revisão, envie o caminho da entrega, o diff e os resultados. A próxima dificuldade deve ser escolhida com base nisso; a trilha não se adapta automaticamente e não há avaliação em segundo plano.

## Segurança e escopo

- Use apenas ambientes descartáveis seus, com dados fictícios. Não execute scripts antigos sem revisão.
- Não versione `.env`, chaves privadas, credenciais, kubeconfigs, state ou planos Terraform que possam conter segredos. Não é necessário abrir segredos para fazer os exercícios.
- Observe que `.gitignore` contém `.github/`: confirme com `git check-ignore -v` e `git ls-files` se o workflow desejado está versionado antes de depender dele.
- Não sobrescreva exercícios anteriores: mantenha implementações novas em `exercises/trilha-devops/`.
- Comece localmente. Cloud é uma extensão posterior, com autorização explícita, orçamento, alertas de custo e plano de remoção; alertas não são limites rígidos de gasto.

## Primeiro passo

Comece pelo exercício 00. Seu objetivo imediato não é adicionar outra ferramenta: é demonstrar um sistema pequeno funcionando, explicar uma falha e provar a recuperação.
