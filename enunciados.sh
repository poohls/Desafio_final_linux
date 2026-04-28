# ========================================================
#  DESAFIO FINAL — Curso de Bash Script para Linux
#  Nível: Iniciante / Iniciante-Intermediário
# ========================================================
#
#  Instruções gerais:
#  - Todos os scripts devem começar com #!/bin/bash
#  - Dê permissão de execução com: chmod +x nome_do_script.sh
#  - Teste cada script no terminal antes de entregar
#  - Comente o código para demonstrar que entendeu a lógica
#  - Use: bash -x script.sh  para depurar em caso de erro
#
# ========================================================


# ---[ DESAFIO 01 — Cartão de Apresentação do Sistema ]---
#
# Crie um script chamado "info_sistema.sh" que exiba um
# cartão de boas-vindas contendo:
#
#   1. O nome do usuário logado
#   2. O nome do host (computador)
#   3. A data e hora atuais
#   4. O diretório em que o script está sendo executado
#
# Requisitos:
#   - Uso de pelo menos 3 variáveis
#   - Uso de substituição de comando com $(comando)
#   - Saída formatada e legível no terminal


# ---[ DESAFIO 02 — Calculadora Simples ]---
#
# Crie um script chamado "calculadora.sh" que:
#
#   1. Solicite ao usuário dois números
#   2. Solicite a operação desejada (+, -, *, /)
#   3. Exiba o resultado da operação
#   4. Trate o caso de divisão por zero
#
# Requisitos:
#   - Uso de "read" para capturar entrada
#   - Uso de "if" para tratar divisão por zero
#   - Cálculo utilizando $(( )) ou bc


# ---[ DESAFIO 03 — Classificador de Notas ]---
#
# Crie um script chamado "classificador_notas.sh" que
# receba a nota de um aluno (0 a 100) e exiba:
#
#   90-100 → Excelente
#   70-89  → Bom
#   50-69  → Regular
#   30-49  → Insuficiente
#   0-29   → Reprovado
#
# O script deve validar se a nota está entre 0 e 100.
#
# Requisitos:
#   - Uso de if / elif / else
#   - Operadores: -ge, -le, -gt, -lt
#   - Validação da entrada


# ---[ DESAFIO 04 — Verificador de Arquivos ]---
#
# Crie um script chamado "verificador.sh" que receba
# um ou mais caminhos como argumentos da linha de comando
# e, para cada caminho informado, exiba:
#
#   1. Se é um arquivo regular, diretório ou outro tipo
#   2. O tamanho (se for arquivo)
#   3. As permissões atuais
#
# Se nenhum argumento for passado, exiba mensagem de uso.
#
# Requisitos:
#   - Uso de $# para contar argumentos
#   - Uso de $@ para iterar sobre argumentos
#   - Testes condicionais com -f e -d
#   - Laço for


# ---[ DESAFIO 05 — Renomeador em Massa ]---
#
# Crie um script chamado "renomear.sh" que adicione um
# prefixo a todos os arquivos de uma extensão específica
# dentro de um diretório.
#
# Uso: ./renomear.sh <diretório> <extensão> <prefixo>
# Exemplo: ./renomear.sh /tmp/fotos jpg backup_
# Resultado: foto1.jpg → backup_foto1.jpg
#
# Requisitos:
#   - Uso de for para percorrer arquivos
#   - Uso de wildcards (*.extensao)
#   - Comando mv para renomear
#   - Contagem de arquivos processados


# ---[ DESAFIO 06 — Menu de Administração do Sistema ]---
#
# Crie um script chamado "menu_admin.sh" com um menu
# interativo que ofereça as seguintes opções:
#
#   1. Mostrar uso do disco
#   2. Mostrar tempo de atividade (uptime)
#   3. Mostrar usuários conectados
#   4. Mostrar uso de memória
#   5. Top 10 processos (por memória)
#   q. Sair
#
# O menu deve continuar após cada operação até que
# o usuário escolha "q" para sair.
#
# Requisitos:
#   - Uso de while true
#   - Uso de case para tratar opções
#   - Uso de break para encerrar o loop
#   - Uso de read para capturar a escolha


# ---[ DESAFIO 07 — Biblioteca de Funções Utilitárias ]---
#
# Crie um script chamado "utils.sh" que implemente:
#
#   1. converter_maiusculas → recebe uma string e
#      exibe em letras maiúsculas
#   2. contar_arquivos → recebe um diretório e retorna
#      quantos arquivos ele contém
#   3. arquivo_existe → recebe um caminho de arquivo e
#      retorna 0 (sucesso) ou 1 (falha)
#
# O script principal deve chamar cada função e exibir
# os resultados formatados.
#
# Requisitos:
#   - Pelo menos 3 funções definidas
#   - Uso de local para variáveis dentro da função
#   - Uso de return e verificação com $?
#   - Chamada de funções com argumentos ($1)


# ---[ DESAFIO 08 — Analisador de Logs ]---
#
# Crie um script chamado "analisador_log.sh" que receba
# um arquivo de log como argumento e gere um relatório:
#
#   1. Total de linhas no arquivo
#   2. As 5 palavras mais frequentes no log
#   3. Quantidade de linhas com "error" (case insensitive)
#   4. Quantidade de linhas com "warning" (case insensitive)
#   5. Salvar relatório em relatorio_<nome_do_log>.txt
#
# Requisitos:
#   - Uso de grep -i (case insensitive)
#   - Uso de wc -l para contagem de linhas
#   - Uso de pipes para encadear comandos
#   - Redirecionamento de saída (>, >>)
#   - Uso de awk, sort e/ou uniq


# ---[ DESAFIO 09 — Monitor de Serviços com Log ]---
#
# Crie um script chamado "monitor_servicos.sh" que:
#
#   1. Defina uma lista de processos para monitorar
#      (ex: sshd, cron, bash)
#   2. Para cada processo, verifique se está rodando
#   3. Exiba ATIVO ou INATIVO
#   4. Registre tudo em um log com timestamp
#   5. Encerre com exit 0 se todos estiverem ativos,
#      ou exit 1 se algum estiver inativo
#
# Requisitos:
#   - Uso de $? para verificar resultados
#   - Uso de exit 0 e exit 1
#   - Registro de eventos com timestamp em arquivo de log
#   - Laço de repetição para iterar na lista de serviços


# ---[ DESAFIO 10 — Backup Automatizado (Projeto Integrador) ]---
#
# Crie um script chamado "backup.sh" que realize o backup
# compactado de um diretório. Deve:
#
#   1. Receber como argumento o diretório a ser copiado
#   2. Permitir escolha do formato: .tar.gz ou .zip
#   3. Salvar em ~/backups/
#   4. Nome: backup_<nome_diretorio>_<data_hora>.extensão
#   5. Validar se o diretório existe e se comandos estão instalados
#   6. Usar função para registrar logs
#   7. Exibir resumo: nome, tamanho e duração da operação
#   8. Retornar exit status 0 (sucesso) ou 1 (falha)
#
# Requisitos:
#   - Parâmetros posicionais e validação
#   - Funções com local e return
#   - case para o menu
#   - if/else para validações
#   - Exit status ($?, exit 0, exit 1)
#   - Logging com timestamp
#   - Comandos: tar, zip, mkdir, date, basename, du

# ========================================================
#  BOA SORTE! Lembre-se: errar faz parte do aprendizado.
#  Use "bash -x script.sh" para depurar seus scripts.
# ========================================================
