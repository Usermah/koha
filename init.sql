CREATE DATABASE IF NOT EXISTS koha_library;

CREATE USER 'kohauser'@'%' IDENTIFIED BY 'kohapass';
GRANT ALL PRIVILEGES ON koha_library.* TO 'kohauser'@'%';

FLUSH PRIVILEGES;
