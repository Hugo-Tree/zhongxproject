USE mydb;

-- 为避免 MySQL 不支持 "ADD COLUMN IF NOT EXISTS"，用 information_schema + 动态 SQL 方式做幂等升级。

-- is_published
SET @sql_add_is_published = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM information_schema.columns c
            WHERE c.table_schema = DATABASE()
              AND c.table_name = 'biz_school'
              AND c.column_name = 'is_published'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD COLUMN is_published TINYINT NOT NULL DEFAULT 0 COMMENT \'是否已发布：0-否，1-是\' AFTER status'
    )
);
PREPARE stmt FROM @sql_add_is_published;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- is_confirmed
SET @sql_add_is_confirmed = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM information_schema.columns c
            WHERE c.table_schema = DATABASE()
              AND c.table_name = 'biz_school'
              AND c.column_name = 'is_confirmed'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD COLUMN is_confirmed TINYINT NOT NULL DEFAULT 0 COMMENT \'是否已确认：0-否，1-是\' AFTER is_published'
    )
);
PREPARE stmt FROM @sql_add_is_confirmed;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- replaced_from_id
SET @sql_add_replaced_from_id = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM information_schema.columns c
            WHERE c.table_schema = DATABASE()
              AND c.table_name = 'biz_school'
              AND c.column_name = 'replaced_from_id'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD COLUMN replaced_from_id BIGINT COMMENT \'若为被替换的样本，记录原学校ID\' AFTER is_confirmed'
    )
);
PREPARE stmt FROM @sql_add_replaced_from_id;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- index: idx_is_published
SET @sql_add_idx_is_published = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM information_schema.statistics s
            WHERE s.table_schema = DATABASE()
              AND s.table_name = 'biz_school'
              AND s.index_name = 'idx_is_published'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD INDEX idx_is_published (is_published)'
    )
);
PREPARE stmt FROM @sql_add_idx_is_published;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- index: idx_is_confirmed
SET @sql_add_idx_is_confirmed = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM information_schema.statistics s
            WHERE s.table_schema = DATABASE()
              AND s.table_name = 'biz_school'
              AND s.index_name = 'idx_is_confirmed'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD INDEX idx_is_confirmed (is_confirmed)'
    )
);
PREPARE stmt FROM @sql_add_idx_is_confirmed;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
