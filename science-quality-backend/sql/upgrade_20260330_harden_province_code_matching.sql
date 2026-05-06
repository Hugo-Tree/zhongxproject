-- 根治性修复：统一历史脏数据中的省份编码前缀（2位），并兼容已有6位编码数据
-- 说明：后端代码已支持 2位/6位并行匹配；本脚本用于清洗明显异常值，降低后续维护风险

-- 1) 清理学校表省份编码中的常见噪音（空格、.0）
UPDATE biz_school
SET province_code = REPLACE(TRIM(province_code), '.0', '')
WHERE province_code IS NOT NULL
  AND (province_code LIKE '%.0' OR province_code <> TRIM(province_code));

-- 2) 将学校表可识别的6位省码归一到2位前缀（例如 360000 -> 36）
UPDATE biz_school
SET province_code = LEFT(province_code, 2)
WHERE province_code REGEXP '^[0-9]{6}$';

-- 3) 按省名兜底修复无法识别的学校省码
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

-- 4) 替换申请表省份码同步归一（避免审核/统计漏数）
UPDATE biz_replacement_apply
SET apply_province = LEFT(REPLACE(TRIM(apply_province), '.0', ''), 2)
WHERE apply_province IS NOT NULL
  AND TRIM(apply_province) <> '';

-- 5) 省管理员账号省份码归一
UPDATE sys_user
SET province_code = LEFT(REPLACE(TRIM(province_code), '.0', ''), 2)
WHERE role_type = 'PROVINCE'
  AND province_code IS NOT NULL
  AND TRIM(province_code) <> '';

-- 6) 省份配置表编码归一
UPDATE sys_province
SET code = LEFT(REPLACE(TRIM(code), '.0', ''), 2)
WHERE code IS NOT NULL
  AND TRIM(code) <> '';

-- 7) 省份配置表按省名纠偏（防止后台配置误改导致后续导入写错省码）
UPDATE sys_province SET code = '11' WHERE name LIKE '北京%';
UPDATE sys_province SET code = '12' WHERE name LIKE '天津%';
UPDATE sys_province SET code = '13' WHERE name LIKE '河北%';
UPDATE sys_province SET code = '14' WHERE name LIKE '山西%';
UPDATE sys_province SET code = '15' WHERE name LIKE '内蒙古%';
UPDATE sys_province SET code = '21' WHERE name LIKE '辽宁%';
UPDATE sys_province SET code = '22' WHERE name LIKE '吉林%';
UPDATE sys_province SET code = '23' WHERE name LIKE '黑龙江%';
UPDATE sys_province SET code = '31' WHERE name LIKE '上海%';
UPDATE sys_province SET code = '32' WHERE name LIKE '江苏%';
UPDATE sys_province SET code = '33' WHERE name LIKE '浙江%';
UPDATE sys_province SET code = '34' WHERE name LIKE '安徽%';
UPDATE sys_province SET code = '35' WHERE name LIKE '福建%';
UPDATE sys_province SET code = '36' WHERE name LIKE '江西%';
UPDATE sys_province SET code = '37' WHERE name LIKE '山东%';
UPDATE sys_province SET code = '41' WHERE name LIKE '河南%';
UPDATE sys_province SET code = '42' WHERE name LIKE '湖北%';
UPDATE sys_province SET code = '43' WHERE name LIKE '湖南%';
UPDATE sys_province SET code = '44' WHERE name LIKE '广东%';
UPDATE sys_province SET code = '45' WHERE name LIKE '广西%';
UPDATE sys_province SET code = '46' WHERE name LIKE '海南%';
UPDATE sys_province SET code = '50' WHERE name LIKE '重庆%';
UPDATE sys_province SET code = '51' WHERE name LIKE '四川%';
UPDATE sys_province SET code = '52' WHERE name LIKE '贵州%';
UPDATE sys_province SET code = '53' WHERE name LIKE '云南%';
UPDATE sys_province SET code = '54' WHERE name LIKE '西藏%';
UPDATE sys_province SET code = '61' WHERE name LIKE '陕西%';
UPDATE sys_province SET code = '62' WHERE name LIKE '甘肃%';
UPDATE sys_province SET code = '63' WHERE name LIKE '青海%';
UPDATE sys_province SET code = '64' WHERE name LIKE '宁夏%';
UPDATE sys_province SET code = '65' WHERE name LIKE '新疆%';
UPDATE sys_province SET code = '71' WHERE name LIKE '台湾%';
UPDATE sys_province SET code = '81' WHERE name LIKE '香港%';
UPDATE sys_province SET code = '82' WHERE name LIKE '澳门%';
