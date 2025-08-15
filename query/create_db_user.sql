CREATE DATABASE yf_crouse DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER 'c_user'@'localhost' IDENTIFIED BY 'user0818';
GRANT ALL PRIVILEGES ON yf_crouse.* TO 'c_user'@'localhost';

