USE mydb;

SET @drop_old_unique_sql = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM (
                SELECT s.index_name,
                       GROUP_CONCAT(s.column_name ORDER BY s.seq_in_index SEPARATOR ',') AS idx_columns
                FROM information_schema.statistics s
                WHERE s.table_schema = DATABASE()
                  AND s.table_name = 'biz_school'
                  AND s.non_unique = 0
                  AND s.index_name <> 'PRIMARY'
                GROUP BY s.index_name
            ) t
            WHERE t.idx_columns = 'school_code,school_type,is_backup'
        ),
        'ALTER TABLE biz_school DROP INDEX uk_school_code_type_backup',
        'SELECT 1'
    )
);

PREPARE stmt_drop_old_unique FROM @drop_old_unique_sql;
EXECUTE stmt_drop_old_unique;
DEALLOCATE PREPARE stmt_drop_old_unique;

SET @add_new_unique_sql = (
    SELECT IF(
        EXISTS(
            SELECT 1
            FROM (
                SELECT s.index_name,
                       GROUP_CONCAT(s.column_name ORDER BY s.seq_in_index SEPARATOR ',') AS idx_columns
                FROM information_schema.statistics s
                WHERE s.table_schema = DATABASE()
                  AND s.table_name = 'biz_school'
                  AND s.non_unique = 0
                  AND s.index_name <> 'PRIMARY'
                GROUP BY s.index_name
            ) t
            WHERE t.idx_columns = 'province_code,school_code,school_type,is_backup'
        ),
        'SELECT 1',
        'ALTER TABLE biz_school ADD UNIQUE INDEX uk_school_province_code_type_backup (province_code, school_code, school_type, is_backup)'
    )
);

PREPARE stmt_add_new_unique FROM @add_new_unique_sql;
EXECUTE stmt_add_new_unique;
DEALLOCATE PREPARE stmt_add_new_unique;
