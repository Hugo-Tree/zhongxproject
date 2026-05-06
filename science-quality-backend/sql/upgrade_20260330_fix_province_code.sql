-- 修复由于之前导入逻辑缺陷导致 province_code 为 '#N' 或 '#N/A' 等错误数据的问题
-- 以及修复省份名称没有匹配全导致的无法在省份管理员界面展示的问题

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

-- 修复可能的city_code错误
UPDATE biz_school SET city_code = '' WHERE city_code LIKE '#%' OR city_code IS NULL;
