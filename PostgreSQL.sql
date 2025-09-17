-- Criando a tabela de alunos
CREATE TABLE aluno(
        id SERIAL PRIMARY KEY,
        nome VARCHAR(255),
        cpf CHAR(11),
        observacao TEXT,
        idade INTEGER,
        dinheiro NUMERIC(10,2),
        altura REAL,
        ativo BOOLEAN,
        data_nascimento DATE,
        hora_aula TIME,
        matriculado_em TIMESTAMP
);


INSERT INTO aluno(
    nome,
    cpf,
    observacao,
    idade,dinheiro,
    altura,ativo,
    data_nascimento,
    hora_aula,
    matriculado_em
)
VALUES(
    'Diogo',
    '12345678901',
    'Texto',
    35,
    100.50,
    1.81,
    TRUE,
    '1984-08-27',
    '17:30:00',
    '2020-02-08 12:32:45'
);

-- Deletando a tabela de aluno
DROP TABLE aluno CASCADE;

SELECT * FROM aluno;

 -- Filtrando com WHERE
SELECT * FROM aluno
WHERE id = 1;

-- Realizando UPDATE
UPDATE aluno
    SET
    nome = 'Nico',
    cpf = '10987654321',
    observacao = 'Teste',
    idade = 38,
    dinheiro = 15.23,
    altura = 1.90,
    ativo = FALSE,
    data_nascimento = '1980-01-15',
    hora_aula = '13:00:00',
    matriculado_em = '2020-01-02 15:00:00'
WHERE id = 2;

-- Deletando Aluno
DELETE FROM aluno
WHERE nome = 'Nico';

-- Criando um Alias
SELECT
    nome AS "Nome do Aluno", idade, matriculado_em AS Quando_se_matriculou
FROM aluno;

INSERT INTO aluno(nome)
VALUES
('Vinicius Dias');

INSERT INTO aluno(nome)
VALUES
('Nico Steppat');

INSERT INTO aluno(nome)
VALUES
('João Roberto');

INSERT INTO aluno(nome)
VALUES
('Diego');

SELECT * FROM aluno;

-- Filtrando com WHERE e LIKE, NOT LIKE % _
SELECT *
FROM aluno
WHERE NOME = 'Diogo';

SELECT *
FROM aluno
WHERE NOME LIKE '_iogo';

SELECT *
FROM aluno
WHERE NOME NOT LIKE '_iogo';

SELECT *
FROM aluno
WHERE NOME LIKE '% %';

-- Utilizando IS NULL e NOT NULL
SELECT *
FROM aluno
WHERE cpf IS NULL;

SELECT *
FROM aluno
WHERE cpf IS NOT NULL;

SELECT *
FROM aluno
WHERE idade >= 35;
-- Operadores lógicos: =, <>, >=, <=, >, <, !=.

SELECT *
FROM aluno
WHERE idade BETWEEN 10 AND 35;

SELECT *
FROM aluno
WHERE ativo IS NULL;

SELECT *
FROM aluno
WHERE nome LIKE 'D%'
    AND cpf IS NOT NULL;

SELECT *
FROM aluno
WHERE nome LIKE 'Diogo'
    OR nome LIKE 'Rodrigo'
    OR nome LIKE 'Nico%';

-- Deletando a tabela categoria
DROP TABLE categoria CASCADE;

-- Criando a tabela categoria
CREATE TABLE categoria(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
);

INSERT INTO categoria(nome)
VALUES
('Front-End'),
('Programação'),
('Banco de dados'),
('Ciência de Dados');

SELECT * FROM categoria;

-- Deletando a tabela
DROP TABLE curso;

-- Criando a tabela curso
CREATE TABLE curso(
    id SERIAL PRIMARY KEY, 
    nome VARCHAR(255) NOT NULL, 
    categoria_id INTEGER NOT NULL REFERENCES categoria(id)
);

SELECT * FROM curso;

INSERT INTO curso(nome, categoria_id)
VALUES
    ('HTML',1),
    ('CSS',1),
    ('JS',1),
    ('PHP',2),
    ('Java',2),
    ('C++',2),
    ('PostgreSQL',3),
    ('MySQL',3),
    ('Oracle',3),
    ('SQL Server',3),
    ('SQLite',3),
    ('Pandas',4),
    ('Machine Learning',4),
    ('Power BI',4);

SELECT * FROM curso;
SELECT * FROM aluno;
SELECT * FROM categoria;

-- Deletando a tabela aluno_curso
DROP TABLE aluno_curso;

-- Criando a tabela aluno_curso
CREATE TABLE aluno_curso(
    aluno_id INTEGER NOT NULL REFERENCES aluno(id),
    curso_id INTEGER NOT NULL REFERENCES curso(id),
    PRIMARY KEY (aluno_id, curso_id)
);

INSERT INTO aluno_curso
VALUES 
(1,4), (1,11), (2,1), (2,2), (3,4), (3,3),(4,4),(4,6),(4,5);

SELECT * FROM aluno;
SELECT * FROM aluno_curso;
SELECT * FROM curso;

-- Relatório de numero de cursos que os alunos estao realizando
SELECT
    aluno.nome,
    COUNT(aluno_curso.curso_id) AS numero_cursos
FROM aluno
    JOIN aluno_curso ON aluno_curso.aluno_id = aluno.id
GROUP BY 1
ORDER BY numero_cursos DESC;

-- Relatário de numero de alunos que que realizam o curso
SELECT
    curso.nome,
    COUNT(aluno_curso.aluno_id) numero_alunos
FROM curso
    JOIN aluno_curso ON aluno_curso.curso_id = curso.id
GROUP BY 1
ORDER BY numero_alunos DESC;

SELECT * FROM aluno;
SELECT * FROM categoria;
SELECT * FROM curso;
SELECT * FROM aluno_curso;

-- Operador IN
SELECT *
FROM curso
WHERE categoria_id IN (1,2);

-- Todos os cursos que não possuem espaço no nome (1,2)
SELECT
    id
FROM categoria 
WHERE nome NOT LIKE '% %';

-- Subqueries
SELECT * 
FROM curso
WHERE categoria_id IN (
    SELECT id FROM categoria 
    WHERE nome NOT LIKE '% %');

SELECT
    curso.nome 
FROM curso
WHERE categoria_id IN (
    SELECT id FROM categoria 
    WHERE nome LIKE '% de %');

-- Personalizando tabela
SELECT 
    categoria.nome AS categoria,
    COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria;

-- Usando o FROM como subquerie
SELECT 
    categoria,
    numero_cursos
FROM(
SELECT categoria.nome AS categoria,
    COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria) AS categorias_cursos
WHERE numero_cursos > 3;

-- Utilizar o HAVING deixa uma performance melhor
SELECT 
    categoria.nome AS categoria,
    COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria
     HAVING COUNT(curso.id) > 3;

-- Funções de strings
SELECT * FROM aluno;

SELECT
    (nome || ' tem ' || idade || ' anos') AS nome_idade 
FROM aluno;

-- Ignorando os espaços NULL usando o CONCAT
SELECT
    CONCAT(nome, ' ' ,idade, ' ', NULL) AS nome_idade
FROM aluno;

-- Remover espaço no inicio ou no fim com TRIM
SELECT
    TRIM(CONCAT(nome, ' ' ,idade, ' ', NULL)) AS nome_idade
FROM aluno;

-- Funções de data
SELECT *
    FROM aluno;

-- Exemplo com o DATE e NOW
SELECT
    (nome || ' possui o cpf ' || cpf || ' ') AS nome_cpf,
(NOW()::DATE - data_nascimento) / 365 AS idade
FROM aluno;

SELECT
    CONCAT(nome, ' possui o cpf ', cpf, ' ') AS nome_cpf,
(NOW()::DATE - data_nascimento) / 365 AS idade
FROM aluno;

-- Função mais simples AGE e utilizando o EXTRACT
SELECT nome || ' possui o cpf ' || cpf || ' ') AS nome_cpf,
    EXTRACT(YEAR FROM AGE(data_nascimento)) AS idade
FROM aluno;

-- Usando o COALESCE para substituit valores nulos
SELECT CONCAT(nome, ' possui o CPF ', cpf, COALESCE(cpf, 'Não informado'), ' ') AS nome_cpf,
    COALESCE(EXTRACT(YEAR FROM AGE(data_nascimento)), 0) AS idade
FROM aluno;

--Usando o ::TEXT para texto para valores nulos
SELECT CONCAT(nome, ' possui o CPF ', cpf, COALESCE(cpf, 'Não informado'), ' ') AS nome_cpf,
    COALESCE(EXTRACT(YEAR FROM AGE(data_nascimento)) ::TEXT, 'Idade não informada') AS idade
FROM aluno;

-- Também existe o CAST
SELECT 
    CONCAT(nome, ' possui o CPF ', COALESCE(cpf, 'Não informado')) AS nome_cpf,
    COALESCE(CAST(EXTRACT(YEAR FROM AGE(data_nascimento)) AS TEXT), 'Idade não informada') AS idade
FROM aluno;


-- Conversão de dados ::
SELECT NOW() ::DATE;

-- Funções de conversão TO_CHAR
SELECT TO_CHAR(NOW(), 'DD/MM/YY');

SELECT TO_CHAR(NOW(), 'DD/MONTH/YY');

SELECT 128.4 ::REAL;
SELECT TO_CHAR(128.4 ::REAL, '999D99');

-- Nomear tabelas
SELECT 
    categoria,
    numero_cursos
FROM(
SELECT categoria.nome AS categoria,
    COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria) AS categorias_cursos
WHERE numero_cursos > 3;

-- Criando a VIEW
CREATE VIEW vw_cursos_por_categoria AS
SELECT categoria.nome AS categoria,
    COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria;

SELECT * FROM vw_cursos_por_categoria;

CREATE VIEW vw_cursos_programacao AS
SELECT *
FROM curso
WHERE categoria_id = 2;

SELECT * FROM vw_cursos_programacao;

-- Trabalhando na VIEW
SELECT *
FROM vw_cursos_programacao
WHERE nome = 'PHP';

SELECT *
FROM vw_cursos_por_categoria
    JOIN categoria ON categoria.nome = vw_cursos_por_categoria.categoria;

SELECT categoria.id AS categoria_id,
        vw_cursos_por_categoria.*
FROM vw_cursos_por_categoria
    JOIN categoria ON categoria.nome = vw_cursos_por_categoria.categoria;



