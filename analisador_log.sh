#!/bin/bash

# checka se foi passado argumento
if [ $# -eq 0 ]
then
        echo "Você precisa passar o alvo (arquivo log) no argumento."
        exit
fi

LOG=$1
NOME_BASE=$(basename "$1")

# cria o arquivo de relatorio para salvar
RELATORIO="relatorio_${NOME_BASE}.txt"

# uso das chaves para pegar todo o conteudo e jogar no relatorio
{
echo "INFORMAÇÕES DO ARQUIVO"
echo " "

echo "Total de linhas:  $(wc -l < "$LOG")"

# tr -s ' ' '\n' -> Transforma espaços em quebras de linha, para colocar cada palavra em uma linha diferente
# tr -d '[:punct:]' -> Remove pontuação (para não misturar "erro" com "erro!")
# sort | uniq -c -> Conta repetições
# sort -nr -> Ordena do maior para o menor
# head -n 5 -> Pega as 5 primeiras
echo "As 5 palavras mais frequentes: "
cat "$LOG" | tr -s ' ' '\n' | tr -d '[:punct:]' | sort | uniq -c | sort -nr | head -n 5

echo "Quantidade de vezes que a palavra "error" aparece:"
grep -i "error" "$LOG" | wc -l

echo "Quantidade de vezes que a palavra "warning" aparece:"
grep -i "warning" "$LOG" | wc -l

} > "$RELATORIO"


echo "INFORMAÇÕES DO ARQUIVO"
echo " "
echo "Total de linhas:  $(wc -l < "$LOG")"
echo "As 5 palavras mais frequentes: "
cat "$LOG" | tr -s ' ' '\n' | tr -d '[:punct:]' | sort | uniq -c | sort -nr | head -n 5
echo "Quantidade de vezes que a palavra "error" aparece:"
grep -i "error" "$LOG" | wc -l
echo "Quantidade de vezes que a palavra "warning" aparece:"
grep -i "warning" "$LOG" | wc -l

