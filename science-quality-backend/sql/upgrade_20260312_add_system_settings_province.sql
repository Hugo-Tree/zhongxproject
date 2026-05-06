USE mydb;

CREATE TABLE IF NOT EXISTS sys_province (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    code VARCHAR(20) NOT NULL UNIQUE COMMENT '省份编码',
    name VARCHAR(50) NOT NULL UNIQUE COMMENT '省份名称',
    status TINYINT NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_code (code),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='省份配置表';

INSERT INTO sys_province (code, name, status)
SELECT DISTINCT province_code, province_name, 1
FROM sys_user
WHERE province_code IS NOT NULL
  AND province_code <> ''
  AND province_name IS NOT NULL
  AND province_name <> ''
ON DUPLICATE KEY UPDATE name = VALUES(name), status = VALUES(status);

INSERT INTO sys_province (code, name, status)
SELECT DISTINCT province_code, province_name, 1
FROM biz_school
WHERE province_code IS NOT NULL
  AND province_code <> ''
  AND province_name IS NOT NULL
  AND province_name <> ''
ON DUPLICATE KEY UPDATE name = VALUES(name), status = VALUES(status);