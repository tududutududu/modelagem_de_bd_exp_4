-- Consulta 1: Livros atualmente emprestados
SELECT 
    l.titulo as "Livro",
    l.autor as "Autor",
    u.nome as "Usuário",
    e.data_emprestimo as "Data do Empréstimo"
FROM Emprestimo e
JOIN Livro l ON e.livro = l.id
JOIN Usuario u ON e.usuario = u.id
WHERE e.data_devolucao IS NULL
ORDER BY e.data_emprestimo;

-- Consulta 2: Usuários com multa
SELECT 
    nome as "Usuário",
    cpf as "CPF",
    multa as "Multa (R$)"
FROM Usuario
WHERE multa > 0
ORDER BY multa DESC;

-- Consulta 3: Histórico de empréstimos de um usuário específico
SELECT 
    u.nome as "Usuário",
    l.titulo as "Livro Emprestado",
    e.data_emprestimo as "Data Empréstimo",
    e.data_devolucao as "Data Devolução"
FROM Emprestimo e
JOIN Livro l ON e.livro = l.id
JOIN Usuario u ON e.usuario = u.id
WHERE u.cpf = '234.567.890-11'
ORDER BY e.data_emprestimo DESC;

-- Consulta 4: Top 3 autores mais emprestados
SELECT 
    l.autor as "Autor",
    COUNT(e.id) as "Total de Empréstimos"
FROM Livro l
JOIN Emprestimo e ON l.id = e.livro
GROUP BY l.autor
ORDER BY COUNT(e.id) DESC
LIMIT 3;

-- Consulta 5: Livros disponíveis para empréstimo
SELECT 
    titulo as "Livro Disponível",
    autor as "Autor"
FROM Livro
WHERE id NOT IN (
    SELECT livro 
    FROM Emprestimo 
    WHERE data_devolucao IS NULL
)
ORDER BY titulo;
