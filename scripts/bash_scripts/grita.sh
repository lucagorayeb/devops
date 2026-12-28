#!/usr/bin/env bash
# grita.sh
#
# Mostra uma palava ($TXT) em maiuscula e com exclamacoes
# Exemplo: foo -> !!!!!FOO!!!!!

DEBUG=1 # depuracao: 0 desliga, 1 liga.

# Funcao de depuracao
Debug(){
	[ "$DEBUG" = 1 ] && echo -e "\033[33;1m--------------{$*\033[m"
}

TXT="gritaria"
TXT="     $TXT     " # Adicioan 5 espacos ao redor.
Debug "TXT com espacos	  : [$TXT]"
TXT=$(echo "$TXT" | tr ' ' '!') # Troca os espacos pro exclamacoes.
Debug "TXT com exclamacoes: [$TXT]"
TXT=$(echo "$TXT" | tr "[:lower:]" "[:upper:]") # Deixa o texto com as letras maiusculas.
echo "$TXT" # Mostra a mensagem.
