#!/bin/bash

echo " "
read -p "Digite sua nota (0 a 100): " NOTA
echo " "

# o uso do colchete duplo "[[" é necessario pois o colchete unico "[" nao aceita operadores logicos como && ||, 
# entao a versao dupla que é mais recente aceita
# o uso do echo " " é meramente para fins visual esteticos
# (sim, eu coloquei uma carinha pra cada resposta kkkkk)

if [[ $NOTA -gt 100 || $NOTA -lt 0 ]]
then
	echo " "
	echo "Nota inválida, precisa ser menor/igual a 100 e maior/igual a 0."
	echo " "
else
	if [ $NOTA -ge 90 ]
	then
		echo " "
		echo "Excelente!  :D"
		echo " "

	elif [[ $NOTA -gt 69 && $NOTA -le 89 ]]
	then
		echo " "
		echo "Bom!  :)"
		echo " "

	elif [[ $NOTA -ge 50 && $NOTA -lt 70 ]]
	then
		echo " "
		echo "Regular.  :|"
		echo " "

	elif [[ $NOTA -ge 30 && $NOTA -lt 50 ]]
	then
		echo " "
		echo "Insuficiente.  :("
		echo " "

	else
		echo " "
		echo "Reprovado.  XC"
		echo " "
	fi
fi
