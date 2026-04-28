#!/bin/bash

# while continua repetindo até receber uma resposta negativa ou um break, que é o usado aqui no fim.
while [ true ]
do

echo " "
echo "---|   MENU     ADMIN   |---"
echo " "
echo "  1. Mostrar uso do disco"
echo "  2. Mostrar tempo de atvidade"
echo "  3. Mostrar usuários conectados"
echo "  4. Mostrar uso de memória"
echo "  5. Top 10 processos (por memória)"
echo "  q. Sair"
echo " "
read -p "Opção: " OPCAO

case $OPCAO in

1)
	echo " "
	df -h
# a flag -h faz com que o tamanho em bytes fique em human-readable format.
	echo " "
	sleep 3
	;;

2)
        echo " "
        uptime -p
        echo " "
	sleep 2
	;;

3)
        echo " "
        users
        echo " "
	sleep 2
	;;

4)
        echo " "
        free -h
        echo " "
	sleep 3
	;;

5)
        echo " "
# o comando top mostra os processos, e os comandos head e tail selecionam qual parte da lista mostrar
# utilizei para pular as primeiras linhas que nao mostram os processos.
        top | head -n 17 | tail -n 11
        echo " "
	sleep 5
	;;

q)
        echo " "
        echo "Saindo..."
	break
	;;

*)
	echo "Opção inválida, tente denovo."
	sleep 2
	;;

esac

done

