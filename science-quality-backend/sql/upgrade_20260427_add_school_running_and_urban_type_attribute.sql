SET @db_name = DATABASE();

SET @sql = IF (
    EXISTS (
        SELECT 1
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = @db_name
          AND TABLE_NAME = 'biz_school'
          AND COLUMN_NAME = 'school_running_type'
    ),
    'SELECT ''skip school_running_type''',
    'ALTER TABLE biz_school ADD COLUMN school_running_type VARCHAR(50) NULL COMMENT ''办学类型'' AFTER school_name'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @sql = IF (
    EXISTS (
        SELECT 1
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = @db_name
          AND TABLE_NAME = 'biz_school'
          AND COLUMN_NAME = 'urban_type'
    ),
    'SELECT ''skip urban_type''',
    'ALTER TABLE biz_school ADD COLUMN urban_type VARCHAR(50) NULL COMMENT ''城乡类型'' AFTER school_running_type'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @sql = IF (
    EXISTS (
        SELECT 1
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = @db_name
          AND TABLE_NAME = 'biz_school'
          AND COLUMN_NAME = 'school_attribute'
    ),
    'SELECT ''skip school_attribute''',
    'ALTER TABLE biz_school ADD COLUMN school_attribute VARCHAR(50) NULL COMMENT ''属性'' AFTER urban_type'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
