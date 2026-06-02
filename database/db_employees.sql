/*
 Navicat Premium Dump SQL

 Source Server         : myDatabase
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : localhost:3306
 Source Schema         : db_employees

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 02/06/2026 22:19:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for departments
-- ----------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments`  (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`department_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of departments
-- ----------------------------
INSERT INTO `departments` VALUES (1, 'Information Technology');
INSERT INTO `departments` VALUES (2, 'Human Resources');
INSERT INTO `departments` VALUES (3, 'Finance');
INSERT INTO `departments` VALUES (4, 'Marketing');
INSERT INTO `departments` VALUES (5, 'Operations');
INSERT INTO `departments` VALUES (6, 'Sales');

-- ----------------------------
-- Table structure for employees
-- ----------------------------
DROP TABLE IF EXISTS `employees`;
CREATE TABLE `employees`  (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `employee_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`employee_id`) USING BTREE,
  INDEX `fk_employee_department`(`department_id` ASC) USING BTREE,
  CONSTRAINT `fk_employee_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of employees
-- ----------------------------
INSERT INTO `employees` VALUES (1, 'Andi Saputra', 1);
INSERT INTO `employees` VALUES (2, 'Budi Santoso', 1);
INSERT INTO `employees` VALUES (3, 'Citra Dewi', 2);
INSERT INTO `employees` VALUES (4, 'Dedi Pratama', 3);
INSERT INTO `employees` VALUES (5, 'Eka Putri', 4);
INSERT INTO `employees` VALUES (6, 'Farhan Akbar', 5);
INSERT INTO `employees` VALUES (7, 'Gita Maharani', 6);
INSERT INTO `employees` VALUES (8, 'Hendra Wijaya', 1);
INSERT INTO `employees` VALUES (9, 'Indah Sari', 2);
INSERT INTO `employees` VALUES (10, 'Joko Susilo', 3);

-- ----------------------------
-- Table structure for spendings
-- ----------------------------
DROP TABLE IF EXISTS `spendings`;
CREATE TABLE `spendings`  (
  `spending_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `spending_date` date NOT NULL,
  `spending_value` decimal(12, 2) NOT NULL,
  PRIMARY KEY (`spending_id`) USING BTREE,
  INDEX `fk_spending_employee`(`employee_id` ASC) USING BTREE,
  CONSTRAINT `fk_spending_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of spendings
-- ----------------------------
INSERT INTO `spendings` VALUES (1, 1, '2020-01-05', 1500000.00);
INSERT INTO `spendings` VALUES (2, 2, '2020-03-12', 2200000.00);
INSERT INTO `spendings` VALUES (3, 3, '2020-06-18', 1800000.00);
INSERT INTO `spendings` VALUES (4, 4, '2020-09-25', 2750000.00);
INSERT INTO `spendings` VALUES (5, 5, '2021-02-10', 500000.00);
INSERT INTO `spendings` VALUES (6, 6, '2021-04-15', 4250000.00);
INSERT INTO `spendings` VALUES (7, 7, '2021-07-20', 3000000.00);
INSERT INTO `spendings` VALUES (8, 8, '2021-11-05', 1750000.00);
INSERT INTO `spendings` VALUES (9, 9, '2022-01-14', 2250000.00);
INSERT INTO `spendings` VALUES (10, 10, '2022-05-30', 1950000.00);
INSERT INTO `spendings` VALUES (11, 1, '2022-08-22', 2500000.00);
INSERT INTO `spendings` VALUES (12, 2, '2022-12-10', 1200000.00);
INSERT INTO `spendings` VALUES (13, 3, '2023-02-18', 3500000.00);
INSERT INTO `spendings` VALUES (14, 4, '2023-04-09', 2750000.00);
INSERT INTO `spendings` VALUES (15, 5, '2023-07-27', 950000.00);
INSERT INTO `spendings` VALUES (16, 6, '2023-10-11', 4100000.00);
INSERT INTO `spendings` VALUES (17, 7, '2024-01-16', 2800000.00);
INSERT INTO `spendings` VALUES (18, 8, '2024-03-28', 1500000.00);
INSERT INTO `spendings` VALUES (19, 9, '2024-06-05', 2200000.00);
INSERT INTO `spendings` VALUES (20, 10, '2024-09-19', 1800000.00);
INSERT INTO `spendings` VALUES (21, 1, '2025-02-03', 2700000.00);
INSERT INTO `spendings` VALUES (22, 3, '2025-04-14', 3400000.00);
INSERT INTO `spendings` VALUES (23, 5, '2025-08-08', 2900000.00);
INSERT INTO `spendings` VALUES (24, 7, '2025-11-21', 1350000.00);

SET FOREIGN_KEY_CHECKS = 1;
