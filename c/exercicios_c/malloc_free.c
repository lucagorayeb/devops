#include <stdio.h>
#include <stdlib.h>

int main(){
	int indice, *ptr, sum = 0;
        float media = 0;	
	
	printf("Quantos numeros inteiros deseja armazenar: ");
	scanf("%d", &indice);

	if (indice <= 0) {
		fprintf(stderr, "O numero deve ser maior que zero.\n");
		return 1;
	}

	ptr = malloc(indice * sizeof(int));

	if (ptr == NULL){
		fprintf(stderr, "Quantidade de memoria insuficiente.\n");
		return 1;
	}
	
	printf("Coloque os valores que quer calcular: ");
	for (int i = 0; i < indice; i++) {
		scanf("%d", &ptr[i]);
		sum  += ptr[i];
	}
	
	media = (float) sum / indice;

	free(ptr);
	ptr = NULL;

	printf("Media: %.2f\n", media);

	return 0;
}
