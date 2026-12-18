#!/usr/bin/env bash

USAR_CORES=1
mensagem="Legal fazer isso"

if [[ "$TERM" = "vt100" ]]; then
    USAR_CORES=0
fi

if [[ "$USAR_CORES" = 1 ]]; then
    msg_colorida "$mensagem"
else
    echo "$mensagem"
fi