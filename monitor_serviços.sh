#!/bin/bash

# lista de processos a serem examinados
LISTA=("bash" "cron" "sshd" "systemd")

# status de saída importante paro o arquivo de log
FALHA=0

echo ""

for ITEM in "${LISTA[@]}" 
do 
	# pgrep procura o processo com esse nome e só retorna o PID dele
	# a flag -x faz com que ele só encontre processos com o nome exato especificado, e nao aqueles que possuem esse nome dentro de outro
	# "> /dev/null" é uma lixeira de saídas dos comandos, faz com que nao seja exibida a saída padrão do comando
	pgrep -x "$ITEM" > /dev/null

	STATUS_SAIDA="$?"

	# gera o timestamp
	TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
		
	if [ $STATUS_SAIDA -eq 0 ]
	then
		RESULTADO="ATIVO"
	else
		RESULTADO="INATIVO"
		FALHA=1
	fi

# salvar no log
echo "Data: "$TIMESTAMP" Serviço ["$ITEM"] status: "$STATUS_SAIDA" Status: "$RESULTADO"."
echo "Data: "$TIMESTAMP" Serviço ["$ITEM"] status: "$STATUS_SAIDA" Status: "$RESULTADO"." >> monitor_servc.log

done

echo ""

# status de saída com exit
if [ $FALHA -eq 0 ] 
then
	echo "Todos os serviços estão ativos e funcionando."
	echo ""
	exit 0
else
	echo "Um ou mais serviços estão inativos. Verifique monitor.servc.log"
	echo ""
	exit 1
fi
