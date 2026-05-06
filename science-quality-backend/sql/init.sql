-- 中小学生科学素质调查样本管理平台 - 数据库初始化脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS mydb DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE mydb;

-- 系统用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) COMMENT '真实姓名',
    role_type VARCHAR(20) NOT NULL COMMENT '角色类型：CENTER-中心管理员，PROVINCE-省级管理员',
    province_code VARCHAR(20) COMMENT '省份编码',
    province_name VARCHAR(50) COMMENT '省份名称',
    status TINYINT NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-正常',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_role_type (role_type),
    INDEX idx_province_code (province_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 省份配置表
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

-- 学校样本表
CREATE TABLE IF NOT EXISTS biz_school (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '学校ID',
    school_code VARCHAR(50) NOT NULL COMMENT '学校编码',
    school_name VARCHAR(200) NOT NULL COMMENT '学校名称',
    school_running_type VARCHAR(50) COMMENT '办学类型',
    urban_type VARCHAR(50) COMMENT '城乡类型',
    school_attribute VARCHAR(50) COMMENT '属性',
    province_code VARCHAR(20) NOT NULL COMMENT '省份编码',
    province_name VARCHAR(50) COMMENT '省份名称',
    city_code VARCHAR(20) COMMENT '市编码',
    city_name VARCHAR(50) COMMENT '市名称',
    district_code VARCHAR(20) COMMENT '区县编码',
    district_name VARCHAR(50) COMMENT '区县名称',
    school_type VARCHAR(20) COMMENT '学校类型：PRIMARY-小学，JUNIOR-初中，SENIOR-高中',
    urban_group VARCHAR(20) COMMENT '城乡类型分组：COUNTY_TOWN-县镇，RURAL-农村，URBAN-城市',
    is_starred TINYINT NOT NULL DEFAULT 0 COMMENT '是否标星：0-否，1-是',
    is_sample TINYINT NOT NULL DEFAULT 0 COMMENT '是否正式样本：0-否，1-是',
    is_backup TINYINT NOT NULL DEFAULT 0 COMMENT '是否备用样本：0-否，1-是',
    status VARCHAR(20) NOT NULL DEFAULT 'NORMAL' COMMENT '状态：NORMAL-正常，APPLYING-申请替换中，REPLACED-已替换',
    is_published TINYINT NOT NULL DEFAULT 0 COMMENT '是否已发布：0-否，1-是',
    is_confirmed TINYINT NOT NULL DEFAULT 0 COMMENT '是否已确认：0-否，1-是',
    replaced_from_id BIGINT COMMENT '若为被替换的样本，记录原学校ID',
    sample_batch VARCHAR(50) COMMENT '抽样批次',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY uk_school_province_code_type_backup (province_code, school_code, school_type, is_backup),
    INDEX idx_school_code (school_code),
    INDEX idx_province_code (province_code),
    INDEX idx_status (status),
    INDEX idx_urban_group (urban_group),
    INDEX idx_is_published (is_published),
    INDEX idx_is_confirmed (is_confirmed),
    INDEX idx_is_sample (is_sample),
    INDEX idx_is_backup (is_backup)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学校样本表';

-- 替换申请表
CREATE TABLE IF NOT EXISTS biz_replacement_apply (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '申请ID',
    apply_no VARCHAR(50) NOT NULL UNIQUE COMMENT '申请编号',
    original_school_id BIGINT NOT NULL COMMENT '原学校ID',
    original_school_name VARCHAR(200) COMMENT '原学校名称',
    target_school_id BIGINT COMMENT '替换后学校ID',
    target_school_name VARCHAR(200) COMMENT '替换后学校名称',
    apply_province VARCHAR(20) COMMENT '申请省份编码',
    apply_province_name VARCHAR(50) COMMENT '申请省份名称',
    apply_user_id BIGINT COMMENT '申请人ID',
    apply_user_name VARCHAR(50) COMMENT '申请人姓名',
    apply_reason TEXT COMMENT '申请理由',
    audit_status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT '审核状态：PENDING-待审核，APPROVED-已通过，REJECTED-已拒绝',
    audit_user_id BIGINT COMMENT '审核人ID',
    audit_user_name VARCHAR(50) COMMENT '审核人姓名',
    audit_remark VARCHAR(500) COMMENT '审核备注',
    apply_time DATETIME COMMENT '申请时间',
    audit_time DATETIME COMMENT '审核时间',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_apply_no (apply_no),
    INDEX idx_original_school_id (original_school_id),
    INDEX idx_audit_status (audit_status),
    INDEX idx_apply_province (apply_province)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='替换申请表';

-- 操作日志表
CREATE TABLE IF NOT EXISTS sys_operation_log (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '日志ID',
    module VARCHAR(50) COMMENT '操作模块',
    action VARCHAR(50) COMMENT '操作类型',
    operation_desc VARCHAR(500) COMMENT '操作描述',
    operator_id BIGINT COMMENT '操作人ID',
    operator_name VARCHAR(50) COMMENT '操作人姓名',
    ip_address VARCHAR(50) COMMENT 'IP地址',
    execution_time BIGINT COMMENT '执行时长(毫秒)',
    params TEXT COMMENT '请求参数(JSON)',
    result TEXT COMMENT '返回结果(JSON)',
    operation_time DATETIME NOT NULL COMMENT '操作时间',
    INDEX idx_module (module),
    INDEX idx_action (action),
    INDEX idx_operator_id (operator_id),
    INDEX idx_operation_time (operation_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- 初始化管理员账号 (密码: admin123，使用BCrypt加密)
-- 初始化全国34个省级行政区数据
INSERT INTO sys_province (code, name, status) VALUES
('11', '北京市', 1),
('12', '天津市', 1),
('13', '河北省', 1),
('14', '山西省', 1),
('15', '内蒙古自治区', 1),
('21', '辽宁省', 1),
('22', '吉林省', 1),
('23', '黑龙江省', 1),
('31', '上海市', 1),
('32', '江苏省', 1),
('33', '浙江省', 1),
('34', '安徽省', 1),
('35', '福建省', 1),
('36', '江西省', 1),
('37', '山东省', 1),
('41', '河南省', 1),
('42', '湖北省', 1),
('43', '湖南省', 1),
('44', '广东省', 1),
('45', '广西壮族自治区', 1),
('46', '海南省', 1),
('50', '重庆市', 1),
('51', '四川省', 1),
('52', '贵州省', 1),
('53', '云南省', 1),
('54', '西藏自治区', 1),
('61', '陕西省', 1),
('62', '甘肃省', 1),
('63', '青海省', 1),
('64', '宁夏回族自治区', 1),
('65', '新疆维吾尔自治区', 1),
('71', '台湾省', 1),
('81', '香港特别行政区', 1),
('82', '澳门特别行政区', 1)
ON DUPLICATE KEY UPDATE name = VALUES(name), status = VALUES(status);

INSERT INTO sys_user (username, password, real_name, role_type, province_code, province_name, status) VALUES
('center', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '中心管理员', 'CENTER', '', '', 1),
('province11', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '北京市管理员', 'PROVINCE', '11', '北京市', 1),
('province12', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '天津市管理员', 'PROVINCE', '12', '天津市', 1),
('province13', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '河北省管理员', 'PROVINCE', '13', '河北省', 1),
('province14', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '山西省管理员', 'PROVINCE', '14', '山西省', 1),
('province15', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '内蒙古自治区管理员', 'PROVINCE', '15', '内蒙古自治区', 1),
('province21', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '辽宁省管理员', 'PROVINCE', '21', '辽宁省', 1),
('province22', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '吉林省管理员', 'PROVINCE', '22', '吉林省', 1),
('province23', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '黑龙江省管理员', 'PROVINCE', '23', '黑龙江省', 1),
('province31', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '上海市管理员', 'PROVINCE', '31', '上海市', 1),
('province32', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '江苏省管理员', 'PROVINCE', '32', '江苏省', 1),
('province33', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '浙江省管理员', 'PROVINCE', '33', '浙江省', 1),
('province34', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '安徽省管理员', 'PROVINCE', '34', '安徽省', 1),
('province35', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '福建省管理员', 'PROVINCE', '35', '福建省', 1),
('province36', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '江西省管理员', 'PROVINCE', '36', '江西省', 1),
('province37', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '山东省管理员', 'PROVINCE', '37', '山东省', 1),
('province41', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '河南省管理员', 'PROVINCE', '41', '河南省', 1),
('province42', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '湖北省管理员', 'PROVINCE', '42', '湖北省', 1),
('province43', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '湖南省管理员', 'PROVINCE', '43', '湖南省', 1),
('province44', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '广东省管理员', 'PROVINCE', '44', '广东省', 1),
('province45', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '广西壮族自治区管理员', 'PROVINCE', '45', '广西壮族自治区', 1),
('province46', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '海南省管理员', 'PROVINCE', '46', '海南省', 1),
('province50', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '重庆市管理员', 'PROVINCE', '50', '重庆市', 1),
('province51', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '四川省管理员', 'PROVINCE', '51', '四川省', 1),
('province52', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '贵州省管理员', 'PROVINCE', '52', '贵州省', 1),
('province53', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '云南省管理员', 'PROVINCE', '53', '云南省', 1),
('province54', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '西藏自治区管理员', 'PROVINCE', '54', '西藏自治区', 1),
('province61', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '陕西省管理员', 'PROVINCE', '61', '陕西省', 1),
('province62', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '甘肃省管理员', 'PROVINCE', '62', '甘肃省', 1),
('province63', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '青海省管理员', 'PROVINCE', '63', '青海省', 1),
('province64', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '宁夏回族自治区管理员', 'PROVINCE', '64', '宁夏回族自治区', 1),
('province65', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '新疆维吾尔自治区管理员', 'PROVINCE', '65', '新疆维吾尔自治区', 1),
('province71', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '台湾省管理员', 'PROVINCE', '71', '台湾省', 1),
('province81', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '香港特别行政区管理员', 'PROVINCE', '81', '香港特别行政区', 1),
('province82', '$2a$10$QWZGmv8VnMyDcpu9dgfPFOKW9mka.Ip8TfsHYg2gdYFHcG3IyrwsK', '澳门特别行政区管理员', 'PROVINCE', '82', '澳门特别行政区', 1);

-- 初始化示例学校数据
INSERT INTO biz_school (school_code, school_name, province_code, province_name, city_code, city_name, district_code, district_name, school_type, is_sample, is_backup, status, sample_batch) VALUES
('510101001', '成都市第一实验小学', '51', '四川省', '5101', '成都市', '510104', '锦江区', 'PRIMARY', 1, 0, 'NORMAL', '2024第一批'),
('510101002', '成都市第二实验小学', '51', '四川省', '5101', '成都市', '510104', '锦江区', 'PRIMARY', 1, 0, 'NORMAL', '2024第一批'),
('510101003', '成都市锦江区第一小学', '51', '四川省', '5101', '成都市', '510104', '锦江区', 'PRIMARY', 0, 1, 'NORMAL', ''),
('510101004', '成都市锦江区第二小学', '51', '四川省', '5101', '成都市', '510104', '锦江区', 'PRIMARY', 0, 1, 'NORMAL', ''),
('440301001', '深圳市第一实验学校', '44', '广东省', '4403', '深圳市', '440304', '福田区', 'JUNIOR', 1, 0, 'NORMAL', '2024第一批'),
('440301002', '深圳市福田区实验中学', '44', '广东省', '4403', '深圳市', '440304', '福田区', 'JUNIOR', 0, 1, 'NORMAL', '');
