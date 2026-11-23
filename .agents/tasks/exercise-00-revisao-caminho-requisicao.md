# Reforço do exercício 00 — Portas, DNS e redirecionamento

## Objetivo
Revisar a descrição em `exercises/trilha-devops/00/evidencias.md`, distinguindo host, proxy e backends. Esta é uma subetapa do exercício 00, não uma nova etapa da trilha.

## Requisitos
- Monte uma tabela com componente, nome, porta no host (se publicada), porta interna e protocolo. Use o Compose e o NGINX como fontes, sem presumir que declaração equivale a execução.
- Explique como o proxy encontra o endereço IP de um backend referenciado pelo nome em uma rede Docker personalizada.
- Diferencie resolução de nomes, seleção de upstream e encaminhamento HTTP.
- Antes de executar, preveja o status e o cabeçalho Location para uma requisição HTTP na porta publicada do laboratório. Determine a porta que o cliente tentaria acessar ao seguir esse Location.
- Após revisar recursos e mounts, caso possa executar o laboratório, compare a previsão com os cabeçalhos retornados usando `curl -I`. Não altere a configuração antes de registrar o resultado original.
- Complete o inventário com CPU, origem das versões informadas e distinção entre memória do host e eventual limite do ambiente Docker.
- Registre resultados como observados, inferidos pela configuração ou não testados. Não copie segredos ou chaves para o relatório.

## Critérios de aceite
- [ ] Portas do host e dos containers estão separadas.
- [ ] Os dois backends têm portas identificadas com referência à configuração.
- [ ] A explicação distingue DNS de roteamento pelo proxy.
- [ ] O redirecionamento foi previsto; o teste foi registrado ou explicitamente marcado como não realizado.
- [ ] A revisão preserva a hipótese inicial e explica o que mudou.

## Documentação oficial
- https://docs.docker.com/compose/how-tos/networking/
- https://docs.docker.com/network/drivers/bridge/
- https://nginx.org/en/docs/http/ngx_http_rewrite_module.html#return
- https://curl.se/docs/manpage.html
