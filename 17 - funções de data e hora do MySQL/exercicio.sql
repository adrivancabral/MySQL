SELECT NOW();

SELECT DATE_FORMAT(NOW(), '%d/%m/%Y');

SELECT DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i:%s');

SELECT CONCAT('Relatório gerado em: ', DATE_FORMAT(NOW(), '%d/%m/%Y às %H:%i'));