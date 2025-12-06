use tamayo_briceno_dulmyanahi

CREATE USER 'doctor'@'%' IDENTIFIED BY 'd1234';
GRANT SELECT, INSERT ON tamayo_briceno_dulmyanahi.* TO 'doctor'@'%';
CREATE USER 'nurse'@'%' IDENTIFIED BY 'n1234';
GRANT SELECT ON tamayo_briceno_dulmyanahi.* TO 'nurse'@'%';
CREATE USER 'aux_warehouse'@'%' IDENTIFIED BY 'a1234';
GRANT SELECT, INSERT, DELETE ON tamayo_briceno_dulmyanahi.* TO 'aux_warehouse'@'%';