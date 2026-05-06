USE mydb;

ALTER TABLE biz_school
    ADD COLUMN urban_group VARCHAR(20) COMMENT '城乡类型分组：COUNTY_TOWN-县镇，RURAL-农村，URBAN-城市' AFTER school_type,
    ADD COLUMN is_starred TINYINT NOT NULL DEFAULT 0 COMMENT '是否标星：0-否，1-是' AFTER urban_group;

ALTER TABLE biz_school
    ADD INDEX idx_urban_group (urban_group);

UPDATE biz_school
SET is_starred = 0
WHERE is_starred IS NULL;
