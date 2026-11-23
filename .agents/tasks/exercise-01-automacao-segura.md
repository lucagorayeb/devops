# Exercício 01 — Automação segura, concorrência e restauração

## Objetivo
Evoluir os estudos de `safe_backup.sh` e `lockfile.sh` para uma ferramenta confiável, sem executar os originais sobre dados reais.

## Requisitos
- Implemente sua versão em `exercises/trilha-devops/01/`, usando somente uma árvore de dados fictícios.
- Defina argumentos, mensagens de erro e códigos de saída. Aceite caminhos com espaços e rejeite origem inexistente e destino inseguro.
- Separe o diretório temporário do backup persistente. Uma falha não deve publicar um backup como se estivesse completo.
- Implemente exclusão mútua atômica; explique por que testar existência e depois criar um arquivo não basta.
- Garanta que uma execução não remova o lock de outra; trate interrupções e limpeza dos próprios temporários.
- Crie testes para sucesso, argumentos ausentes, espaços, falha durante cópia e duas execuções concorrentes.
- Restaure em outro diretório e compare conteúdo, inclusive arquivo vazio e nomes incomuns. Defina quais metadados precisam ser preservados.

## Critérios de aceite
- [ ] O backup continua existindo após a saída do programa.
- [ ] O segundo processo respeita o contrato de concorrência e não altera o lock alheio.
- [ ] Falhas retornam código não zero e não produzem falso sucesso.
- [ ] A restauração recupera conteúdo íntegro; há evidência de comparação.
- [ ] Validação estática e testes automatizados são reproduzíveis.

## Adaptação
Se difícil, comece com backup e restore de um arquivo. Se dominado, interrompa o processo durante a escrita e prove que o último backup válido continua utilizável.

## Documentação oficial
- https://www.gnu.org/software/bash/manual/bash.html
- https://www.gnu.org/software/tar/manual/tar.html
- https://man7.org/linux/man-pages/man1/flock.1.html
