# Exercício 02 — Redes e TLS verificáveis

## Objetivo
Transformar o laboratório de proxy existente em uma configuração reproduzível com validação de identidade, não apenas criptografia.

## Requisitos
- Trabalhe em `exercises/trilha-devops/02/`, sem copiar ou versionar chaves privadas existentes.
- Mantenha dois backends identificáveis, sem portas publicadas no host. Fixe versões das imagens.
- Defina uma URL pública local e teste o redirecionamento de ponta a ponta. Investigue a combinação atual de `8080:80`, `4343:443` e URL de redirecionamento sem porta explícita.
- Gere ativos TLS de laboratório e configure confiança explicitamente no cliente. Não altere a confiança global do sistema.
- Verifique SAN, validade e correspondência de chave pública entre certificado e chave privada. Não dependa de modulus RSA se escolher ECDSA.
- Demonstre sucesso com certificado confiável e hostname correto, e rejeição com hostname incorreto ou confiança ausente. `curl -k` só pode ser usado como diagnóstico.
- Interrompa um backend e observe os efeitos de timeout, balanceamento e retries. Explique por que repetir requisições não idempotentes pode ser perigoso.

## Critérios de aceite
- [ ] O cliente segue o redirecionamento para a porta realmente acessível.
- [ ] TLS passa sem desativar validação; o caso negativo falha pelo motivo esperado.
- [ ] Há respostas de ambos os backends e evidência de isolamento.
- [ ] Sintomas DNS, TCP, TLS e HTTP são distinguidos no relatório.
- [ ] O comportamento com um backend indisponível foi medido e explicado.

## Adaptação
Se difícil, use um único backend antes de balancear. Se dominado, faça rotação de certificado com reload validado e compare falhas antes e depois.

## Documentação oficial
- https://nginx.org/en/docs/http/configuring_https_servers.html
- https://nginx.org/en/docs/http/ngx_http_upstream_module.html
- https://docs.docker.com/network/drivers/bridge/
- https://docs.openssl.org/master/man1/openssl-x509/
- https://docs.openssl.org/master/man1/openssl-pkey/
- https://curl.se/docs/sslcerts.html
