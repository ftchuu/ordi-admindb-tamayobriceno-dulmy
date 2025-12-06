SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `Contact_Info` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(100) NOT NULL,
  `middle_name` VARCHAR(100),
  `last_name` VARCHAR(100) NOT NULL,
  `phone_number` VARCHAR(30),
  `email` VARCHAR(255),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Insurer` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `addres` VARCHAR(255),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Medicine` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Paciente` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_contact_info` INT,
  `id_insurer` INT,
  `first_name` VARCHAR(100) NOT NULL,
  `middle_name` VARCHAR(100),
  `last_name` VARCHAR(100) NOT NULL,
  `birthday` DATE,
  `email` VARCHAR(255),
  `phone_number` VARCHAR(30),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_paciente_contact_info` (`id_contact_info`),
  KEY `fk_paciente_insurer` (`id_insurer`),
  CONSTRAINT `fk_paciente_contact_info` FOREIGN KEY (`id_contact_info`) REFERENCES `Contact_Info` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_paciente_insurer` FOREIGN KEY (`id_insurer`) REFERENCES `Insurer` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `Doctor` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(100) NOT NULL,
  `middle_name` VARCHAR(100),
  `last_name` VARCHAR(100) NOT NULL,
  `phone_number` VARCHAR(30),
  `email` VARCHAR(255),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Vital_Signs` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `temperature` DECIMAL(4,1),
  `bpm` INT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Prescription` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_medicine` INT,
  `name` VARCHAR(255) NOT NULL,
  `dose` VARCHAR(100),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_prescription_medicine` (`id_medicine`),
  CONSTRAINT `fk_prescription_medicine` FOREIGN KEY (`id_medicine`) REFERENCES `Medicine` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `Consult` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_doctor` INT,
  `id_prescription` INT,
  `id_vital_signs` INT,
  `procediment` VARCHAR(255),
  `date` DATETIME,
  `motive` TEXT,
  `sede` ENUM('North','Center','South'),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_consult_doctor` (`id_doctor`),
  KEY `fk_consult_prescription` (`id_prescription`),
  KEY `fk_consult_vitals` (`id_vital_signs`),
  CONSTRAINT `fk_consult_doctor` FOREIGN KEY (`id_doctor`) REFERENCES `Doctor` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_consult_prescription` FOREIGN KEY (`id_prescription`) REFERENCES `Prescription` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_consult_vitals` FOREIGN KEY (`id_vital_signs`) REFERENCES `Vital_Signs` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `Lab_Results` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_pacient` INT,
  `results` TEXT,
  `date` DATE,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_labresults_paciente` (`id_pacient`),
  CONSTRAINT `fk_labresults_paciente` FOREIGN KEY (`id_pacient`) REFERENCES `Paciente` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `Pacient_History` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_pacient` INT,
  `id_consult` INT,
  `id_lab_results` INT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_ph_paciente` (`id_pacient`),
  KEY `fk_ph_consult` (`id_consult`),
  KEY `fk_ph_labresults` (`id_lab_results`),
  CONSTRAINT `fk_ph_paciente` FOREIGN KEY (`id_pacient`) REFERENCES `Paciente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ph_consult` FOREIGN KEY (`id_consult`) REFERENCES `Consult` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ph_labresults` FOREIGN KEY (`id_lab_results`) REFERENCES `Lab_Results` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `Admissions` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `id_pacient` INT NOT NULL,
  `admitted_at` DATETIME NOT NULL,
  `discharged_at` DATETIME,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT,
  PRIMARY KEY (`id`),
  KEY `fk_admissions_paciente` (`id_pacient`),
  CONSTRAINT `fk_admissions_paciente` FOREIGN KEY (`id_pacient`) REFERENCES `Paciente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
);

SET FOREIGN_KEY_CHECKS = 1;