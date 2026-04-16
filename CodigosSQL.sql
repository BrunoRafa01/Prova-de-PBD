CREATE DATABASE IF NOT EXISTS EscolaDB;
USE EscolaDB;

CREATE TABLE Turma (
    idTurma INT NOT NULL AUTO_INCREMENT,
    periodo INT,
    turno VARCHAR(45),
    PRIMARY KEY (idTurma)
);

CREATE TABLE Professor (
    idProfessor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(45),
    especialidade VARCHAR(45),
    PRIMARY KEY (idProfessor)
);

CREATE TABLE Aluno (
    idAluno INT NOT NULL AUTO_INCREMENT,
    matricula VARCHAR(45),
    nome VARCHAR(45),
    dataNascimento DATETIME,
    PRIMARY KEY (idAluno)
);

CREATE TABLE Disciplina (
    idDisciplina INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(45),
    cargaHoraria INT,
    idProfessor INT,
    idTurma INT,
    PRIMARY KEY (idDisciplina),
    CONSTRAINT fk_Disciplina_Professor FOREIGN KEY (idProfessor) REFERENCES Professor(idProfessor),
    CONSTRAINT fk_Disciplina_Turma FOREIGN KEY (idTurma) REFERENCES Turma(idTurma)
);

CREATE TABLE Matricula (
    idAluno INT NOT NULL,
    idDisciplina INT NOT NULL,
    nota FLOAT,
    frequencia INT,
    PRIMARY KEY (idAluno, idDisciplina),
    CONSTRAINT fk_Matricula_Aluno FOREIGN KEY (idAluno) REFERENCES Aluno(idAluno),
    CONSTRAINT fk_Matricula_Disciplina FOREIGN KEY (idDisciplina) REFERENCES Disciplina(idDisciplina)
);

SELECT matricula, nome, dataNascimento 
FROM Aluno;

SELECT 
    a.nome AS Nome_Aluno, 
    d.nome AS Disciplina, 
    m.nota, 
    m.frequencia
FROM Aluno a
INNER JOIN Matricula m ON a.idAluno = m.idAluno
INNER JOIN Disciplina d ON m.idDisciplina = d.idDisciplina;

SELECT 
    p.nome AS Professor, 
    p.especialidade, 
    d.nome AS Disciplina, 
    d.cargaHoraria
FROM Professor p
INNER JOIN Disciplina d ON p.idProfessor = d.idProfessor;

SELECT 
    d.nome AS Disciplina, 
    ROUND(AVG(m.nota), 2) AS Media_Turma
FROM Disciplina d
INNER JOIN Matricula m ON d.idDisciplina = m.idDisciplina
GROUP BY d.nome;

SELECT 
    a.nome AS Nome_Aluno, 
    d.nome AS Disciplina, 
    m.nota
FROM Aluno a
INNER JOIN Matricula m ON a.idAluno = m.idAluno
INNER JOIN Disciplina d ON m.idDisciplina = d.idDisciplina
WHERE m.nota < 6.0;