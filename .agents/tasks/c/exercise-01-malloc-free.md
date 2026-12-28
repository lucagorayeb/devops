# Exercício 01: Fundamentos da Heap (`malloc` e `free`)

## Objetivo
Compreender a diferença entre a memória *Stack* e a memória *Heap* em C, alocando memória dinamicamente durante a execução do programa e liberando-a corretamente para evitar vazamentos de memória (*memory leaks*).

## Contexto Arquitetural
Na *Stack*, as variáveis têm tamanho fixo em tempo de compilação e são destruídas automaticamente ao fim do escopo da função. Na *Heap*, você solicita ao sistema operacional (via alocador da biblioteca padrão, como a `glibc`) um bloco de memória cujo tamanho só precisa ser conhecido em tempo de execução. Em contrapartida, o ciclo de vida dessa memória passa a ser responsabilidade sua.

## Requisitos do Exercício
1. Crie um programa em C que pergunte ao usuário quantos números inteiros ele deseja armazenar.
2. Valide a entrada do usuário (não aceite quantidades menores ou iguais a zero).
3. Utilize `malloc` com o operador `sizeof` (evite tamanhos fixos em bytes) para alocar espaço suficiente para essa quantidade de inteiros.
4. **Resiliência obrigatória:** Verifique imediatamente se o ponteiro retornado por `malloc` é `NULL`. Caso seja, exiba uma mensagem de erro amigável em `stderr` e encerre o programa com código de saída diferente de zero.
5. Preencha o espaço alocado com valores fornecidos pelo usuário, calcule e imprima a média aritmética desses valores.
6. Libere a memória alocada usando `free` antes de encerrar o programa e atribua `NULL` ao ponteiro logo após a liberação.

## Cenários de Falha para Investigar
- **Memory Leak:** O que acontece se o programa terminar ou sair em um retorno antecipado sem chamar `free`?
- **Dangling Pointer / Use-After-Free:** Por que atribuir `NULL` ao ponteiro após o `free` ajuda a prevenir acessos acidentais a uma região de memória já devolvida ao sistema?
- **Double Free:** O que ocorre em tempo de execução se você chamar `free` duas vezes no mesmo endereço?

## Verificação e Debugging
Compile com símbolos de debug e alertas ativados (`-Wall -Wextra -g`) e valide que não há vazamentos nem acessos inválidos usando **Valgrind** (`valgrind --leak-check=full`) ou **AddressSanitizer** (`-fsanitize=address`).

## Documentação Oficial
- [cppreference — `malloc`](https://en.cppreference.com/w/c/memory/malloc)
- [cppreference — `free`](https://en.cppreference.com/w/c/memory/free)
- [GNU C Library Manual — Allocating Storage For Program Data](https://www.gnu.org/software/libc/manual/html_node/Memory-Allocation.html)
- [Valgrind Quick Start Guide](https://valgrind.org/docs/manual/quick-start.html)
