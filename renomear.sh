#!/bin/bash

# este programa funciona especificamente com os argumentos passados, e tem a função de renomear
# diversos arquivos de mesma extensão de uma vez só.

# se o usuário nao informar os argumentos minimos o script nao roda, evitando erros

if [ $# -ne 3 ]
then
	echo " "
        echo "--ERRO--"	
	echo -e "Este script funciona especificamente com argumentos,\n por favor reinicie e passe nos argumentos o que é requerido."
	echo -e "Uso: ./renomear.sh <diretório> <extensão> <prefixo>\nExemplo: ./renomear.sh /tmp/fotos jpg backup_"
	echo " "
	exit 1
fi

# verifica se o diretorio existe para evitar erros
if [ -e "$1" ]
then

# entra dentro da pasta selecionada
cd "$1"

# executa os comandos dentro do for para cada item com a extensao especificada
for ITEM in *."$2"
do
	
	mv "$ITEM" "$3$ITEM"

	echo "Renomeado: "$ITEM" --> "$3$ITEM"."

done

cd ..
fi

