#!/usr/bin/env bash
# usuario.sh
#
# Mostra os logins e nomes de usuarios do sistema
# Obs.: Le dados do arquivo /etc/passwd
#
# Luca Gorayeb, Dezembro de 2026

MENSAGEM_USO="
Uso: $(basename "$0") [-h | -V]
    
    -s, --sort      Mostra a lista ordenada.
    -h, --help      Mostra está tela de ajuda.
    -V, --version   Mostra a versão do programa e sai.
"
DIRETORIO="/etc/passwd"
LIST=$(cut -d : -f 1,5 "$DIRETORIO")
SORT=0


case "$1" in
    -h | --help)
        echo "$MENSAGEM_USO"
        exit 0
    ;;
    
    -V | --version)
        echo "$0" Versão 4
        exit 0
    ;;

    -s | --sort)
        SORT=1
    ;;
    
    *)
        if [[ -n "$1" ]]; then
            echo Opção inválida: "$1"
            exit 1
        fi
    ;;
esac

if [[ "$SORT" = "1" ]]; then
    LIST=$(echo "$LIST" | sort)
fi

echo "$LIST" | tr : \\t