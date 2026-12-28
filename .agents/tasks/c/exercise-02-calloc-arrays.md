# Exercício 02: Inicialização Segura e Estruturas com `calloc`

## Objetivo
Entender a diferença prática e de segurança entre `malloc` e `calloc`, aplicando alocação zerada em um vetor de estruturas (`struct`) e prevenindo leitura de lixo de memória (*uninitialized memory*).

## Contexto Arquitetural
Ao solicitar memória com `malloc`, o conteúdo do bloco retornado é indeterminado (pode conter dados residuais de alocações anteriores do próprio processo). Já o `calloc` recebe dois argumentos — quantidade de elementos e tamanho de cada elemento — e garante que todos os bits da região alocada sejam inicializados com zero, além de proteger contra *integer overflow* na multiplicação dos dois parâmetros em implementações modernas da `libc`.

## Requisitos do Exercício
1. Defina uma `struct` simples para representar um recurso de infraestrutura (por exemplo, um servidor com um identificador numérico e um indicador de status ativo/inativo ou uso de CPU).
2. Solicite ao usuário a quantidade de servidores que deseja cadastrar.
3. Aloque um vetor dessa `struct` usando `calloc`.
4. **Verificação de estado inicial:** Antes de preencher os dados, imprima os valores de um dos elementos recém-alocados para comprovar que a memória foi zerada pelo `calloc`.
5. Preencha os dados de alguns servidores (ou de todos, conforme entrada do usuário) e exiba o relatório final.
6. Garanta o tratamento de erro caso `calloc` retorne `NULL` e faça a liberação correta com `free`.

## Cenários de Falha para Investigar
- **Lixo de Memória:** Qual seria o risco de usar `malloc` em vez de `calloc` caso alguma flag booleana ou ponteiro dentro da `struct` não fosse explicitamente inicializada antes de ser lida?
- **Buffer Overflow na Heap:** O que acontece se o seu laço de repetição tentar escrever no índice `n` de um vetor alocado para `n` elementos (índices válidos de `0` a `n - 1`)?
- **Trade-off de Performance:** Por que `calloc` pode ser mais lento ou equivalente ao `malloc` dependendo do tamanho da alocação e do comportamento do kernel (como *demand-zero pages*)?

## Verificação e Debugging
Compile com `-Wall -Wextra -g -fsanitize=address,undefined` e teste intencionalmente acessar uma posição fora dos limites (em um teste separado) para observar como o AddressSanitizer reporta *heap-buffer-overflow*.

## Documentação Oficial
- [cppreference — `calloc`](https://en.cppreference.com/w/c/memory/calloc)
- [GNU C Library Manual — Allocating Cleared Space](https://www.gnu.org/software/libc/manual/html_node/Allocating-Cleared-Space.html)
- [GCC Instrumentation Options — AddressSanitizer](https://gcc.gnu.org/onlinedocs/gcc/Instrumentation-Options.html)
