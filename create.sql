-- Criar banco de dados
CREATE DATABASE biblioteca_db;

-- Conectar ao banco
\c biblioteca_db;

-- Criar tabelas
CREATE TABLE Livro (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    capa VARCHAR(500)
);

CREATE TABLE Usuario (
    id SERIAL PRIMARY KEY,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    nome VARCHAR(255) NOT NULL,
    multa DECIMAL(10,2) DEFAULT 0.00
);

CREATE TABLE Emprestimo (
    id SERIAL PRIMARY KEY,
    livro INTEGER NOT NULL,
    usuario INTEGER NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    FOREIGN KEY (livro) REFERENCES Livro(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario) REFERENCES Usuario(id) ON DELETE CASCADE
);
