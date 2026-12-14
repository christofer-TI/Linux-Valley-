# Samba Active Directory
Laboratorio pratico de implementacao de um dominio Active Directory utilizando Samba em Ubuntu Server 24.04 LTS.

## Objetivo
Implementar um controlador de dominio centralizado para gerenciamento de usuarios e grupos, integrando clientes Linux ao dominio por meio de Kerberos, SSSD e PAM.

## Ambiente
| Maquina     | Funcao                 | Endereco IP |
|-------------|------------------------|-------------|
| dc1         | Controlador de dominio | 192.168.1.7 |
| ldap-client | Cliente Linux          | 192.168.1.3 |

- Sistema operacional: Ubuntu Server 24.04 LTS
- Servidor: Samba Active Directory
- Dominio DNS: linux-valley.test
- Realm Kerberos: LINUX-VALLEY.TEST
- Dominio NetBIOS: LINUX-VALLEY

## Implementacao

### 1. Controlador de dominio
- Instalacao dos pacotes Samba AD DC.
- Provisionamento do dominio utilizando `samba-tool`.
- Configuracao do DNS interno do Samba.
- Configuracao do Kerberos.
- Ativacao do servico `samba-ad-dc`.

### 2. Gerenciamento de identidades
Criacao de uma unidade organizacional:

- sudo samba-tool ou create "OU=Usuarios"

Criacao do usuario Davi:

- sudo samba-tool user create davi --userou="OU=Usuarios"

Criacao dos grupos:

- sudo samba-tool group add Digitacao
- sudo samba-tool group add Suporte

Associacao do usuario aos grupos:

- sudo samba-tool group addmembers Digitacao davi
- sudo samba-tool group addmembers Suporte davi

### 3. Integracao do cliente Linux
- Configuracao do DNS apontando para o controlador de dominio.
- Instalacao do realmd, SSSD e ferramentas de integracao.
- Descoberta do dominio utilizando `realm discover`.
- Ingresso do cliente no dominio utilizando `realm join`.
- Configuracao da autenticacao pelo SSSD.

### 4. Autenticacao e gerenciamento de sessoes
- Integracao do SSSD com o NSS.
- Configuracao do PAM para autenticacao pelo dominio.
- Habilitacao da criacao automatica de diretorios pessoais.
- Teste de autenticacao utilizando o usuario do dominio.

## Validacoes

Foram realizados os seguintes testes:
- Resolucao DNS do controlador de dominio.
- Consulta dos registros SRV do LDAP e Kerberos.
- Obtencao de ticket Kerberos com `kinit`.
- Descoberta e ingresso do cliente no dominio.
- Resolucao de usuarios e grupos com `id` e `getent`.
- Autenticacao do usuario Davi.
- Criacao automatica de sua pasta pessoal.
- Nova autenticacao apos encerramento da sessao.
- Adicao do usuario a novos grupos no Active Directory.
- Atualizacao das informacoes de grupos no cliente Linux.

## Troubleshooting

### Falha na inicializacao do Samba AD DC
Foi identificada uma falha relacionada a tentativa de associacao do servico a um endereco IPv6 dinamico.
Apos iniciar o servico manualmente, o DNS e o Kerberos voltaram a responder.

### Atualizacao de grupos no cliente
Durante a inclusao de Davi no grupo Suporte, o cliente nao apresentava a nova associacao.
Durante a investigacao, foi identificado o NSCD ativo simultaneamente ao SSD, uma configuracao que pode causar conflitos no gerenciamento de cache de usuarios e grupos.
O NSCD foi desativado, o cache do SSSD foi limpo e o servico reiniciado.
Apos os procedimentos, o cliente passou a reconhecer corretamente os grupos Digitacao e Suporte.

## Resultado
Controlador de dominio Samba AD implementado e cliente Ubuntu integrado com autenticacao centralizada.
O laboratorio demonstrou o gerenciamento de identidades, autenticacao Kerberos, integracao SSSD e gerenciamento centralizado de grupos.

## Tecnologias utilizadas
- Ubuntu Server
- Samba Active Directory
- DNS
- Kerberos
- realmd
- SSSD
- NSS
- PAM
