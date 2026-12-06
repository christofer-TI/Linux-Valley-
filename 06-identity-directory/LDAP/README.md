OpenLDAP - Autenticacao Centralizada

#Objetivo
Implementar um servidor de diretorio utilizando OpenLDAP para centralizar o gerenciamento de usuarios e grupos em uma rede.
O objetivo e permitir que diferentes maquinas consultem um servidor central para obter informacoes de usuarios e realizar processos de autenticacao.

#Ambiente
Laboratorio desenvolvido com maquinas virtuais no VirtualBox, utilizando Ubuntu Server 24.04 LTS.

Maquina         Funcao                  Endereco IP
ldap-server     Servidor OpenLDAP       192.168.1.7
ldap-client     Cliente LDAP            192.168.1.3

As maquinas estao conectadas na mesma rede (192.168.1.0/24).

#Tecnologias utilizadas
- Ubuntu Server 24.04 LTS
- OpenLDAP
- slapd
- LDAP
- NSS/PAM
- TLS/StartTLS

#Estrutura do diretorio
Foi configurada a seguinte base de diretorio:
dc=linux-valley,dc=test

Organizacao do diretorio:

dc=linux-valley,dc=test
\
 ou=people
\
 ou=groups

assim conetralizei as informacoes dos usuarios e grupos.

#Instalacao e configuracao
O OpenLDAP foi instalado no servidor, juntamente com o servico slapd e as ferramentas de administracao.

Durante a configuracao foram definidos:
- Dominio: linux-valley.test
- Organizacao: Linux Valley
- Base DN: dc=linux-valley,dc=test
- Administrador: cn=admin,dc=linux-valley,dc=test
- O servico slapd e responsavel por receber e processar as requisicoes LDAP dos clientes.
- Gerenciamento de usuarios e grupos
- Foram trabalhadas estruturas para centralizar o gerenciamento de usuarios e grupos.

Grupos utilizados no laboratorio:
- sysadmin
- support
A organizacao dessas informacoes permite que os clientes consultem os dados armazenados no servidor central.

#Integracao do cliente
- A maquina ldap-client foi configurada para consultar o servidor OpenLDAP.
- A integracao utiliza os componentes NSS e PAM:
- NSS: permite consultar informacoes de usuarios e grupos no diretorio LDAP.
- PAM: participa dos processos de autenticacao do sistema.
- Dessa forma, o sistema cliente pode utilizar as informacoes centralizadas no servidor.

#Seguranca - TLS/StartTLS
Foi configurada a comunicacao criptografada entre cliente e servidor utilizando TLS.

Foram criados:
- Certificado da autoridade certificadora (CA).
- Certificado do servidor LDAP.
- Chave privada do servidor.
- Os certificados foram configurados no OpenLDAP e a cadeia de certificacao foi validada.
- O StartTLS permite iniciar uma comunicacao LDAP sem criptografia e, em seguida, estabelecer uma conexao protegida por TLS.


#Testes realizados
- Durante o laboratorio foram realizados testes de:
- Conectividade entre as maquinas virtuais.
- Funcionamento do servico slapd.
- Comunicacao entre cliente e servidor LDAP.
- Consulta e autenticacao utilizando o diretorio centralizado.
- Comunicacao segura utilizando StartTLS.
- Validacao do certificado e da cadeia de certificacao.

#Resultado
O laboratorio permitiu compreender o funcionamento de um servico de diretorio LDAP, sua estrutura de armazenamento e a comunicacao entre clientes e servidor.
Tambem foram trabalhados conceitos de autenticacao centralizada, integracao Linux com LDAP e protecao da comunicacao utilizando TLS.

#Aprendizados
- Diferenca entre LDAP e OpenLDAP.
- Funcionamento do slapd.
- Estrutura de diretorios (DIT).
- Gerenciamento centralizado de identidades.
- Integracao entre Linux e LDAP.
- Funcionamento de NSS e PAM.
- Certificados digitais e StartTLS.

#Estrutura do projeto
LDAP/
├── README.md
├── configs/
│   ├── client/
│   │   ├── common-account.example
│   │   ├── common-auth.example
│   │   ├── ldap.conf.example
│   │   ├── nslcd.conf.example
│   │   └── nsswitch.conf.example
│   └── server/
│       ├── database-config.example
│       ├── tls-config.example
│       └── tls-info.example
└── ldif/

# Configuracao do servidor 
Mostra os exemplos das configuracoes relacionadas ao banco de dados LDAP e a comunicacao segura utilizando LDAP

#Configuracoes do cliente
Mostra os exemplos dos arquivos utilizados na integracao Linux com LDAP, incluindo NSS, PAM e nslcd.

#LDIF
Diretorio reservado para arquivos utilizados na criacao e adminstracao de entradas no direotiro LDAP.
