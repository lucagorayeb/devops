# Exercício 06 — Observabilidade orientada ao usuário

## Objetivo
Detectar impacto sem depender de alguém perceber que um Pod caiu.

## Requisitos
- Instrumente o serviço da etapa 03 com métricas de requisições, erros e duração; evite labels de cardinalidade ilimitada.
- Use Prometheus e um painel para taxa de tráfego, taxa de erro e latência p95. Correlacione métricas com logs por requisição.
- Defina um SLI de disponibilidade, um SLO de laboratório e sua janela. Explique numerador, denominador e quais falhas ficam fora da medição.
- Configure um alerta ligado ao sintoma do usuário, documentando limiar, duração, destino local de teste e risco de falso positivo.
- Provoque erro ou lentidão controlada e cronometre detecção, diagnóstico, mitigação e recuperação.
- Escreva um runbook antes de repetir a falha e um post-mortem sem culpabilização depois.

## Critérios de aceite
- [ ] As métricas respondem à carga conhecida e não apenas existem no painel.
- [ ] O alerta dispara e volta ao normal, com horários registrados.
- [ ] O runbook contém sintoma, consultas/comandos, critérios de decisão, mitigação e verificação.
- [ ] O relatório diferencia SLO de laboratório de compromisso real de produção.
- [ ] A repetição da falha pode ser resolvida pelo runbook, sem passos omitidos.

## Adaptação
Se difícil, comece com contadores de total e erros. Se dominado, compare alerta por sintoma com alerta por reinício de Pod e discuta ruído e cobertura.

## Documentação oficial
- https://prometheus.io/docs/practices/instrumentation/
- https://prometheus.io/docs/practices/histograms/
- https://prometheus.io/docs/alerting/latest/overview/
- https://grafana.com/docs/grafana/latest/dashboards/
- https://sre.google/workbook/implementing-slos/
