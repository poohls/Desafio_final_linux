#!/bin/bash

DIR_DESTINO="$HOME/backups"
mkdir -p "$DIR_DESTINO"        # a flag -p faz com que se a pasta ja existir, nao exiba nenhuma mensagem do tipo "File already exists."

registro_logs ()
{
	# salvar no log
	echo "Data: "$TIMESTAMP", Duração de: "$TEMPO_OPERACAO", Tamanho de: "$TAMANHO",  Status: "$STATUS_SAIDA" ." >> "$DIR_DESTINO/backups.log"
}

# checka se os comandos estao instalados
validar_comandos ()
{
local CMD=$1
    if ! command -v "$CMD" > /dev/null 2>&1
    then
        echo "Erro: O comando '$CMD' não está instalado."
        return 1
    else
        return 0
    fi
}


# checka se foi passado argumento
if [ $# -eq 0 ]
then
        echo "Você precisa passar o alvo (diretório) no argumento."
        exit
fi

# checka se a pasta existe 
if [ ! -e "$1" ]
then
	echo "A pasta passada não pode ser encontrada. Reinicie e tente novamente."
	exit 1
	exit
fi

echo "Qual formato de compactação você deseja? .tar.gz ou .zip"
echo "1. .tar.gz"
echo "2. .zip"
read -p "Escolha: " EXTENSAO

NOME_BASE=$(basename "$1")
TEMPO_INICIAL=$(date +%s)

case $EXTENSAO in
	1)
		validar_comandos "tar" || exit 1
		TIMESTAMP=$(date "+%Y-%m-%d_%H.%M.%S")
		tar -czf "$DIR_DESTINO/backup_$NOME_BASE_$TIMESTAMP.tar.gz" "$1" > /dev/null 2>&1			#flags: c: create, z: gzip (compact), f: -> file
		STATUS_SAIDA=$?
		;;
	2)
		validar_comandos "zip" || exit 1		# joga a palavra zip pra dentro da variavel CMD da funcao		# ou da certo o validar comando, ou retorna 1
		TIMESTAMP=$(date "+%Y-%m-%d_%H.%M.%S")
		zip -r "$DIR_DESTINO/backup_$NOME_BASE_$TIMESTAMP.zip" "$1" > /dev/null 2>&1				#flag -r: recursive
		STATUS_SAIDA=$?
		;;
	*)
		echo "OPÇÃO INVÁLIDA"
		exit 1
		;;
esac


TAMANHO=$(du -sh "$1" | cut -f1)					# du pega o tamanho, -sh resume e transforma em human readable, cut pega só a primeira coluna da resposta e ignora o resto
TEMPO_FINAL=$(date +%s)
TEMPO_OPERACAO=$((TEMPO_FINAL-TEMPO_INICIAL))

registro_logs
if [ $STATUS_SAIDA -eq 0 ]; then
    echo "-------------------------------------------"
    echo "Backup realizado com sucesso!"
    echo "Nome: backup_${NOME_BASE}_${TIMESTAMP}"
    echo "Tamanho: $TAMANHO"
    echo "Duração: ${TEMPO_OPERACAO}s"
    echo "-------------------------------------------"
    exit 0
else
    echo "Erro na operação de backup."
    exit 1
fi
