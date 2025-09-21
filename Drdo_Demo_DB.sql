
CREATE DATABASE IF NOT EXISTS invents;
USE invents;

-- Table: categories
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- Table: id_cadre
CREATE TABLE id_cadre (
    id TINYINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('YES','NO') NOT NULL DEFAULT 'NO'
);

-- Table: id_desig
CREATE TABLE id_desig (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    desig_fullname VARCHAR(50) NOT NULL,
    cadre_id INT NOT NULL,
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('YES','NO') NOT NULL DEFAULT 'NO',
    FOREIGN KEY (cadre_id) REFERENCES id_cadre(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: id_emp
CREATE TABLE id_emp (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    gen VARCHAR(20) NOT NULL,
    dob DATE NOT NULL,
    mobile_no VARCHAR(10) NOT NULL,
    email_id VARCHAR(100) NOT NULL,
    cadre_id TINYINT NOT NULL,
    desig_id INT NOT NULL,
    internal_desig_id INT NOT NULL,
    group_id INT NOT NULL,
    user_type CHAR(9) NOT NULL,
    telephone_no VARCHAR(11) NOT NULL,
    user_name VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    status TINYINT NOT NULL DEFAULT 1,
    is_gazetted ENUM('yes','no') NOT NULL DEFAULT 'no',
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('yes','no') NOT NULL DEFAULT 'no',
    FOREIGN KEY (cadre_id) REFERENCES id_cadre(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (desig_id) REFERENCES id_desig(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: id_group
CREATE TABLE id_group (
    id TINYINT AUTO_INCREMENT PRIMARY KEY,
    grp_id INT NOT NULL,
    grp_name VARCHAR(250) NOT NULL,
    name VARCHAR(15) NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    gh_id INT NOT NULL,
    ad_id INT NOT NULL,
    va1_id INT NOT NULL,
    va2_id INT NOT NULL,
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('yes','no') NOT NULL DEFAULT 'no'
);

-- Table: id_internaldesig
CREATE TABLE id_internaldesig (
    id INT AUTO_INCREMENT PRIMARY KEY,
    shortname VARCHAR(50) NOT NULL,
    fullname VARCHAR(50) NOT NULL,
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('yes','no') NOT NULL DEFAULT 'no'
);

-- Table: items
CREATE TABLE items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(110) NOT NULL,
    make_model VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    emp_id INT DEFAULT NULL,
    FOREIGN KEY (emp_id) REFERENCES id_emp(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: item_updates
CREATE TABLE item_updates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    log_id INT DEFAULT NULL,
    item_name VARCHAR(255),
    make_model VARCHAR(255),
    FOREIGN KEY (log_id) REFERENCES items(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: old_emp
CREATE TABLE old_emp (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    cadre_id TINYINT NOT NULL,
    desig_id INT NOT NULL,
    is_admin INT NOT NULL,
    group_id INT NOT NULL,
    telephone_no VARCHAR(11) NOT NULL,
    user_name VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    status TINYINT NOT NULL DEFAULT 1,
    is_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted ENUM('YES','NO') NOT NULL DEFAULT 'NO',
    FOREIGN KEY (cadre_id) REFERENCES id_cadre(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (desig_id) REFERENCES id_desig(id) ON DELETE CASCADE ON UPDATE CASCADE
);
"""

# Save as SQL file for MySQL Workbench import
mwb_sql_file_path = "/mnt/data/er_diagram_workbench.mwb.sql"

with open(mwb_sql_file_path, "w") as sql_file:
    sql_file.write(mwb_sql_script)

# Provide the MySQL Workbench SQL script for download
mwb_sql_file_path
