#!/bin/bash

# essa primeira parte do codigo mostra que nao é possivel utilizar o script sem argumentos,
# e retorna um exit 1 que é um erro, indicando para reiniciar com argumentos

if [ $# -eq 0 ] 
then
    echo "Erro: Você não informou nenhum arquivo."
    echo "Deve informar os arquivos nos argumentos..."
    exit 1
fi


# as flags -d, -f e -L verificam se o arquivo é um diretorio, arquivo comum ou link simbolico.
# o laço for usa cada argumento e usa dentro da variavel RESP para a verificação individual
# o comando ls -l ja mostra de uma vez so as permissoes e o tamanho. (tamanho representado em bytes)

for RESP in "$@"
do

if [ ! -e $RESP ]
then
	echo "Esse arquivo não existe nessa máquina..."
else
	if [ -L "$RESP" ]
        then
                echo " "
                echo "$RESP"
                echo "Este arquivo é um link simbólico."
                #ls -l "$RESP"
                echo "Permissões: "
                stat -c "%A" "$RESP"
                echo " "


	elif [ -d "$RESP" ]
	then
		echo " "
		echo "$RESP"
		echo "Este arquivo é um diretório."
		#ls -ld "$RESP"
		echo "Permissões: "
		stat -c "%A" "$RESP"			# stat com a flag -c mostra somente as permissoes do arquivo, a variável "%A" pede as permissoes no formato das letras
		#echo "Tamanho: " 
		#du -sh "$RESP" | cut -f1		# du mostra o tamanho do arquivo, disk usage, e as flags -sh, s: summary, h: human readable.
		echo " "

	elif [ -f "$RESP" ]
	then
		echo " "
		echo "$RESP"
		echo "Este arquivo é um arquivo comum."
		#ls -l "$RESP"
		echo "Permissões: "
		stat -c "%A" "$RESP"

		echo "Tamanho: "
		du -sh "$RESP" | cut -f1
		echo " "

	else
		echo "Não consegui identificar este tipo de arquivo."
		echo "Não é um diretório, link simbólico nem arquivo comum..."
	fi
fi
done

