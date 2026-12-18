#!/usr/bin/env bash
# usuario.sh
#
# Mostra os logins e nomes de usuarios do sistema
# Obs.: Le dados do arquivo /etc/passwd
#
# Luca Gorayeb, Dezembro de 2026

diretorio="/etc/passwd"

cut -d : -f 1,5 "$diretorio" | tr : \\t