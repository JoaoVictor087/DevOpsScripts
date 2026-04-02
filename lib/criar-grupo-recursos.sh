#!/usr/bin/bash

criar-grupo-recursos(){
  read -r -p "Por favor digite o nome do grupo de recursos: " nomegruporecursos
  read -r -p "Por favor digite a regiao do grupo de recursos: " regiao

  echo -e ${BLUE}"Criando grupo de recursos${NC}"
  az group create --name "$nomegruporecursos" --location "$regiao"

  if [ $? -eq 0 ]; then
    echo -e "Grupo ${BLUE}$nomegruporecursos${NC} criado com sucesso!"
  else
    echo -e "${RED}Erro ao criar o grupo.${NC}"
  fi
  # $? recebe o output do az group create
  # -eq verifica se o retorno é igual a 0
}