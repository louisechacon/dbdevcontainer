# Agendamento de consultas
Este exercício utiliza comandos DDL e DML para construir tabelas do contexto "Agendamento de consultas", tendo como base o diagrama Entidade-Relacionamento (ER) e o dicionário de dados do cenário em questão, além do contexto escrito.

## Contexto do projeto
Confira abaixo o contexto do sistema agendamentos de consultas, que foi fornecido para a construção deste exercício.

### Objetivo
O sistema permite que um paciente possa realizar o agendamento de uma consulta, a partir de uma lista de médicos por especialidade. O paciente escolherá o horário disponível que lhe seja mais conveniente.

### Contextualização
As informações de pessoas são relativas aos pacientes e aos médicos. O paciente pode consultar os agendamentos utilizando uma senha de acesso, que é um conjunto de caracteres contendo entre 5 e 10 símbolos alfanuméricos.

Na solicitação de um agendamento, o funcionário da clínica fornece os dados do paciente (código, e-mail, senha, CPF, nome completo, endereço, telefone, data de nascimento e se o paciente possui plano de saúde), além disso, informa o CRM do médico e a data/hora da consulta. Adicionalmente, o sistema também armazena a data/hora do agendamento.

Ainda no procedimento de agendamento, o funcionário da clínica indicará o valor (R$) previsto para a consulta, que dependerá se o paciente possui ou não plano de saúde. Caso o paciente utilize qualquer plano de saúde, o valor previsto da consulta será R$ 0,00, caso contrário, a consulta custará um valor específico.

Os dados dos médicos (CRM, nome completo, especialidades, data de nascimento, CPF, endereço, telefone, e-mail) devem ser cadastrados previamente, assim como as suas respectivas especialidades (descrição e identificador). O identificador de uma especialidade é um código inteiro.

## Diagrama Entidade-Relacionamento (DER)
Confira o diagrama ER que orientou o desenvolvimento deste exercício.

![Diagrama ER](imgs/diagramaER.png)

## Comandos DML
Após a utilização de comandos DDL, foram utilizados comandos DML, seguindo as instruções abaixo:

### Cadastrar os elementos segundo as especificações abaixo (Comandos INSERT)
#### Dados da tabela pessoa

| nome      | e-mail         | cpf | data de nascimento | endereço    | telefone |
|-----------|----------------|-----|--------------------|-------------|----------|
| Pedro I   | pp@email.com   | 002 | 10-01-1479         | R. Vasco    | NULL     |
| Pedro II  | ps@email.com   | 003 | 10-02-1516         | R. Flamengo | 5501     |
| D João VI | dj@email.com   | 001 | 01-12-1415         | R. Portugal | NULL     |
| JJ Xavier | jj@email.com   | 004 | 12-11-1746         | R. Minas    | 5502     |

#### Dados da tabela paciente

| cpf | senha  | plano de saúde |
|-----|--------|----------------|
| 002 | senha1 | Não            |
| 003 | senha2 | Sim            |

#### Dados da tabela médico

| cpf | crm |
|-----|-----|
| 001 | 111 |
| 004 | 112 |

#### Dados da tabela especialidade

| descrição     |
|---------------|
| Pediatra      |
| Cardiologista |
| Ortopedista   |

#### Dados da tabela medico_especialidade

| cpf médico | identificador especialidade |
|------------|-----------------------------|
| 001        | 01                          |
| 004        | 02                          |
| 004        | 03                          |

#### Dados da tabela agendamento

| cpf paciente | cpf médico | Data/hora Consulta  | Data/hora Agendamento | valor da Consulta |
|--------------|------------|---------------------|-----------------------|-------------------|
| 002          | 001        | 14-04-1782 16:00    | 14-03-1782 10:04:45   | R$ 80             |
| 002          | 004        | 15-04-1782 10:00:00 | 14-03-1782 10:04:45   | R$ 100            |
| 002          | 004        | 17-05-1783 08:00:00 | 10-05-1783 16:32:00   | R$ 100            |
| 003          | 001        | 17-05-1783 08:30:00 | 09-05-1783 09:05:56   | R$ 0              |

### Implementar os seguintes comandos de atualização (comando UPDATE)
- Atualizar a data de nascimento de "D João VI", ele nasceu em "01-12-1416".
- Atualizar o telefone e e-mail de "D Pedro I" para "5503" e "pf@email.com" , respectivamente.
- Atualizar os números de telefone adicionando um dígito "9" no início. Por exemplo, o número "5501" será atualizado para "95501". 
- As consultas do dia "17-05-1783" devem ser adiadas para o dia "19-05-1783", e o valor das consultas alteradas para R$ 150,00.
- O médico "JJ Xavier" não atenderá como "Cardiologista", somente como "Pediatra" e também "Ortopedista".

### Executar os seguintes comandos de remoção (comando DELETE)
- O paciente "Pedro I" cancelou a consulta agendada para o dia "19-05-1783".
- Remover os agendamentos com o médico "D João VI" com o custo de R$ 0,00. Utilize essas duas condições no comando DELETE.
- Remover os pacientes que possuem plano de saúde ou que não possuem telefone.
- O médico "JJ Xavier" deve ser removido da base de dados.