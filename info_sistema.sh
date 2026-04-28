#!/bin/bash

# a variavel $USER ja guarda o usuario atual, por isso nao preciso declarar uma quarta variavel
# a data mostra apenas o formato dia/mes/hora e hora/minuto/segundo

HOST=$(hostname)
DATE=$(date +%d/%m/%Y-%H:%M:%S)
PWD=$(pwd) 

# a flag -e faz com que o comando echo interprete elementos com barra invertida "\" e nao simplesmente os imprima
# usado principalmente para poder quebrar linha com \n
# \e[4m faz com que o texto seja sublinhado

echo " "
echo -e "Olá, seja muito bem vindo user \e[4m"$USER"\e[0m, o host dessa máquina é \e[4m"$HOST"\e[0m.\nA data e hora atual é exatamente \e[4m"$DATE"\e[0m, e o diretório em que esse script está é: \e[4m${PWD}\e[0m."
echo " "
