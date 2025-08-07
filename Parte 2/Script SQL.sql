################QUESTÃO 1############################
CREATE TABLE Genero (
	cd_genero INTEGER not null primary key,
	ds_genero VARCHAR(30)
);

CREATE TABLE Censura (
	cd_censura INTEGER not null primary key,
	ds_censura VARCHAR(30)
);

CREATE TABLE Ator (
	cd_ator INTEGER not null primary key,
	nm_ator VARCHAR(50)
);

CREATE TABLE Filme (
	cd_filme INTEGER not null primary key,
	cd_censura INTEGER NOT NULL, 
	cd_genero INTEGER NOT NULL,
	FOREIGN KEY (cd_censura) REFERENCES Censura(cd_censura),
   FOREIGN KEY (cd_genero) REFERENCES Genero(cd_genero),
	nm_filme VARCHAR(50),
	ds_sinopse VARCHAR(250),
	nr_duracao VARCHAR(20),
	dt_lancamento DATE,	
	fl_dublado CHAR(1)
);

CREATE TABLE filme_ator (
	cd_filme_ator INTEGER not null primary key,
	cd_filme INTEGER NOT NULL, 
	cd_ator INTEGER NOT NULL,
	FOREIGN KEY (cd_filme) REFERENCES Filme(cd_filme),
   FOREIGN KEY (cd_ator) REFERENCES Ator(cd_ator)	
);
##########################################################



############QUESTÃO 2#####################################
SELECT filme.nm_filme
FROM Filme
WHERE cd_censura = 1 AND
fl_dublado = 'S' AND
cd_genero = 6 
ORDER BY dt_lancamento;
##########################################################




############QUESTÃO 3#####################################
SELECT Censura.ds_censura, COUNT(Filme.cd_filme) AS quantidade_de_filmes
FROM Censura
LEFT JOIN Filme ON Filme.cd_censura = Censura.cd_censura
GROUP BY Censura.ds_censura
ORDER BY quantidade_de_filmes DESC;
##########################################################



############QUESTÃO 4#####################################
SELECT Filme.nm_filme
FROM filme_ator
JOIN Filme ON filme_ator.cd_filme = Filme.cd_filme
GROUP BY Filme.cd_filme, Filme.nm_filme
HAVING COUNT(filme_ator.cd_ator) > 1;
##########################################################




############QUESTÃO 5#####################################
SELECT Ator.nm_ator
FROM Ator
LEFT JOIN filme_ator ON Ator.cd_ator = filme_ator.cd_ator
WHERE filme_ator.cd_ator IS NULL;
##########################################################
