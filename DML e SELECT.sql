-- 1. 
SELECT *
FROM Empregado
WHERE dnum = 5;

-- 2. 
SELECT *
FROM Empregado
WHERE salario > 3000.00;

-- 3. 
SELECT *
FROM Empregado
WHERE dnum = 5 AND salario > 3000.00;

-- 4.  
SELECT *
FROM Empregado
WHERE (dnum = 5 AND salario > 3000.00)
   OR (dnum = 4 AND salario > 2000.00);

-- 5. 
SELECT pnome, salario
FROM Empregado;

-- 6.
SELECT pnome, salario
FROM Empregado
WHERE dnum = 5;

-- 7. 
SELECT DISTINCT e.RG
FROM Empregado e
WHERE e.dnum = 5
UNION
SELECT DISTINCT s.supRG
FROM Empregado s
WHERE s.dnum = 5 AND s.supRG IS NOT NULL;

-- 8. 
SELECT DISTINCT e.pnome
FROM Empregado e
JOIN Dependente d ON d.dep_nome = e.pnome;

-- 9. 
SELECT e.pnome AS emp_pnome, d.dep_nome
FROM Empregado e
CROSS JOIN Dependente d;

-- 10. 
SELECT e.pnome, e.unome, d.dep_nome
FROM Empregado e
JOIN Dependente d ON d.empRG = e.RG;

-- 11. 
SELECT d.dnum, d.dnome, e.pnome AS gerente_pnome, e.unome AS gerente_unome
FROM Departamento d
JOIN Empregado e ON e.RG = d.gerRG;

-- 12. 
SELECT dnum, dnome, localizacao
FROM Departamento
NATURAL JOIN Localizacao;

-- 13. 
SELECT e.pnome, e.unome, p.pnome AS projeto
FROM Empregado e
JOIN Trabalha_em te ON te.RG = e.RG
JOIN Projeto p ON p.pnum = te.pnum;

-- 14. 
SELECT DISTINCT e.pnome, e.unome
FROM Empregado e
JOIN Trabalha_em te ON te.RG = e.RG
JOIN Projeto p ON p.pnum = te.pnum
WHERE p.dnum = 5;

-- 15.
SELECT COUNT(*) AS qtd_empregados
FROM Empregado;

-- 16.
SELECT d.dnum, COUNT(e.RG) AS qtd_empregados
FROM Departamento d
LEFT JOIN Empregado e ON e.dnum = d.dnum
GROUP BY d.dnum
ORDER BY d.dnum;

-- 17. 
SELECT d.dnum, AVG(e.salario) AS media_salarial
FROM Departamento d
LEFT JOIN Empregado e ON e.dnum = d.dnum
GROUP BY d.dnum
ORDER BY d.dnum;

-- 18. 
SELECT e.pnome, e.unome, e.rua, e.cidade, e.estado
FROM Empregado e
JOIN Departamento d ON d.dnum = e.dnum
WHERE d.dnome = 'Pesquisa';

-- 19. 
SELECT p.pnum, p.dnum, g.pnome AS gerente_pnome, g.unome AS gerente_unome, g.sexo
FROM Projeto p
JOIN Departamento d ON d.dnum = p.dnum
JOIN Empregado g ON g.RG = d.gerRG
WHERE p.localizacao = 'Londrina';
