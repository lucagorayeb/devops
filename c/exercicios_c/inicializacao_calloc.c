#include <stdio.h>
#include <stdlib.h>

typedef struct Infra {
	int id;
	int cpu_usage;
} Infra;

int main (){
	int quant_servidores;
       	Infra *servidores;	

	printf("Informe a quantidade de servidores: ");
	scanf("%d", &quant_servidores);
	
	servidores = calloc(quant_servidores, sizeof(Infra));
	
	if(servidores == NULL) {
		fprintf(stderr, "Quantidade de memoria insuficiente!");
		return 1;
	}

	for (int i = 1; i <= quant_servidores; i++) {
		printf("Ponteiro inicializado no indice %d:\nID: %d\nCPU USAGE: %d\n", i, servidores[i].id, servidores[i].cpu_usage);
	}

	for(int i = 1 ; i <= quant_servidores; i++) {
		printf("Qual o identificador numerico do servidor [%d]: ", i);
		scanf("%d", &servidores[i].id);
		if (servidores[i].id <= 0) {
			fprintf(stderr, "O identificador deve ser maior que zero.\n");
			return 1;
		}

		printf("Qual a quantidade de uso de cpu do servidor [%d]: ", i);
		scanf("%d", &servidores[i].cpu_usage);
		if (servidores[i].cpu_usage <= 0){
			fprintf(stderr, "O identificador deve ser maior que zero.\n");
			return 1;
		}
	}

	for (int i = 1; i <= quant_servidores; i++) {
		printf("CPU [%d] ID: %d\n", i, servidores[i].id);
		printf("CPU [%d] USAGE: %d\n", i, servidores[i].cpu_usage);
	}

	free(servidores);
	servidores=NULL;
	return 0;
}
