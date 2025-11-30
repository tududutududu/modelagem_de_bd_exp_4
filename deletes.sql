-- DELETE 1: Remover usuário sem multas e sem empréstimos ativos
DELETE FROM Usuario 
WHERE multa = 0.00 
AND id NOT IN (
    SELECT usuario 
    FROM Emprestimo 
    WHERE data_devolucao IS NULL
);

-- DELETE 2: Remover livro que nunca foi emprestado
DELETE FROM Livro 
WHERE id NOT IN (SELECT livro FROM Emprestimo);

-- DELETE 3: Remover empréstimos antigos já devolvidos (anteriores a 2023)
DELETE FROM Emprestimo 
WHERE data_devolucao IS NOT NULL 
AND data_emprestimo < '2023-01-01';

-- DELETE 4: Remover usuário específico (com verificação de empréstimos)
DELETE FROM Usuario 
WHERE cpf = '567.890.123-44' 
AND id NOT IN (
    SELECT usuario 
    FROM Emprestimo 
    WHERE data_devolucao IS NULL
);

-- DELETE 5: Limpar registros de empréstimos de um livro específico
DELETE FROM Emprestimo 
WHERE livro = 7;
