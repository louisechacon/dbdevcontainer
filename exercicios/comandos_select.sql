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