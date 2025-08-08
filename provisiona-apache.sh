#!/bin/bash

# Atualiza os pacotes do sistema
echo "Atualizando a lista de pacotes..."
sudo apt-get update -y

# Instala o Apache2
echo "Instalando o Apache2..."
sudo apt-get install apache2 -y

# Habilita o Apache para iniciar automaticamente
echo "Habilitando o Apache para iniciar com o sistema..."
sudo systemctl enable apache2

# Inicia o serviço Apache
echo "Iniciando o serviço Apache..."
sudo systemctl start apache2

# Cria uma página web básica para teste
echo "Criando página web de teste..."
sudo bash -c 'cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
  <title>Servidor Web Apache Provisionado</title>
</head>
<body>
  <h1>Olá! Servidor Apache instalado automaticamente.</h1>
  <p>Projeto Infraestrutura como Código - Jornada DevOps AWS</p>
</body>
</html>
EOF'

# Exibe status do Apache para confirmar que está rodando
echo "Status do Apache:"
sudo systemctl status apache2 --no-pager

