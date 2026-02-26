mysql> USE cdg_hyd_jfs_50;
ERROR 1049 (42000): Unknown database 'cdg_hyd_jfs_50'
mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| cdg_hyd_jfs_050    |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
5 rows in set (0.36 sec)

mysql> USE cdg_hyd_jfs_050;
Database changed
mysql> CREATE TABLE employe_information(
    -> employee_id INT,
    -> first_name CHAR(100),
    -> last_name CHAR(100),
    -> date_of_joining DATE
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> SHOW TABLES;
+---------------------------+
| Tables_in_cdg_hyd_jfs_050 |
+---------------------------+
| employe_information       |
| employee_information      |
+---------------------------+
2 rows in set (0.03 sec)

mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| cdg_hyd_jfs_050    |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
5 rows in set (0.00 sec)

mysql> SHOW CREATE TABLE employee_information;
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table                | Create Table                                                                                                                                                                                                                                                  |
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| employee_information | CREATE TABLE `employee_information` (
  `employee_id` int DEFAULT NULL,
  `first_name` char(100) DEFAULT NULL,
  `last_name` char(100) DEFAULT NULL,
  `date_of_joining` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
1 row in set (0.02 sec)

mysql> SHOW TABLES;
+---------------------------+
| Tables_in_cdg_hyd_jfs_050 |
+---------------------------+
| employe_information       |
| employee_information      |
+---------------------------+
2 rows in set (0.00 sec)

mysql> SELECT employee_id FROM employee_information;
Empty set (0.02 sec)

mysql> SELECT employee_id , first_name FROM employee_information^C
mysql> SELECT employee_id,first_name FROM employee_information;
Empty set (0.00 sec)

mysql> SELECT employee_id,first_name,last_name FROM employee_information;
Empty set (0.00 sec)

mysql> SELECT employee_id,first_name,last_name,date_of_joining FROM employee_information;
Empty set (0.00 sec)

mysql> SELECT * FROM employee_information;
Empty set (0.00 sec)

mysql> SELECT
    -> employee_id;
ERROR 1054 (42S22): Unknown column 'employee_id' in 'field list'
mysql> first_name;^C
mysql> SELECT
    -> employee_id,
    -> first_name,
    -> last_name
    -> FROM
    -> employee_information;
Empty set (0.00 sec)

mysql> INSERT INTO employee_information VALUES(101, 'AKHILA' , 'KOTHAPALLY' , '2020-12-31');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+
| employee_id | first_name | last_name  | date_of_joining |
+-------------+------------+------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY | 2020-12-31      |
+-------------+------------+------------+-----------------+
1 row in set (0.00 sec)

mysql> INSET INTO employee_information VALUES(102 , 'NAVANITHA' , 'BHUVANAGIRI' , '2020-11-31');
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'INSET INTO employee_information VALUES(102 , 'NAVANITHA' , 'BHUVANAGIRI' , '2020' at line 1
mysql> INSERT INTO employee_information VALUES(102 , 'NAVANITHA' , 'BHUVANAGIRI' , '2020-11-31');
ERROR 1292 (22007): Incorrect date value: '2020-11-31' for column 'date_of_joining' at row 1
mysql> INSERT INTO employee_information VALUES(102 , 'NAVANITHA' , 'BHUVANAGIRI' , '2020-11-30');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-31      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
+-------------+------------+-------------+-----------------+
2 rows in set (0.00 sec)

mysql> INSERT INTO employee_information(employee_id, first_name, last_name, date_of_joining) VALUES(103, 'AKSHITHA' , 'KAMBAM' ,'2020-10-30');
Query OK, 1 row affected (0.01 sec)

mysql> SLECT * FROM employee_information;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SLECT * FROM employee_information' at line 1
mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-31      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
+-------------+------------+-------------+-----------------+
3 rows in set (0.00 sec)

mysql> INSERT INTO employee_information(first_name , last_name) VALUES('SHASHI' , 'SUMA');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-31      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
+-------------+------------+-------------+-----------------+
4 rows in set (0.00 sec)

mysql> INSERT INTO employee_information(first_name , last_name,employee_id) VALUES('VIJAYA' , 'SHANTHI',105);
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-31      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
+-------------+------------+-------------+-----------------+
5 rows in set (0.00 sec)

mysql> INSERT INTO employee_information VALUES(106, 'NEHA' , 'GUPTA' , '2020-09-09') , ( 107 , 'HIMAJA' , 'REDDY' , '2020-08-08');
Query OK, 2 rows affected (0.01 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-31      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
|         106 | NEHA       | GUPTA       | 2020-09-09      |
|         107 | HIMAJA     | REDDY       | 2020-08-08      |
+-------------+------------+-------------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining '2020-08-25' WHERE first_name 'ARVIND';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ''2020-08-25' WHERE first_name 'ARVIND'' at line 1
mysql> UPDATE employee_information SET date_of_joining'2020-08-25' WHERE first_name'ARVIND';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ''2020-08-25' WHERE first_name'ARVIND'' at line 1
mysql> UPDATE employee_information SET date_of_joining ='2020-08-25' WHERE first_name= 'ARVIND';
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> UPDATE employee_information SET date_of_joining ='2020-12-31' WHERE first_name= 'AKHILA';
Query OK, 0 rows affected (0.00 sec)
Rows matched: 1  Changed: 0  Warnings: 0

mysql> UPDATE employee_information SET date_of_joining ='2020-12-30' WHERE first_name= 'AKHILA';
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-30      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
|         106 | NEHA       | GUPTA       | 2020-09-09      |
|         107 | HIMAJA     | REDDY       | 2020-08-08      |
+-------------+------------+-------------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining ='2020-12-31' WHERE first_name= 'SHASHI' WHERE employee_id = '108';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'WHERE employee_id = '108'' at line 1
mysql> UPDATE employee_information SET date_of_joining ='2020-12-31' WHERE first_name= 'SHASHI' WHERE employee_id = 108;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'WHERE employee_id = 108' at line 1
mysql> UPDATE employee_information SET date_of_joining ='2020-12-31' WHERE first_name= 'SHASHI' AND employee_id = 108;
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> UPDATE employee_information SET date_of_joining ='2020-12-31' WHERE employee_id = NULL;
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> DELETE FROM employee_infrmation WHERE first_name'NEHA';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ''NEHA'' at line 1
mysql> DELETE FROM employee_information WHERE first_name'NEHA';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ''NEHA'' at line 1
mysql> DELETE FROM employee_information WHERE last_name'NEHA';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ''NEHA'' at line 1
mysql> DELETE FROM employee_information WHERE last_name='NEHA';
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-30      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
|         106 | NEHA       | GUPTA       | 2020-09-09      |
|         107 | HIMAJA     | REDDY       | 2020-08-08      |
+-------------+------------+-------------+-----------------+
7 rows in set (0.00 sec)

mysql> DELETE FROM employee_information WHERE last_name='GUPLTA';
Query OK, 0 rows affected (0.01 sec)

mysql> DELETE FROM employee_information WHERE last_name='GUPTA';
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-30      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
|         107 | HIMAJA     | REDDY       | 2020-08-08      |
+-------------+------------+-------------+-----------------+
6 rows in set (0.00 sec)

mysql>
