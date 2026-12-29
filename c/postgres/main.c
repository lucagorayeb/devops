#include <stdio.h>
/* #include <stdlib.h> */
#include <libpq-fe.h>
/* instalar a libpqxx do postgres */

int main() {
	printf("Versao do postgres: %d\n", PQlibVersion());
	return 0;
}
