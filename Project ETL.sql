/*Tirando espaço extra do começo e fim do texto*/

UPDATE
	vendas_sem_duplicata
SET
	sobrenome = TRIM (sobrenome)
WHERE
	sobrenome <> TRIM (sobrenome)
;

/*Verificando si o valor é Null*/
SELECT
	nome,
	LENGTH(nome) AS tamanho
FROM
	vendas_sem_duplicata
WHERE
	nome IS NULL
	OR nome = ''
	OR TRIM (nome) = '' ;

/*Subtistuindo nomes nulos*/

UPDATE
	vendas_sem_duplicata
SET
	nome = 'Desconhecido'
WHERE
	nome = '';

/*Subtistuindo tipo de pagamentos nulos*/

UPDATE
	vendas_sem_duplicata
SET
	tipo_pagamento = 'Não informado'
WHERE
	tipo_pagamento = '';

/*Remover vendas com quantidade  0*/
	
	DELETE
FROM
	vendas_sem_duplicata
WHERE
	quantidade = 0;

/*Criando coluna com valor total*/
	
ALTER TABLE vendas_sem_duplicata 
ADD COLUMN valor_total NUMERIC(12, 2);

UPDATE
	vendas_sem_duplicata vsd
SET
	valor_total = vsd.quantidade * vsd.preco_unitario 

SELECT
	*
FROM
	vendas_sem_duplicata vsd
