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

opcoes=("Criar grupo de recursos" "Criar banco de dados Azure" "Criar WebApp(API)" "Listar Regiões disponíveis" "Sair")

select opcao in "${opcoes[@]}"
do
  case $opcao in
    "Criar grupo de recursos") # ')' significa um padrão, se o usuário digitar exatamente o nome dessa opção, funcionará
      echo -e "Selecionado ${BLUE}${opcoes[0]}"
      source ./lib/criar-grupo-recursos.sh
      chmod +x ./lib/criar-grupo-recursos.sh
      criar-grupo-recursos
      ;; #Significa o fim do select
    "Criar banco de dados Azure")
    echo -e "Selecionado ${BLUE}${opcao}"
      ;;
    'Criar WebApp(API)')
    echo -e "Selecionado ${BLUE}${opcao}"
      ;;
    'Listar Regiões disponíveis')
      echo -e "Selecionado ${BLUE}${opcao}"
      echo -e "${LIGHT_GREEN}$(az account list-locations --query "[].{RegionID:name, DisplayName:metadata.name}" -o table)"
      ;;
    "Sair")
    echo -e "Selecionado ${BLUE}${opcao}"
    echo -e "${NC}Saindo..."
    exit 0
    ;;
    *)
      echo "Opção inválida"
      break #determina o fim do loop
      ;;
  esac
done




