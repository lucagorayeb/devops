# Exercício 04 — CI que impede regressões

## Objetivo
Substituir a demonstração de mensagens por validação efetiva do seu trabalho.

## Requisitos
- Crie uma esteira para os artefatos próprios das etapas anteriores, sem exigir que todos os exemplos de cursos passem.
- Confirme se o workflow está rastreado pelo Git, considerando a regra `.github/` no `.gitignore`. Não force a inclusão de toda a pasta sem revisar seu conteúdo.
- Execute testes da automação e da aplicação, análise estática e build do container. Não faça deploy de produção.
- Configure permissões mínimas; não exponha secrets a código de contribuições não confiáveis.
- Fixe actions externas por SHA completo e documente como atualizar essas referências.
- Em uma branch de laboratório, introduza um defeito real e mostre qual verificação falha. Depois corrija e repita.
- Descreva o que é CI, continuous delivery e continuous deployment no contexto da sua esteira.

## Critérios de aceite
- [ ] Um teste negativo falha pelo motivo esperado, sem mascarar códigos de saída.
- [ ] A execução corrigida passa e identifica o commit e o artefato construído.
- [ ] Logs não contêm segredos.
- [ ] A documentação distingue “workflow executou” de “merge está protegido”: bloqueio de merge exige regras de branch configuradas e verificadas.
- [ ] Sem acesso a um remoto, a execução local fica registrada como parcial, não como prova de execução no GitHub.

## Adaptação
Se difícil, automatize primeiro um único teste. Se dominado, acrescente teste de integração com o proxy e preserve os logs de falha como artefatos.

## Documentação oficial
- https://docs.github.com/en/actions/concepts/workflows-and-actions/continuous-integration
- https://docs.github.com/en/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions
- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches
