#include <stdio.h>
#include <stdlib.h>

int main() {
    int n, *ptr, sum = 0;

    printf("Insira a quantidade de elementos: ");
    scanf("%d", &n);

    ptr = (int*) calloc(n * sizeof(int), sizeof(int));

    printf("Digite o valores a serem somados: ");
    for (int i = 0; i < n; i++) {
        scanf("%d", &ptr[i]);
        sum += ptr[i]; 
    }

    printf("Soma: %d\n", sum);

    free(ptr);
    return 0;
}