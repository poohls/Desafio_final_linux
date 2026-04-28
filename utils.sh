#!/bin/bash

converter_maiusculas()
{ 
	local STRING="$1"
	echo "${STRING^^}"
}

contar_arquivos()
{
	local DIR="$1"
	ls "$DIR" | wc -l
}

arquivo_existe()
{
	local CAMINHO="$1"
	if [ -e "$CAMINHO" ]
	then
		echo "Este arquivo existe."
		return 0
	else
		echo "Este arquivo não existe."
		return 1
	fi

}

if [ $# -eq 0 ]
then
        echo "Você precisa passar o alvo (sring/diretório/arquivo) no argumento."
        exit
fi


while [[ "$FUNCAO" != "q" || "Q" ]]
do

echo " "
echo "Qual função deseja executar?"
echo "1. Converter em maiúsculas"
echo "2. Contar arquivos"
echo "3. Arquivo existe"
echo "q. Sair"
read -p ": " FUNCAO
echo " "

case $FUNCAO in

	1) 
		converter_maiusculas "$1"
		;;
	2)
		contar_arquivos "$1"
		;;
	3)
		arquivo_existe "$1"
		echo "Saída: "$?"."
		;;
	q)
		echo "Saindo..."
		echo ""
		exit
		;;
	Q)
		echo "Saindo..."
		echo ""
		exit
		;;

esac
echo "Deseja continuar com o mesmo alvo?"
read -p "R: (s/n) " RESP
echo " "

if [ "$RESP" == "n" ]
then
	echo "Saindo..."
	echo " "
	exit
fi
done

