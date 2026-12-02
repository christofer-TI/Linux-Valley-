# Firewall com UFW

# OBJETIVO:
Neste laboratório, configurei um firewall utilizando o UFW no Ubuntu Server. O objetivo foi aprender como controlar o acesso ao servidor, liberando ou bloqueando portas e restringindo conexoes por endereco IP.

## AMBIENTE:
- Sistema: Ubuntu Server 24.04 LTS
- Firewall: UFW
- Servidor: postdove
- IP do servidor: 192.168.1.7
- IP do cliente: 10.10.10.3

## O QUE FOI VISTO:
Durante a atividade, trabalhei com alguns conceitos importantes:

- Firewall: responsavel por controlar o trafego de rede.
- UFW: ferramenta utilizada para facilitar a configuracao do firewall no Linux.
- Politicas padrao: definem quais conexoes sao permitidas ou bloqueadas por padrao.
- Regras de acesso: permitem liberar ou bloquear portas especificas.
- Restricao por IP: permite limitar o acesso a determinados servicos.

## CONFIG REALIZADAS:
Ativei o UFW e configurei as politica padrao:
- Entrada (incoming): deny.
- Saida (outgoing): allow.
- Encaminhamento (routed): disabled.

Depois, configurei as seguintes regras:

Depois, configurei as seguintes regras:

PORTA |- SERVICO |- REGRAS |- Origem
22    |-  SSH|   |-  Allow |- 10.10.10.3
80    |-  HTTP   |-  Allow |- qualquer origem
8080  |-  TCP    |-  Deny  |- qualquer origem
3128  |- Squid   |-  Allow |- 10.10.10.3
993   |- IMAP    |-  Allow |- 10.10.10.3

Testes realizados

Para verificar se as configuracoes estavam funcionando, realizei alguns testes:

Consultei as regras com ufw status.

Verifiquei as portas em uso com ss -tulnp.

Utilizei nc para testar a conectividade entre o cliente e o servidor.

Testei o acesso HTTP, Squid, IMAPS e SSH.

Durante os testes, também percebi que uma porta sem nenhum servico em execucao pode retornar Connection refused. Isso mostrou que nem sempre uma falha de conexao significa que o firewall bloqueou o acesso.

# RESULTADO
Com a atividade, consegui entender melhor como funciona um firewall no Linux e como o UFW pode ser utilizado para controlar o acesso aos servicos de um servidor.
Também pratiquei a liberacao e o bloqueio de portas, a restricao de acesso por IP e os testes de conectividade entre maquinas.

# ARQUIVOS
ufw-status.example: arquivo com o registro das regras finais configuradas no UFW.
