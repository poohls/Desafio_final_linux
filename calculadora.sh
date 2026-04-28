#!/bin/bash

# esta calculadora simples pede dois numeros e um sinal de operação

echo ""
echo "Olá, seja bem vindo a calculadora do terminal."
echo ""

read -p "Escreva um dos números que deseja colocar na equação: " NUM1
echo ""
read -p "Informe agora qual operação deseja realizar entre eles: " OPER
echo ""
read -p "Escreva o outro número que deseja colocar na equação: " NUM2
echo ""

# o uso dos [[ duplo é necessario pelo uso do &&, pois o colchete unico nao aceita esse tipo de operador logico, 
# ja a versao dupla "[[ ]]" é mais recente.
# no final, "$((" indica que uma operacao matematica acontecerá la dentro e no fim ele imprime seu valor como uma variavel unica.

if [[ "$OPER" == "/" && "$NUM2" == "0" ]] 
then 
	echo " "
	echo " "
	echo "Não é possível dividir qualquer número por zero."
	echo " "
else
	echo " "
	echo " "
	echo "O resultado da equação "$NUM1""$OPER""$NUM2" = $((RESULTADO= $NUM1 $OPER $NUM2))"
	echo " "
fi

