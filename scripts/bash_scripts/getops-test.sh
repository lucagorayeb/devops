#!/usr/bin/env bash
# getops-test.sh
#
# Loop que processa todas as opções da linha de comando.
# Atenção ao formato das opções válidas ":sa:"
# - Os dois-pontos do inicio ligam o modo silencioso
# - As opcoes validas sao 'sa:', que sao -s e -a 
# - Os dois-pontos de 'a:' representam um argumento: -a FOO
#
#
opcao=
while getops ":sa:" opcao:
do
    # $opcao guarda a opcao da vez (ou ? e : caso de erro).
    # $OPTARG guarda o argumento da opcao (se houver).
    case $opcao in 
        s) echo "OK Opcao simples (-s)";;
        a) echo "OK Opcao com argumento (-a), recebeu: $OPTARG.";;
        \?) echo "ERRO Opcao invalida: $OPTARG.";;
        :) echo "ERRO Faltou argumento para: $OPTARG.";;
    esac
done


# O loop termina quando nenhuma opcao for encontrada.
# Mas ainda podem existir argumentos, como um nome de arquivo.
# A variavel $OPTIND guarda o indice do resto da linha de 
# comando, util para arrancar as opcoes ja processadas.
#

echo 
shift $((OPTIND -1))
echo "INDICE: $OPTIND"
echo "$RESTO: $*"
echo 
