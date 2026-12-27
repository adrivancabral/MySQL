
-- NOW() - Data e hora atuais :
-- Retorna data e hora atuais do servidor MySQL

SELECT NOW() AS data_hora;
-- ANO-MÊS-DIA HORA:MINUTO:SEGUNDO

-- DATE_FORMAT() - Formatar datas
-- Permite apresentar uma data em um formato diferente

SELECT DATE_FORMAT(NOW(), '%d/%m/%y');

-- Código	Significado	            Exemplo
-- %d	    Dia com dois dígitos	27
-- %m	    Mês com dois dígitos	12
-- %Y	    Ano com quatro dígitos	2026
-- %y	    Ano com dois dígitos	26
-- %H	    Hora (24h)	            18
-- %i	    Minutos	                17
-- %s	    Segundos	            00
-- %M	    Nome do mês	            December
-- %W	    Nome do dia da semana	Sunday

-- %m representa mês, enquanto %M representa o nome do mês. E minutos são %i, não %m.

-- Combinando data e hora :

SELECT DATE_FORMAT(NOW(), '%d/%m/%y %H:%i:%s') AS data_hora;

SELECT DATE_FORMAT(NOW(), '%d de %M de %Y');