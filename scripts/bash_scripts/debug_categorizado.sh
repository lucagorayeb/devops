#!/usr/bin/env bash
# debug_categorizado.sh
# 
# Exemplo de debug categorizado em 3 niveis

DEBUG=${1:-0} # Passe o nivel pelo $1
# A expansao de parametro utilizada verifica se a variavel 
# esta vazia e se estiver atribui o valor 0 a ela.

Debug(){
	[ "$1" -le "$DEBUG" ] || return 
	local prefixo
	case "$1" in
		1) echo "--[DEBUG] $*" ;;
		2) echo "----[DEBUG] $*" ;;
		3) echo "------[DEBUG] $*" ;;
		*) echo "Mensagem nao categorizada: $*"; return ;;
	esac
	shift

	echo "$prefixo$*"
}

Debug 1 "Inicio do Programa."

i=0
max=5
echo "Contando ate $max."

Debug 2 "Vou entrar no WHILE"

while [ $i -ne $max ]; do
	
	Debug 3 "Valor de \$i antes de incrementar : $i"
	i=$((i+1))
	Debug 3 "Valor de \$i depois de incrementar : $i"
	
	echo "$i..."
done

Debug 2 "Sai do WHILE"

echo 'Terminei!'

Debug 1 "Fim do programa."
