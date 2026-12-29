#include <stdio.h>
#include <stdlib.h>
#include <libpq-fe.h>


int main() {
	
	printf("Versao do postgres: %d\n", PQlibVersion());

	PGconn *conn = PQconnectdb("host=172.20.0.1 port=9010 dbname=TestePostgres user=admin password=admin@123");

	if (PQstatus(conn) != CONNECTION_OK) {
        fprintf(stderr, "Falha na conexão: %s\n", PQerrorMessage(conn));
        PQfinish(conn);
        exit(1);
    }
	

	PGresult *res = PQexec(conn, "SELECT version();");
    if (PQresultStatus(res) == PGRES_TUPLES_OK) {
        printf("Versão: %s\n", PQgetvalue(res, 0, 0));
    }

	return 0;
}
