#!/usr/bin/env bash
# cinco.sh
#
# Conta ate cinco
set -x	# Liga DEBUG
trap read DEBUG # Liga passo a passo
echo $((0+1))
echo $((0+2))
trap "" DEBUG # Desliga o passo a passo
echo $((0+3))
echo $((0+4))
echo $((0+5))
