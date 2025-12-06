START TRANSACTION;

INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(200,'Dr. Mateo',NULL,'Alvarez','+1-555-2201','malvarez@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(201,'Dr. Lucia','A','Vega','+1-555-2202','lvega@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(202,'Dr. Bruno','C','Castro','+1-555-2203','bcastro@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(203,'Dr. Elena',NULL,'Marin','+1-555-2204','emarin@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(204,'Dr. Hugo','F','Reyes','+1-555-2205','hreyes@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(205,'Dr. Sara','B','Muñoz','+1-555-2206','smunoz@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(206,'Dr. Ivan',NULL,'Castillo','+1-555-2207','icastillo@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(207,'Dr. Nora','D','Paz','+1-555-2208','npaz@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(208,'Dr. Raul','E','Lopez','+1-555-2209','rlopez@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(209,'Dr. Marta','G','Serrano','+1-555-2210','mserrano@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(200,NULL,NULL,'Pedro',NULL,'Suarez','1990-02-02','pedro.s@example.com','+1-555-3301',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(201,NULL,NULL,'Mariana','L','Herrera','1987-05-15','mariana.h@example.com','+1-555-3302',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(202,NULL,NULL,'Luis','F','Ortega','1978-11-11','luis.o@example.com','+1-555-3303',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(203,NULL,NULL,'Ana',NULL,'Paredes','1995-07-07','ana.p@example.com','+1-555-3304',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(204,NULL,NULL,'Roberto','S','Lozano','1965-09-09','roberto.l@example.com','+1-555-3305',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(205,NULL,NULL,'Lucia','M','Campos','1999-03-03','lucia.c@example.com','+1-555-3306',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(206,NULL,NULL,'Mateo',NULL,'Benitez','1982-12-12','mateo.b@example.com','+1-555-3307',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(207,NULL,NULL,'Sofia','P','Ramos','2003-06-06','sofia.r@example.com','+1-555-3308',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(208,NULL,NULL,'Diego','A','Castro','1998-01-01','diego.c@example.com','+1-555-3309',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(209,NULL,NULL,'Isabel','C','Mendoza','1994-04-04','isabel.m@example.com','+1-555-3310',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

COMMIT;