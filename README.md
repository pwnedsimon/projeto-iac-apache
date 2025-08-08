# Provisionamento Automático de Servidor Web Apache

![Apache Logo](https://httpd.apache.org/images/httpd_logo_wide_new.png)

Este projeto contém um script em Bash para provisionar automaticamente um servidor web Apache em uma máquina Linux (Ubuntu/Debian).

## 📋 Pré-requisitos

- Sistema operacional Linux (Ubuntu/Debian recomendado)
- Acesso de superusuário (sudo)
- Conexão com a internet para instalação de pacotes
- Git instalado (para clonar o repositório)

## 🛠️ O que o script faz

- Atualiza os repositórios de pacotes do sistema
- Atualiza todos os pacotes instalados
- Instala o servidor web Apache2
- Habilita o serviço Apache para iniciar automaticamente no boot
- Inicia o serviço Apache
- Cria uma página web simples para teste de funcionamento
- Configura permissões básicas para o diretório web
- Exibe o status do serviço após instalação

## 🚀 Como usar

1. Clone este repositório:
   ```bash
   git clone https://github.com/pwnedsimon/projeto-iac-apache.git

2. Acesse o diretório do projeto 
  '''bash
   cd projeto-iac-apache

Dê permissão de execução ao script:
chmod +x provisiona-apache.sh

Execute o script com privilégios de superusuário:
sudo ./provisiona-apache.sh

Acesse o servidor web:
Localmente: Abra um navegador e acesse http://localhost
Remotamente: Acesse http://<IP-DO-SERVIDOR>

Estrutura do Projeto

projeto-iac-apache/
├── provisiona-apache.sh    # Script principal de provisionamento
├── README.md               # Documentação do projeto
└── index.html              # (Opcional) Página HTML personalizada

Personalização
Para usar uma página web personalizada:
Crie ou substitua o arquivo index.html no diretório do projeto
O script automaticamente copiará este arquivo para /var/www/html/

 Verificção
Após a execução do script, verifique:

Status do serviço Apache:
systemctl status apache2

Página padrão:
curl http://localhost
