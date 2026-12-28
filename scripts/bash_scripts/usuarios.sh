#!/usr/bin/env bash
# usuario.sh
#
# Mostra os logins e nomes de usuarios do sistema
# Obs.: Le dados do arquivo /etc/passwd
#
# Luca Gorayeb, Dezembro de 2026

MENSAGEM_USO="
Uso: $(basename "$0") [-h | -V]
    
    -s, --sort          Mostra a lista ordenada.
    -h, --help          Mostra está tela de ajuda.
    -V, --version       Mostra a versão do programa e sai.
    -r, --reverse       Mostra na ordem inversa.
    -u, --uppercase     Mostra as letras maiusculas.
    -d, --delimiter C   Usa o caractere C como delimitador.
"
DIRETORIO="/etc/passwd"
LIST=$(cut -d : -f 1,5 "$DIRETORIO")
SORT=0
REVERSE=0
UPPERCASE=0
DELIMITER='\t'

while [[ -n "$1" ]]
do
    case "$1" in
        -h | --help)
            echo "$MENSAGEM_USO"
            exit 0
        ;;
        
        -V | --version)
            echo "$0" Versão 4
            exit 0
        ;;

        -s | --sort) SORT=1 ;;

        -r | --reverse) REVERSE=1 ;;

        -u | --uppercase) UPPERCASE=1 ;;

        -d | --delimiter)
            shift
            DELIMITER="$1"

            if [[ -z "$DELIMITER" ]]; then
                echo "Faltou argumento para -d."
                exit 1
            fi
        ;;
        
        *)
            if [[ -n "$1" ]]; then
                echo Opção inválida: "$1"
                exit 1
            fi
        ;;
    esac
    shift
done

if [[ "$SORT" = "1" ]]; then
    LIST=$(echo "$LIST" | sort)
fi

if [[ "$REVERSE" = "1" ]]; then
    LIST=$(echo "$LIST" | tac)
fi

if [[ "$UPPERCASE" = "1" ]]; then
    LIST=$(echo "$LIST" | tr "[:lower:]" "[:upper:]")
fi

echo "$LIST" | tr : "$DELIMITER"