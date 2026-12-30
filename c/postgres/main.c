#include <stdio.h>
#include <stdlib.h>
#include <libpq-fe.h>

// Comando pela compilação:
// cc main.c -o main -I$(pg_config --includedir) -L$(pg_config --libdir) -lpq

// Comando de execução:
// set -a && source .env && set +a && ./main

int main()
{

    const char *host = getenv("POSTGRES_SERVER");
    const char *port = getenv("POSTGRES_PORT");
    const char *dbname = getenv("POSTGRES_DATABASE");
    const char *pgoptions = NULL;
    const char *pgtty = NULL;
    const char *user = getenv("POSTGRES_USER");
    const char *password = getenv("POSTGRES_PASSWORD");

    PGconn *conn = PQsetdbLogin(host, port, pgoptions, pgtty, dbname, user, password);

    if (PQstatus(conn) != CONNECTION_OK) {
        fprintf(stderr, "Falha na conexão: %s\n", PQerrorMessage(conn));
        PQfinish(conn);
        exit(1);
    }

    // PGresult *res = PQexec(conn, "SELECT version();");
    // if (PQresultStatus(res) == PGRES_TUPLES_OK) {
    //     printf("Versão: %s\n", PQgetvalue(res, 0, 0));
    // }

    char *databaseName = PQdb(conn);
    printf("DATABASE: %s\n", databaseName);

    return 0;
}
