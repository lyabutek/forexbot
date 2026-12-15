-- ForexBot v1 · Esquema de la base de datos MySQL
CREATE DATABASE IF NOT EXISTS forexbot CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE forexbot;

CREATE TABLE IF NOT EXISTS symbols (
  id   INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL UNIQUE            -- ej.: 'EUR/USD'
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS candles (
  id         BIGINT AUTO_INCREMENT PRIMARY KEY,
  symbol_id  INT NOT NULL,
  timeframe  VARCHAR(10) NOT NULL,           -- '15min', '1h', '4h'
  timestamp  DATETIME NOT NULL,
  open       DECIMAL(18,6) NOT NULL,
  high       DECIMAL(18,6) NOT NULL,
  low        DECIMAL(18,6) NOT NULL,
  close      DECIMAL(18,6) NOT NULL,
  volume     BIGINT NULL,
  CONSTRAINT fk_candles_symbol FOREIGN KEY (symbol_id) REFERENCES symbols(id),
  CONSTRAINT uq_candle UNIQUE (symbol_id, timeframe, timestamp),
  INDEX idx_lookup (symbol_id, timeframe, timestamp)
) ENGINE=InnoDB;

-- Usuario de la aplicación con permisos mínimos y solo desde el propio servidor
CREATE USER IF NOT EXISTS 'forexbot_app'@'localhost' IDENTIFIED BY 'CAMBIAR_CONTRASEÑA';
GRANT SELECT, INSERT, UPDATE ON forexbot.* TO 'forexbot_app'@'localhost';

INSERT IGNORE INTO symbols (name) VALUES
 ('EUR/USD'),('GBP/USD'),('USD/JPY'),('USD/CHF'),('AUD/USD'),('USD/CAD'),('NZD/USD'),('GBP/JPY');
