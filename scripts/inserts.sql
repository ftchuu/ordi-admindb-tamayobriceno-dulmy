SET FOREIGN_KEY_CHECKS = 0;

-- Contact_Info
INSERT INTO `Contact_Info` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(1,'Alice','M','Smith','+1-555-0001','alice@example.com',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Contact_Info` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(2,'Bob','J','Brown','+1-555-0002','bob@example.com',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Contact_Info` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(3,'Carla','L','Garcia','+1-555-0003','carla@example.com',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Contact_Info` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(4,'David',NULL,'Lee','+1-555-0004','david@example.com',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Contact_Info` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(5,'Eva','S','Martinez','+1-555-0005','eva@example.com',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Insurer
INSERT INTO `Insurer` (`id`,`name`,`addres`,`created_by`,`updated_by`) VALUES
(1,'HealthCo','123 Main St',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Insurer` (`id`,`name`,`addres`,`created_by`,`updated_by`) VALUES
(2,'MediCare','45 Elm Ave',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Insurer` (`id`,`name`,`addres`,`created_by`,`updated_by`) VALUES
(3,'Wellness Inc','78 Oak Blvd',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Insurer` (`id`,`name`,`addres`,`created_by`,`updated_by`) VALUES
(4,'SecureHealth','9 Pine Rd',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Insurer` (`id`,`name`,`addres`,`created_by`,`updated_by`) VALUES
(5,'FamilyCare','200 River Ln',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Medicine
INSERT INTO `Medicine` (`id`,`name`,`created_by`,`updated_by`) VALUES
(1,'Paracetamol',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Medicine` (`id`,`name`,`created_by`,`updated_by`) VALUES
(2,'Ibuprofen',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Medicine` (`id`,`name`,`created_by`,`updated_by`) VALUES
(3,'Amoxicillin',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Medicine` (`id`,`name`,`created_by`,`updated_by`) VALUES
(4,'Atorvastatin',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Medicine` (`id`,`name`,`created_by`,`updated_by`) VALUES
(5,'Amlodipine',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Doctor
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(1,'Dr. John','A','Doe','+1-555-0101','jdoe@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(2,'Dr. Mary','B','Adams','+1-555-0102','madams@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(3,'Dr. Luke',NULL,'Wong','+1-555-0103','lwong@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(4,'Dr. Nina','C','Patel','+1-555-0104','npatel@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Doctor` (`id`,`first_name`,`middle_name`,`last_name`,`phone_number`,`email`,`created_by`,`updated_by`) VALUES
(5,'Dr. Omar','D','Khan','+1-555-0105','okhan@clinic.example',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Vital_Signs
INSERT INTO `Vital_Signs` (`id`,`temperature`,`bpm`,`created_by`,`updated_by`) VALUES
(1,36.7,72,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Vital_Signs` (`id`,`temperature`,`bpm`,`created_by`,`updated_by`) VALUES
(2,37.1,80,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Vital_Signs` (`id`,`temperature`,`bpm`,`created_by`,`updated_by`) VALUES
(3,38.2,95,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Vital_Signs` (`id`,`temperature`,`bpm`,`created_by`,`updated_by`) VALUES
(4,36.4,60,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Vital_Signs` (`id`,`temperature`,`bpm`,`created_by`,`updated_by`) VALUES
(5,37.8,88,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Prescription (references Medicine)
INSERT INTO `Prescription` (`id`,`id_medicine`,`name`,`dose`,`created_by`,`updated_by`) VALUES
(1,1,'Paracetamol','500mg',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Prescription` (`id`,`id_medicine`,`name`,`dose`,`created_by`,`updated_by`) VALUES
(2,2,'Ibuprofen','200mg',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Prescription` (`id`,`id_medicine`,`name`,`dose`,`created_by`,`updated_by`) VALUES
(3,3,'Amoxicillin','250mg',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Prescription` (`id`,`id_medicine`,`name`,`dose`,`created_by`,`updated_by`) VALUES
(4,4,'Atorvastatin','10mg',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Prescription` (`id`,`id_medicine`,`name`,`dose`,`created_by`,`updated_by`) VALUES
(5,5,'Amlodipine','5mg',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Paciente (references Contact_Info, Insurer)
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(1,1,1,'Alice','M','Smith','1990-01-01','alice.p@example.com','+1-555-1001',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(2,2,2,'Bob','J','Brown','1985-06-15','bob.p@example.com','+1-555-1002',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(3,3,3,'Carla','L','Garcia','1978-03-22','carla.p@example.com','+1-555-1003',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(4,4,4,'David',NULL,'Lee','1992-11-05','david.p@example.com','+1-555-1004',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Paciente` (`id`,`id_contact_info`,`id_insurer`,`first_name`,`middle_name`,`last_name`,`birthday`,`email`,`phone_number`,`created_by`,`updated_by`) VALUES
(5,5,5,'Eva','S','Martinez','2000-09-09','eva.p@example.com','+1-555-1005',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Consult (references Doctor, Prescription, Vital_Signs)
INSERT INTO `Consult` (`id`,`id_doctor`,`id_prescription`,`id_vital_signs`,`procediment`,`date`,`motive`,`sede`,`created_by`,`updated_by`) VALUES
(1,1,1,1,'General checkup','2025-01-10 09:00:00','Routine visit','North',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Consult` (`id`,`id_doctor`,`id_prescription`,`id_vital_signs`,`procediment`,`date`,`motive`,`sede`,`created_by`,`updated_by`) VALUES
(2,2,2,2,'Follow-up','2025-02-12 10:30:00','Medication review','Center',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Consult` (`id`,`id_doctor`,`id_prescription`,`id_vital_signs`,`procediment`,`date`,`motive`,`sede`,`created_by`,`updated_by`) VALUES
(3,3,3,3,'Wound care','2025-03-05 14:15:00','Injury','South',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Consult` (`id`,`id_doctor`,`id_prescription`,`id_vital_signs`,`procediment`,`date`,`motive`,`sede`,`created_by`,`updated_by`) VALUES
(4,4,4,4,'Cardio eval','2025-04-20 08:45:00','Chest pain','North',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Consult` (`id`,`id_doctor`,`id_prescription`,`id_vital_signs`,`procediment`,`date`,`motive`,`sede`,`created_by`,`updated_by`) VALUES
(5,5,5,5,'Hypertension follow-up','2025-05-30 11:00:00','High BP','Center',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Lab_Results (references Paciente)
INSERT INTO `Lab_Results` (`id`,`id_pacient`,`results`,`date`,`created_by`,`updated_by`) VALUES
(1,1,'Blood count normal','2025-01-11',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Lab_Results` (`id`,`id_pacient`,`results`,`date`,`created_by`,`updated_by`) VALUES
(2,2,'Cholesterol slightly high','2025-02-13',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Lab_Results` (`id`,`id_pacient`,`results`,`date`,`created_by`,`updated_by`) VALUES
(3,3,'Positive strep test','2025-03-06',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Lab_Results` (`id`,`id_pacient`,`results`,`date`,`created_by`,`updated_by`) VALUES
(4,4,'Normal metabolic panel','2025-04-21',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Lab_Results` (`id`,`id_pacient`,`results`,`date`,`created_by`,`updated_by`) VALUES
(5,5,'Elevated glucose','2025-05-31',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Pacient_History (references Paciente, Consult, Lab_Results)
INSERT INTO `Pacient_History` (`id`,`id_pacient`,`id_consult`,`id_lab_results`,`created_by`,`updated_by`) VALUES
(1,1,1,1,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Pacient_History` (`id`,`id_pacient`,`id_consult`,`id_lab_results`,`created_by`,`updated_by`) VALUES
(2,2,2,2,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Pacient_History` (`id`,`id_pacient`,`id_consult`,`id_lab_results`,`created_by`,`updated_by`) VALUES
(3,3,3,3,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Pacient_History` (`id`,`id_pacient`,`id_consult`,`id_lab_results`,`created_by`,`updated_by`) VALUES
(4,4,4,4,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Pacient_History` (`id`,`id_pacient`,`id_consult`,`id_lab_results`,`created_by`,`updated_by`) VALUES
(5,5,5,5,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

-- Admissions 
INSERT INTO `Admissions` (`id`,`id_pacient`,`admitted_at`,`discharged_at`,`created_by`,`updated_by`) VALUES
(1,1,'2025-01-05 08:00:00','2025-01-10 12:00:00',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Admissions` (`id`,`id_pacient`,`admitted_at`,`discharged_at`,`created_by`,`updated_by`) VALUES
(2,2,'2025-02-01 15:30:00','2025-02-03 09:00:00',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Admissions` (`id`,`id_pacient`,`admitted_at`,`discharged_at`,`created_by`,`updated_by`) VALUES
(3,3,'2025-03-20 20:45:00',NULL,1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Admissions` (`id`,`id_pacient`,`admitted_at`,`discharged_at`,`created_by`,`updated_by`) VALUES
(4,4,'2025-04-10 07:15:00','2025-04-15 18:30:00',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;
INSERT INTO `Admissions` (`id`,`id_pacient`,`admitted_at`,`discharged_at`,`created_by`,`updated_by`) VALUES
(5,5,'2025-05-25 22:00:00','2025-05-28 10:00:00',1,1) ON DUPLICATE KEY UPDATE `id`=`id`;

SET FOREIGN_KEY_CHECKS = 1;

