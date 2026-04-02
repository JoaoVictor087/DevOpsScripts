#!/usr/bin/bash
source ./lib/cores.sh

echo "Verificando Login Azure"

if ! az account show &> /dev/null ;then
  echo "Vocẽ precisa estar logado antes de executar o script"
  echo "Por favor execute az login"
  exit 1
fi

#tag -e(escape) permite o uso de cores
echo -e "${NC}Logado como ${BLUE}$(az account show --query user.name -o tsv)"

echo -e "${NC}Digite uma das opções abaixo"

opcoes=("Criar grupo de recursos" "Criar banco de dados Azure" "Criar WebApp(API)" "Sair")

select opcao in "${opcoes[@]}"
do
  case $opcao in
    "Criar grupo de recursos") # ')' significa um padrão, se o usuário digitar exatamente o nome dessa opção, funcionará
      ;; #Significa o fim do select
    "Criar banco de dados Azure")
      ;;
    'Criar WebApp(API)')
      ;;
    "Sair")
    ;;
    *)
      echo "Opção inválida"
      break #determina o fim do loop
      ;;
  esac
done




