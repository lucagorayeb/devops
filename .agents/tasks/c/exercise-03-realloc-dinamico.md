# Exercício 03: Redimensionamento Seguro com `realloc`

## Objetivo
Aprender a expandir e reduzir blocos de memória já alocados usando `realloc`, aplicando o padrão de ponteiro temporário para evitar vazamentos de memória em caso de falha (*Out of Memory*).

## Contexto Arquitetural
Em aplicações reais (como leitura de streams, logs ou crescimento dinâmico de buffers), raramente sabemos o tamanho total dos dados no início da execução. O `realloc` permite redimensionar uma alocação existente na *Heap*: se houver espaço contíguo livre logo após o bloco atual, ele apenas expande; caso contrário, aloca um novo bloco maior, copia os dados antigos para o novo endereço e libera o bloco anterior automaticamente.

## Requisitos do Exercício
1. Inicie um programa alocando um vetor dinâmico pequeno (por exemplo, capacidade inicial para 2 inteiros) usando `malloc` ou `calloc`.
2. Crie um laço onde o usuário pode inserir números continuamente até digitar um valor sentinela de parada (por exemplo, `-1`).
3. Sempre que a quantidade de itens atingir a capacidade atual, dobre a capacidade usando `realloc`.
4. **Padrão de Resiliência Obrigatório:** Nunca atribua o retorno de `realloc` diretamente ao ponteiro original. Armazene o retorno em um ponteiro temporário, verifique se ele é `NULL`, e só então atualize o ponteiro original.
5. Caso o `realloc` falhe (retorne `NULL`), garanta que o bloco original ainda acessível pelo ponteiro antigo seja devidamente liberado antes de encerrar o programa com erro.
6. Ao final da leitura, imprima todos os números armazenados, a capacidade final alocada e libere a memória corretamente.

## Cenários de Falha para Investigar
- **Vazamento por sobrescrita direta:** Por que fazer `ptr = realloc(ptr, novo_tamanho)` é considerado uma má prática grave? O que acontece com o endereço antigo se `realloc` retornar `NULL`?
- **Invalidação de ponteiros internos:** Se você tiver outro ponteiro apontando para o meio do bloco antigo antes do `realloc`, por que esse ponteiro secundário pode se tornar um *dangling pointer* após o redimensionamento?
- **Crescimento linear vs. exponencial:** Por que dobrar a capacidade (`capacidade * 2`) costuma ser melhor do que aumentar de 1 em 1 elemento em termos de complexidade e fragmentação?

## Verificação e Debugging
Execute o programa sob o `valgrind --leak-check=full --show-leak-kinds=all` inserindo uma quantidade de números que force pelo menos 3 redimensionamentos (ex.: 10 números começando com capacidade 2) e confirme `0 errors` e `All heap blocks were freed`.

## Documentação Oficial
- [cppreference — `realloc`](https://en.cppreference.com/w/c/memory/realloc)
- [GNU C Library Manual — Changing the Size of a Block](https://www.gnu.org/software/libc/manual/html_node/Changing-Block-Size.html)
- [SEI CERT C Coding Standard — MEM34-C / MEM30-C (Memory Management Rules)](https://wiki.sei.cmu.edu/confluence/display/c/MEM30-C.+Do+not+access+freed+memory)
