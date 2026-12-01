/* Listar todos os dados de todas as pessoas cadastradas */
SELECT * FROM db.Pessoa;


/* Listar nome, e-mail e data de nascimento das pessoas cadastradas */
SELECT nome, email, data_nasc FROM db.Pessoa;


/* Listar nome, e-mail e data de nascimento da 3a à 8a pessoa cadastrada */
SELECT nome, email, data_nasc FROM db.Pessoa OFFSET 2 LIMIT 6;


/* Listar nome, e-mail e idade das pessoas cadastradas */
SELECT nome, email, EXTRACT(YEAR FROM AGE(current_date, data_nasc)) AS idade FROM db.Pessoa;


/* Listar a quantidade de agendamentos */
SELECT COUNT(*) AS qtd_agendamentos FROM db.Agendamento;


/* Listar a data/hora das consultas e os respectivos valores com desconto de 5%.
Os valores devem ser precedidos com "R$". Por exemplo: R$ 150.00 */
SELECT dh_consulta, CONCAT('R$ ', ROUND((valor_consulta * 0.95)::NUMERIC, 2)) AS valor_com_desconto
    FROM db.Agendamento;


/* Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde */
SELECT pes.nome, pes.cpf, pes.email
    FROM db.Paciente AS pac JOIN db.Pessoa AS pes ON pes.cpf  = pac.cpf_pessoa
    WHERE NOT pac.plano_saude;


/* Listar os dados dos agendamentos registrados para o mesmo o mês da consulta */
SELECT * FROM db.Agendamento 
    WHERE EXTRACT(MONTH FROM dh_agendamento) = EXTRACT(MONTH FROM dh_consulta);


/* Listar cpf, nome e e-mail dos pacientes que não possuem telefone */
SELECT pes.cpf, pes.nome, pes.email
    FROM db.Paciente AS pac JOIN db.Pessoa AS pes ON pes.cpf = pac.cpf_pessoa
    WHERE telefone IS NULL;


/* Listar a data das consultas cujo o valor está entre R$ 50.00 e R$ 100.00 */
SELECT dh_consulta::DATE AS data_consulta FROM db.Agendamento
    WHERE valor_consulta BETWEEN 50 AND 100;


/* Listar cpf, nome e e-mail dos pacientes que moram em "Natal" */
/* Fiquei na dúvida já que não tem tabela cidade, e o uso do ILIKE também não seria o ideal */


/* Listar cpf, nome, e-mail e data de nascimento dos pacientes ordenados pela data de nascimento */
SELECT pes.cpf, pes.nome, pes.email, pes.data_nasc
    FROM db.Paciente AS pac JOIN db.Pessoa AS pes ON pes.cpf = pac.cpf_pessoa
    ORDER BY data_nasc;


/* Listar a quantidade de pacientes que não possuem plano de saúde */
SELECT COUNT(*) AS pacientes_sem_plano FROM db.Paciente
    WHERE NOT plano_saude;


/* Listar o maior e o menor valor das consultas agendadas para cada dia que contém consulta */
SELECT dh_consulta::DATE AS dia_consulta,
    MAX(valor_consulta) as maior_valor, MIN(valor_consulta) AS menor_valor
    FROM db.Agendamento
    GROUP BY dh_consulta::DATE;


/* Listar a média dos valores das consultas agendadas para o mês de Dezembro */
SELECT AVG(valor_consulta) FROM db.Agendamento
    WHERE EXTRACT(MONTH FROM dh_consulta) = 12;


/* Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário */
SELECT DISTINCT pes.nome, pes.email
    FROM db.Agendamento AS agend JOIN db.Pessoa AS pes ON pes.cpf = agend.cpf_paciente
    WHERE EXTRACT(MONTH FROM agend.dh_consulta) = EXTRACT(MONTH FROM pes.data_nasc)
        AND EXTRACT(DAY FROM agend.dh_consulta) = EXTRACT(DAY FROM pes.data_nasc);


/* Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades */
SELECT pes.nome, pes.email, pes.cpf, esp.descricao
    FROM db.Medico AS med
    JOIN db.Pessoa as pes ON pes.cpf = med.cpf_pessoa
    JOIN db.Medico_Especialidade AS med_esp ON med_esp.cpf_medico = med.cpf_pessoa
    JOIN db.Especialidade AS esp ON esp.id = med_esp.id_especialidade;


/* Listar a quantidade de consultas para cada médico */
SELECT pes.nome, COUNT(agend.cpf_medico) AS qtd_consultas 
    FROM db.Medico AS med
    JOIN db.Pessoa AS pes ON pes.cpf = med.cpf_pessoa
    LEFT JOIN db.Agendamento AS agend ON agend.cpf_medico = med.cpf_pessoa
    GROUP BY pes.cpf, pes.nome;