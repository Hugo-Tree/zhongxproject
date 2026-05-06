-- 目的：统一省份编码格式，避免省管理员 province_code 与业务数据 province_code 格式不一致（如 36 vs 360000）导致看不到本省数据

-- 1) 先按省份名称兜底修复学校省份编码
UPDATE biz_school SET province_code = '11' WHERE province_name LIKE '北京%';
UPDATE biz_school SET province_code = '12' WHERE province_name LIKE '天津%';
UPDATE biz_school SET province_code = '13' WHERE province_name LIKE '河北%';
UPDATE biz_school SET province_code = '14' WHERE province_name LIKE '山西%';
UPDATE biz_school SET province_code = '15' WHERE province_name LIKE '内蒙古%';
UPDATE biz_school SET province_code = '21' WHERE province_name LIKE '辽宁%';
UPDATE biz_school SET province_code = '22' WHERE province_name LIKE '吉林%';
UPDATE biz_school SET province_code = '23' WHERE province_name LIKE '黑龙江%';
UPDATE biz_school SET province_code = '31' WHERE province_name LIKE '上海%';
UPDATE biz_school SET province_code = '32' WHERE province_name LIKE '江苏%';
UPDATE biz_school SET province_code = '33' WHERE province_name LIKE '浙江%';
UPDATE biz_school SET province_code = '34' WHERE province_name LIKE '安徽%';
UPDATE biz_school SET province_code = '35' WHERE province_name LIKE '福建%';
UPDATE biz_school SET province_code = '36' WHERE province_name LIKE '江西%';
UPDATE biz_school SET province_code = '37' WHERE province_name LIKE '山东%';
UPDATE biz_school SET province_code = '41' WHERE province_name LIKE '河南%';
UPDATE biz_school SET province_code = '42' WHERE province_name LIKE '湖北%';
UPDATE biz_school SET province_code = '43' WHERE province_name LIKE '湖南%';
UPDATE biz_school SET province_code = '44' WHERE province_name LIKE '广东%';
UPDATE biz_school SET province_code = '45' WHERE province_name LIKE '广西%';
UPDATE biz_school SET province_code = '46' WHERE province_name LIKE '海南%';
UPDATE biz_school SET province_code = '50' WHERE province_name LIKE '重庆%';
UPDATE biz_school SET province_code = '51' WHERE province_name LIKE '四川%';
UPDATE biz_school SET province_code = '52' WHERE province_name LIKE '贵州%';
UPDATE biz_school SET province_code = '53' WHERE province_name LIKE '云南%';
UPDATE biz_school SET province_code = '54' WHERE province_name LIKE '西藏%';
UPDATE biz_school SET province_code = '61' WHERE province_name LIKE '陕西%';
UPDATE biz_school SET province_code = '62' WHERE province_name LIKE '甘肃%';
UPDATE biz_school SET province_code = '63' WHERE province_name LIKE '青海%';
UPDATE biz_school SET province_code = '64' WHERE province_name LIKE '宁夏%';
UPDATE biz_school SET province_code = '65' WHERE province_name LIKE '新疆%';
UPDATE biz_school SET province_code = '71' WHERE province_name LIKE '台湾%';
UPDATE biz_school SET province_code = '81' WHERE province_name LIKE '香港%';
UPDATE biz_school SET province_code = '82' WHERE province_name LIKE '澳门%';

-- 2) 统一省管理员账号省份编码为 2 位
UPDATE sys_user
SET province_code = LEFT(REGEXP_REPLACE(TRIM(province_code), '[^0-9]', ''), 2)
WHERE role_type = 'PROVINCE'
  AND province_code IS NOT NULL
  AND TRIM(province_code) <> '';

-- 3) 统一替换申请表省份编码为 2 位
UPDATE biz_replacement_apply
SET apply_province = LEFT(REGEXP_REPLACE(TRIM(apply_province), '[^0-9]', ''), 2)
WHERE apply_province IS NOT NULL
  AND TRIM(apply_province) <> '';

-- 4) 统一省份配置编码为 2 位（避免导入映射读取到 6 位）
UPDATE sys_province
SET code = LEFT(REGEXP_REPLACE(TRIM(code), '[^0-9]', ''), 2)
WHERE code IS NOT NULL
  AND TRIM(code) <> '';
