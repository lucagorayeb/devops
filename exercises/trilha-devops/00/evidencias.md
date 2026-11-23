# Ferramentas disponíveis

- Docker (version 29.10.0)
- Kubernetes (client version v1.36.3) (kustomize version v5.8.1)
- ShellCheck (version 0.11.0)
- Python (version 3.14.10)
- GCC (version 16.2.1)
- Terraform (version 1.15.8)
- Limite de memória é 16GB

# Caminho da requisição 

1 - URL digitada no navegador 

2 - O servidor proxy fica escutando nas portas 80 e 443

3 - Se a requisição for feita para a porta 80 o servidor
    de proxy vai retornar o status 301, que significa
    redirecionamento permanente para a location https://$host$request_uri.

4 - Os serviços no container estão sendo expostos com portas diferentes
    da 80 ou da 443.
    +----------------+--------------------+
    | Acesso ao host | Porta no container |
    +----------------+--------------------+
    |       8080     |        80          |
    |       4343     |        443         |
    +----------------+--------------------+

5 - O DNS é feito pelo próprio docker que permite a descoberta uns dos outros
    pelo nome. Esse projeto utiliza o arquivo de configuração docker-compose 
    e quando ele é executado pelo comando 'docker compose up' são identificadas
    redes que foram definidadas no arquivo docker-compose e a rede só é criada
    se não existir previamente como é feito por padrão ao executar o 'docker compose up'.
    Esses redes serão as utilizadas pelos serviços. O serviço com nome de backend_app_N que tem 
    o acesso somente a rede backend. O serviço de proxy tem acesso a ambas as redes pois a sua 
    função é de mapear o que é enviado pelo cliente para o destino correto da rede backend. 
    Cada nome de serviço é registrado nesse DNS interno.

6 - Serviços do container

    +-----------------+--------------------+--------------------------+
    | Nome do serviço |        Rede        |     Porta para o host    |
    +-----------------+--------------------+--------------------------+
    | backend_app_1   | backend            | Nenhuma                  |
    | backend_app_2   | backend            | Nenhuma                  |
    | proxy           | backend, frontend  | 8080 -> 80 e 4343 -> 443 |
    +-----------------+--------------------+--------------------------+

7 - Requisições:

    Cliente -> Faz a requisição para a porta 8080 que está mapeada para a porta 80 no container 
               e recebe um status de que o serviço foi redirecionado permanentemente (301) para outra url.
    
    Proxy -> Recebe a requisição pela porta 4343 do host que é recebida pelo container na porta 443 
             e utiliza a função proxy_pass para encaminhar para o backend_pool definido nas 
             configurações do nginx. Depois disso devolve a resposta ao cliente. Vale 
             resaltar que o TLS é usado somente até chegar no proxy. A partir deste ponto o 
             encaminhamento do proxy_pass é feito por http aos backends.
             São dois backends possivéis de se encaminhar.

             +----------------+-------+
             |  Nome Backend  | Porta |
             +----------------+-------+
             | backend_app_1  | 5678  |
             | backend_app_2  | 80    |
             +----------------+-------+

7 - O que eu espero que aconteça?

    - Quando acessar a url http://localhost:8080 que o retorno seja
    o status 301 e a url de redirecionamento.

    - A url que foi redirecionada deve acessar os serviços de backend_app_1
    ou backend_app_2 atráves do encaminhamento do proxy_pass.

8 - O que fiz e qual saída recebi?

    - executei o comando 'docker compose up' dentro 
      do diretório exercise-reverse-proxy-tls e os serviços 
      no docker foram executados sem problemas.

    - Usei o comando 'curl -I http://locahost:8080 e retornou o esperado 
     que era o status de redirecionamento permanente e a url que foi movida.

    - O comando 'curl -I https://localhost:4343' retornou o que não era esperado 
      um erro de verificação que não foi possível estabelecer uma conexão segura.