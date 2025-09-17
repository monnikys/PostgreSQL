# 📚 Guia SQL Didático (PostgreSQL)

Este repositório traz exemplos práticos de **SQL no PostgreSQL**, com comandos desde o **CRUD básico** até consultas avançadas com **JOIN, GROUP BY, Subqueries e Views**.  
Ideal para iniciantes, estudantes e revisão rápida! ⚡

---

## 📑 Índice
1. [Criação de Tabelas](#-criação-de-tabelas)
2. [Inserindo Dados](#-inserindo-dados-na-tabela-aluno)
3. [Consultas Básicas](#-consultas-básicas)
4. [Alias (apelidos de colunas)](#-alias-apelidos-de-colunas)
5. [Inserindo Mais Alunos](#-inserindo-mais-alunos)
6. [Filtros com LIKE, NOT LIKE e IS NULL](#-filtros-com-like-not-like-e-is-null)
7. [Relacionamentos: Categoria e Curso](#-relacionamentos-categoria-e-curso)
8. [Relacionamento N:N (alunos e cursos)](#-relacionamento-nn-alunos-e-cursos)
9. [Relatórios com JOIN e GROUP BY](#-relatórios-com-join-e-group-by)
10. [Subqueries](#-subqueries)
11. [Funções de Strings](#-funções-de-strings)
12. [Funções de Data](#-funções-de-data)
13. [COALESCE e Conversões](#-coalesce-e-conversões)
14. [Conversão e Formatação](#-conversão-e-formatação)
15. [Views](#-views)
16. [Conclusão](#-conclusão)

---

## 🏗️ Criação de Tabelas

### Criando a tabela `aluno`
```sql
CREATE TABLE aluno(
    id SERIAL PRIMARY KEY,         -- Identificador único automático
    nome VARCHAR(255),             -- Nome do aluno (até 255 caracteres)
    cpf CHAR(11),                  -- CPF (11 dígitos fixos)
    observacao TEXT,               -- Campo livre para observações
    idade INTEGER,                 -- Idade do aluno
    dinheiro NUMERIC(10,2),        -- Valores monetários com 2 casas decimais
    altura REAL,                   -- Altura (ponto flutuante simples)
    ativo BOOLEAN,                 -- Situação do aluno (ativo/inativo)
    data_nascimento DATE,          -- Apenas a data
    hora_aula TIME,                -- Apenas a hora
    matriculado_em TIMESTAMP       -- Data e hora juntas
);
```

### ➕ Inserindo dados na tabela aluno
```sql
INSERT INTO aluno(
    nome, cpf, observacao, idade, dinheiro,
    altura, ativo, data_nascimento, hora_aula, matriculado_em
) VALUES (
    'Diogo', '12345678901', 'Texto', 35, 100.50,
    1.81, TRUE, '1984-08-27', '17:30:00', '2020-02-08 12:32:45'
);
```

## 🗑️ Deletando Tabelas
```sql
DROP TABLE aluno CASCADE; -- Deletando a tabela de aluno e tudo relacionado (CASCADE)
DROP TABLE categoria CASCADE; -- Deletando a tabela de categoria e tudo relacionado (CASCADE)
DROP TABLE curso;
DROP TABLE aluno_curso;
```

## 🔍 Consultas Básicas

### Selecionando tudo
```sql
-- Selecionando todos os registros
SELECT * FROM aluno;
```
### Usando `WHERE`
```sql
-- Filtrando com WHERE
SELECT * FROM aluno
WHERE id = 1;
```

### ✏️ Atualizando registros (`UPDATE`)
```sql
-- Realizando UPDATE (atualizando o aluno com id = 2)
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
```

### ❌ Deletando registros (`DELETE`)
```sql
-- Deletando aluno pelo nome
DELETE FROM aluno
WHERE nome = 'Nico';
```

## 🏷️ Alias (apelidos de colunas)
```sql
-- Criando apelidos para colunas no SELECT
SELECT
    nome AS "Nome do Aluno",
    idade,
    matriculado_em AS Quando_se_matriculou
FROM aluno;
```
## ✍️ Inserindo Mais Alunos

```sql
INSERT INTO aluno(nome) VALUES ('Vinicius Dias');
INSERT INTO aluno(nome) VALUES ('Nico Steppat');
INSERT INTO aluno(nome) VALUES ('João Roberto');
INSERT INTO aluno(nome) VALUES ('Diego');

-- Verificando os alunos cadastrados
SELECT * FROM aluno;
```

## 🔠 Filtros com `LIKE`, `NOT LIKE` e `IS NULL`

### Utilizando o `LIKE`

```sql
-- Comparação exata
SELECT *
FROM aluno 
WHERE nome = 'Diogo';

-- Usando curingas:
-- _ = um caractere, % = qualquer sequência de caracteres
SELECT * 
FROM aluno 
WHERE nome 
LIKE '_iogo';   -- Encontra "Diogo"
```
### Utilizando o `NOT LIKE`

```sql
-- Nomes com iogo após uma letra inicial
SELECT * 
FROM aluno 
WHERE nome 
NOT LIKE '_iogo';

-- Nomes com espaços 
SELECT * 
FROM aluno 
WHERE nome 
LIKE '% %';     
```

### Utilizando o `IS NULL` e `IS NOT NULL`
```sql
-- Verificando valores nulos
SELECT * 
FROM aluno 
WHERE cpf IS NULL;
-- Verificando valores não nulos
SELECT * 
FROM aluno 
WHERE cpf IS NOT NULL;
```

### Operadores lógicos e `BETWEEN`

```sql
-- Operadores lógicos (=, <>, >=, <=, >, <, !=)
SELECT * 
FROM aluno 
WHERE idade >= 35;

-- Utilizando o BETWEEN para buscar valores dentro de um número
SELECT * 
FROM aluno 
WHERE idade 
    BETWEEN 10 AND 35;
```

### Condições compostas utilizando filtros
```sql
-- Usando condições compostas com LIKE, AND e IS NOT NULL
SELECT * 
FROM aluno 
WHERE nome 
    LIKE 'D%' 
        AND cpf IS NOT NULL;

-- Usando condições compostas com OR E LIKE
SELECT * 
FROM aluno 
WHERE nome 
LIKE 'Diogo' 
    OR nome 
        LIKE 'Rodrigo'
    OR 
        nome LIKE 'Nico%';

```

## 🔗 Relacionamentos: Categoria e Curso

### 🗑️ Deletando a tabela categoria
```sql
DROP TABLE categoria CASCADE;
```

### Criando a tabela categoria
```sql
CREATE TABLE categoria(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
);
```
### ➕ Inserindo dados na tabela categoria
```sql
-- Inserindo categorias
INSERT INTO categoria(nome)
VALUES
('Front-End'),
('Programação'),
('Banco de dados'),
('Ciência de Dados');

SELECT * FROM categoria; -- Verificando as categorias cadastradas
```
### 🗑️ Deletando a tabela curso
```sql
DROP TABLE curso;
```

### Criando a tabela curso
```sql
CREATE TABLE curso(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    categoria_id INTEGER NOT NULL REFERENCES categoria(id)
);
```

### ➕ Inserindo dados de cursos com suas categorias
```sql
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
```

### Consultando tabelas
```sql
-- Consultando as tabelas
SELECT * FROM curso;
SELECT * FROM aluno;
SELECT * FROM categoria;
```

## 🔗 Relacionamento N:N (alunos e cursos)

### 🗑️ Deletando a tabela aluno_curso
```sql
DROP TABLE aluno_curso;
```
### Criação de tabela aluno_curso

```sql
-- Criando a tabela intermediária aluno_curso
CREATE TABLE aluno_curso(
    aluno_id INTEGER NOT NULL REFERENCES aluno(id),
    curso_id INTEGER NOT NULL REFERENCES curso(id),
    PRIMARY KEY (aluno_id, curso_id)
);
```

### ➕ Inserindo registros (aluno_id, curso_id)
```sql
INSERT INTO aluno_curso
VALUES 
(1,4), (1,11), (2,1), (2,2), (3,4), (3,3),(4,4),(4,6),(4,5);
```

### Consultas de verificação
```sql
SELECT * FROM aluno;
SELECT * FROM aluno_curso;
SELECT * FROM curso;
```

## 📊 Relatórios com `JOIN` e `GROUP BY`

### Número de cursos que cada aluno está realizando
```sql
SELECT
    aluno.nome,
    COUNT(aluno_curso.curso_id) AS numero_cursos
FROM aluno
    JOIN aluno_curso ON aluno_curso.aluno_id = aluno.id
GROUP BY aluno.nome
ORDER BY numero_cursos DESC;
```

### Número de alunos em cada curso
```sql
SELECT
    curso.nome,
    COUNT(aluno_curso.aluno_id) AS numero_alunos
FROM curso
    JOIN aluno_curso ON aluno_curso.curso_id = curso.id
GROUP BY curso.nome
ORDER BY numero_alunos DESC;
```

## 📑 Subqueries

```sql
-- Cursos de categorias sem espaço no nome
SELECT * 
FROM curso
WHERE categoria_id IN (
    SELECT id FROM categoria 
    WHERE nome NOT LIKE '% %'
);

-- Cursos de categorias que contenham "de" no nome
SELECT curso.nome 
FROM curso
WHERE categoria_id IN (
    SELECT id FROM categoria 
    WHERE nome LIKE '% de %'
);

```

## 🛠️ Funções de Strings

```sql
-- Concatenando informações
SELECT 
    (nome || ' tem ' || idade || ' anos') AS nome_idade 
FROM aluno;

-- Ignorando valores NULL no CONCAT
SELECT 
    CONCAT(nome, ' ' ,idade, ' ', NULL) AS nome_idade 
FROM aluno;

-- Removendo espaços extras com TRIM
SELECT 
    TRIM(CONCAT(nome, ' ' ,idade, ' ', NULL)) AS nome_idade 
FROM aluno;

```

## 📆 Funções de Data
```sql
-- Exemplo usando NOW e calculando idade aproximada
SELECT
    (nome || ' possui o cpf ' || cpf || ' ') AS nome_cpf,
    (NOW()::DATE - data_nascimento) / 365 AS idade
FROM aluno;

-- Função AGE + EXTRACT (mais precisa)
SELECT nome || ' possui o cpf ' || cpf || ' ' AS nome_cpf,
       EXTRACT(YEAR FROM AGE(data_nascimento)) AS idade
FROM aluno;

```

## 🔄 COALESCE e Conversões
```sql
-- Substituindo valores nulos com COALESCE
SELECT 
    CONCAT(nome, ' possui o CPF ', COALESCE(cpf, 'Não informado')) AS nome_cpf,
    COALESCE(EXTRACT(YEAR FROM AGE(data_nascimento)), 0) AS idade
FROM aluno;

-- Convertendo valores para texto (::TEXT ou CAST)
SELECT 
    CONCAT(nome, ' possui o CPF ', COALESCE(cpf, 'Não informado')) AS nome_cpf,
    COALESCE(EXTRACT(YEAR FROM AGE(data_nascimento))::TEXT, 'Idade não informada') AS idade
FROM aluno;

-- Utilizando o CAST
SELECT 
    CONCAT(nome, ' possui o CPF ', COALESCE(cpf, 'Não informado')) AS nome_cpf,
    COALESCE(CAST(EXTRACT(YEAR FROM AGE(data_nascimento)) AS TEXT), 'Idade não informada') AS idade
FROM aluno;

```

## 🔄 Conversão e Formatação
```sql
-- Conversão de data
SELECT NOW() ::DATE;

-- Formatando datas
SELECT TO_CHAR(NOW(), 'DD/MM/YY');
SELECT TO_CHAR(NOW(), 'DD/MONTH/YY');

-- Formatando números
SELECT 128.4 ::REAL;
SELECT TO_CHAR(128.4 ::REAL, '999D99');
```

## 👀 Views

### Criando uma view de cursos por categoria

```sql
CREATE VIEW vw_cursos_por_categoria AS
SELECT 
        categoria.nome AS categoria,
       COUNT(curso.id) AS numero_cursos
FROM categoria
    JOIN curso ON curso.categoria_id = categoria.id
GROUP BY categoria;

SELECT * FROM vw_cursos_por_categoria; -- Verificando a view cadastrada
```

### Criando uma view apenas para cursos de programação

```sql
CREATE VIEW vw_cursos_programacao AS
SELECT *
FROM curso
WHERE categoria_id = 2;

SELECT * FROM vw_cursos_programacao; -- Verificando a view cadastrada
```

### Consultando views

```sql
-- Consultando a view de cursos_programacao
SELECT * 
FROM vw_cursos_programacao 
WHERE nome = 'PHP';

-- Consultando a view de cursos_por_categoria
SELECT * 
FROM vw_cursos_por_categoria
    JOIN categoria ON categoria.nome = vw_cursos_por_categoria.categoria;
```

## 📌 Conclusão

Este guia cobre:

✔️ Criação de tabelas e relacionamentos

✔️ CRUD completo (`INSERT`,`SELECT`, `UPDATE`, `DELETE`)

✔️ Filtros avançados (`LIKE`, `NULL`, `BETWEEN`, `IN`)

✔️ Relatórios com `JOIN`, `GROUP BY`, `HAVING`

✔️ Subqueries, Views e Funções úteis

👉 Use este material como apostila prática de SQL no PostgreSQL 🚀

