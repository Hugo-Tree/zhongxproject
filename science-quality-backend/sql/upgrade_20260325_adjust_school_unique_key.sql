USE mydb;

SET @drop_unique_clauses = (
    SELECT GROUP_CONCAT(CONCAT('DROP INDEX `', t.index_name, '`') ORDER BY t.index_name SEPARATOR ', ')
    FROM (
        SELECT s.index_name
        FROM information_schema.statistics s
        WHERE s.table_schema = DATABASE()
          AND s.table_name = 'biz_school'
          AND s.non_unique = 0
          AND s.index_name <> 'PRIMARY'
        GROUP BY s.index_name
        HAVING COUNT(*) = 1
           AND MAX(s.column_name = 'school_code') = 1
    ) t
);

SET @drop_unique_sql = IF(
    @drop_unique_clauses IS NULL OR @drop_unique_clauses = '',
    'SELECT 1',
    CONCAT('ALTER TABLE biz_school ', @drop_unique_clauses)
);

PREPARE stmt_drop_unique FROM @drop_unique_sql;
EXECUTE stmt_drop_unique;
DEALLOCATE PREPARE stmt_drop_unique;

SET @add_composite_unique_sql = (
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
        'SELECT 1',
        'ALTER TABLE biz_school ADD UNIQUE INDEX uk_school_code_type_backup (school_code, school_type, is_backup)'
    )
);

PREPARE stmt_add_unique FROM @add_composite_unique_sql;
EXECUTE stmt_add_unique;
DEALLOCATE PREPARE stmt_add_unique;
