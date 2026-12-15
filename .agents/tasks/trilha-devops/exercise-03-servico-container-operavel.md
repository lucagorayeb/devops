# Exercício 03 — Um serviço que pode ser operado

## Objetivo
Criar uma aplicação mínima para estudar comportamento operacional. Escolha Python ou Go; não é necessário um sistema de negócio complexo.

## Requisitos
- Trabalhe em `exercises/trilha-devops/03/`. Exponha resposta com versão e identidade da instância, readiness e liveness com semânticas distintas.
- Permita simular inicialização lenta e indisponibilidade temporária de uma dependência fictícia.
- Explique por que a indisponibilidade de uma dependência não deve necessariamente falhar a liveness e provocar reinícios em cascata.
- Produza logs com horário, nível e identificador de requisição, sem dados sensíveis.
- Implemente tratamento de término e um endpoint de trabalho demorado para testar requisições em andamento.
- Construa uma imagem com dependências fixadas, usuário não root e contexto de build sem segredos. Registre o identificador da imagem.
- Escreva testes dos endpoints e do encerramento; separe testes rápidos de testes que dependem do container.

## Critérios de aceite
- [ ] A instância não recebe aceite de readiness antes de estar pronta.
- [ ] Falha da dependência afeta readiness conforme o contrato, sem confundir com falha irrecuperável do processo.
- [ ] Uma requisição em andamento termina dentro do orçamento de shutdown definido.
- [ ] O processo funciona sem root e os logs permitem correlacionar uma requisição.
- [ ] Outra pessoa consegue construir e testar a imagem pelas instruções.

## Adaptação
Se difícil, comece com resposta de versão e teste unitário. Se dominado, compare término normal e término forçado, documentando o trabalho perdido.

## Documentação oficial
- https://docs.docker.com/build/building/best-practices/
- https://docs.docker.com/reference/dockerfile/
- https://docs.python.org/3/library/signal.html
- https://pkg.go.dev/net/http
- https://pkg.go.dev/os/signal
