SET datestyle = 'DMY';

/* Inserindo dados nas tabelas */
INSERT INTO db.pessoa(nome, email, cpf, data_nasc, endereco, telefone) 
    VALUES('Pedro I', 'pp@email.com', '002', '10-01-1479', 'R. Vasco', NULL),
            ('Pedro II', 'ps@email.com', '003', '10-02-1516', 'R. Flamengo', '5501'),
            ('D João VI', 'dj@email.com', '001', '01-12-1415', 'R. Portugal', NULL),
            ('JJ Xavier', 'jj@email.com', '004', '12-11-1746', 'R. Minas', '5502');

INSERT INTO db.paciente(cpf_pessoa, senha, plano_saude)
    VALUES('002', 'senha1', false), ('003', 'senha2', true);

INSERT INTO db.medico(cpf_pessoa, crm)
    VALUES('001', '111'), ('004', '112');

INSERT INTO db.especialidade(descricao)
    VALUES('Pediatra'), ('Cardiologista'), ('Ortopedista');

INSERT INTO db.medico_especialidade(cpf_medico, id_especialidade)
    VALUES('001', 01), ('004', 02), ('004', 03);

INSERT INTO db.agendamento(cpf_paciente, cpf_medico, dh_consulta, dh_agendamento, valor_consulta)
    VALUES('002', '001', '14-04-1782 16:00', '14-03-1782 10:04:45', '80.00'),
            ('002', '004', '15-04-1782 10:00:00', '14-03-1782 10:04:45', '100.00'),
            ('002', '004', '17-05-1783 08:00:00', '10-05-1783 16:32:00', '100.00'),
            ('003', '001', '17-05-1783 08:30:00', '09-05-1783 09:05:56', default);

/* Atualizando dados das tabelas */
UPDATE db.pessoa
    SET data_nasc = '01-12-1416'
    WHERE cpf = '001';

UPDATE db.pessoa
    SET telefone = '5503',
        email = 'pf@email.com'
    WHERE cpf = '002';

UPDATE db.pessoa
    SET telefone = CONCAT('9', telefone)
    WHERE telefone IS NOT NULL;

UPDATE db.agendamento
    SET dh_consulta = DATE '19-05-1783' + dh_consulta::TIME,
        valor_consulta = '150.00'
    WHERE dh_consulta::DATE = '17-05-1783';

UPDATE db.medico_especialidade
    SET id_especialidade = 01
    WHERE cpf_medico = '004' AND id_especialidade = 02;

/* Deletando dados das tabelas */
DELETE FROM db.agendamento
    WHERE cpf_paciente = '002' AND dh_consulta::DATE = '19-05-1783';

DELETE FROM db.agendamento
    WHERE cpf_medico = '001' AND valor_consulta = 0.0;

DELETE FROM db.paciente
    WHERE plano_saude = true OR cpf_pessoa IN (SELECT cpf FROM db.pessoa WHERE telefone IS NULL);

DELETE FROM db.pessoa
    WHERE cpf = '004';