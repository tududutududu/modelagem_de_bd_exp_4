-- Inserir livros
INSERT INTO Livro (titulo, autor, isbn, capa) VALUES
('Dom Casmurro', 'Machado de Assis', '978-85-7232-144-9', 'capa_dom_casmurro.jpg'),
('1984', 'George Orwell', '978-85-359-0277-5', 'capa_1984.jpg'),
('O Senhor dos Anéis', 'J.R.R. Tolkien', '978-85-359-0278-2', 'capa_senhor_aneis.jpg'),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', '978-85-325-1111-1', 'capa_harry_potter.jpg'),
('Orgulho e Preconceito', 'Jane Austen', '978-85-7232-677-2', 'capa_orgulho_preconceito.jpg'),
('A Revolução dos Bichos', 'George Orwell', '978-85-7232-213-2', 'capa_revolucao_bichos.jpg'),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', '978-85-7232-431-0', 'capa_pequeno_principe.jpg');

-- Inserir usuários
INSERT INTO Usuario (cpf, nome, multa) VALUES
('123.456.789-00', 'Ana Silva', 0.00),
('234.567.890-11', 'Carlos Oliveira', 15.50),
('345.678.901-22', 'Marina Santos', 0.00),
('456.789.012-33', 'Pedro Costa', 25.00),
('567.890.123-44', 'Juliana Pereira', 0.00);

-- Inserir empréstimos
INSERT INTO Emprestimo (livro, usuario, data_emprestimo, data_devolucao) VALUES
(1, 1, '2024-01-15', '2024-01-30'),
(2, 2, '2024-02-01', NULL),
(3, 3, '2024-02-10', '2024-02-25'),
(4, 1, '2024-02-15', NULL),
(5, 4, '2024-02-20', NULL),
(6, 5, '2024-01-20', '2024-02-05'),
(7, 2, '2024-02-18', NULL);
