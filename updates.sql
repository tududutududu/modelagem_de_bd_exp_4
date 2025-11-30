-- UPDATE 1: Registrar devolução de um livro
UPDATE Emprestimo 
SET data_devolucao = CURRENT_DATE 
WHERE livro = 2 AND data_devolucao IS NULL;

-- UPDATE 2: Aplicar multa a um usuário por atraso
UPDATE Usuario 
SET multa = multa + 10.00 
WHERE id = 4;

-- UPDATE 3: Corrigir informação do livro
UPDATE Livro 
SET autor = 'J. R. R. Tolkien' 
WHERE titulo = 'O Senhor dos Anéis';

-- UPDATE 4: Quitar multa de usuário
UPDATE Usuario 
SET multa = 0.00 
WHERE nome = 'Carlos Oliveira';

-- UPDATE 5: Atualizar capa do livro
UPDATE Livro 
SET capa = 'nova_capa_pequeno_principe.jpg' 
WHERE titulo = 'O Pequeno Príncipe';
