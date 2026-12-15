# Exercício 00 — Diagnóstico e evidências

## Objetivo
Estabelecer uma linha de base sem confundir configuração escrita com comportamento verificado. Consulte as regras de avaliação em [trilha-devops.md](trilha-devops.md).

## Requisitos
- Crie `exercises/trilha-devops/00/evidencias.md`. Registre ferramentas disponíveis, versões e limites de memória/CPU, sem instalar ou criar recursos pagos.
- Desenhe o caminho de uma requisição no laboratório de proxy existente: portas do host, listeners do container, DNS e backends.
- Revise estaticamente o Compose, o manifesto `exercises/zero_downtime_deployments/nginx-deployment.yaml` e o workflow atual. Liste hipóteses antes de validar.
- Diferencie YAML sintaticamente válido de objeto aceito pela API Kubernetes. Use `kubectl explain` e validação de servidor quando houver um cluster descartável disponível; sem cluster, registre a parte não testada.
- Execute o laboratório de proxy somente após revisar seus recursos e mounts. Se faltarem ferramentas, registre o bloqueio em vez de declarar aprovação.
- Escolha uma falha reversível em uma cópia do laboratório, registre sintoma, hipótese, evidência, correção e recuperação.

## Critérios de aceite
- [ ] Diagrama corresponde às portas realmente declaradas.
- [ ] Cada achado está classificado como observado, inferido ou não testado.
- [ ] Há evidência de pelo menos uma validação que falhou e da nova validação após correção.
- [ ] Nenhum checklist antigo foi marcado como concluído apenas por existir.
- [ ] Outra pessoa consegue repetir a investigação pelas instruções.

## Adaptação
Se houver dificuldade, limite a análise ao proxy e um backend. Se houver domínio, diagnostique uma falha de DNS separadamente de uma falha HTTP.

## Documentação oficial
- https://docs.docker.com/reference/cli/docker/compose/config/
- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_apply/
- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_explain/
- https://git-scm.com/docs/git-check-ignore
