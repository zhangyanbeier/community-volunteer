-- ============================================================
-- 面向社区公共服务的志愿活动组织平台 - 数据库脚本
-- MySQL 8.0 / utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS `community_volunteer`
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE `community_volunteer`;

-- ------------------------------------------------------------
-- 1. 用户表（管理员 / 社区管理员 / 志愿者共用）
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `sys_user` (
    `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `username`    VARCHAR(50)  NOT NULL COMMENT '登录账号',
    `password`    VARCHAR(100) NOT NULL COMMENT '密码（加密存储）',
    `real_name`   VARCHAR(50)  NOT NULL COMMENT '真实姓名',
    `avatar`      VARCHAR(255)          DEFAULT NULL COMMENT '头像地址',
    `gender`      TINYINT      NOT NULL DEFAULT 0 COMMENT '性别：0未知 1男 2女',
    `phone`       VARCHAR(20)           DEFAULT NULL COMMENT '手机号',
    `email`       VARCHAR(100)          DEFAULT NULL COMMENT '邮箱',
    `role`        VARCHAR(20)  NOT NULL DEFAULT 'VOLUNTEER' COMMENT '角色：ADMIN管理员 COMMUNITY社区管理员 VOLUNTEER志愿者',
    `status`      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：1正常 0禁用',
    `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    KEY `idx_role` (`role`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '用户表';

-- ------------------------------------------------------------
-- 2. 社区表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `community` (
    `id`            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `name`          VARCHAR(100) NOT NULL COMMENT '社区名称',
    `address`       VARCHAR(255)          DEFAULT NULL COMMENT '社区地址',
    `contact_name`  VARCHAR(50)           DEFAULT NULL COMMENT '联系人',
    `contact_phone` VARCHAR(20)           DEFAULT NULL COMMENT '联系电话',
    `description`   TEXT                  DEFAULT NULL COMMENT '社区简介',
    `status`        TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：1正常 0停用',
    `created_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`       TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    KEY `idx_name` (`name`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '社区表';

-- ------------------------------------------------------------
-- 3. 志愿者信息表（与 sys_user 一对一）
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `volunteer` (
    `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`     BIGINT       NOT NULL COMMENT '用户ID',
    `id_card`     VARCHAR(18)           DEFAULT NULL COMMENT '身份证号',
    `skills`      VARCHAR(255)          DEFAULT NULL COMMENT '技能特长',
    `total_hours` DECIMAL(10, 1) NOT NULL DEFAULT 0.0 COMMENT '累计志愿时长（小时）',
    `points`      INT          NOT NULL DEFAULT 0 COMMENT '志愿积分',
    `join_date`   DATE                  DEFAULT NULL COMMENT '加入日期',
    `status`      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：1正常 0停用',
    `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '志愿者信息表';

-- ------------------------------------------------------------
-- 4. 志愿活动表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `activity` (
    `id`                   BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `title`                VARCHAR(100) NOT NULL COMMENT '活动标题',
    `cover`                VARCHAR(255)          DEFAULT NULL COMMENT '活动封面',
    `content`              TEXT                  DEFAULT NULL COMMENT '活动详情',
    `community_id`         BIGINT       NOT NULL COMMENT '所属社区ID',
    `organizer_id`         BIGINT       NOT NULL COMMENT '发布人（用户ID）',
    `category`             VARCHAR(30)  NOT NULL DEFAULT '社区服务' COMMENT '活动分类',
    `location`             VARCHAR(255)          DEFAULT NULL COMMENT '活动地点',
    `start_time`           DATETIME     NOT NULL COMMENT '开始时间',
    `end_time`             DATETIME     NOT NULL COMMENT '结束时间',
    `signup_deadline`      DATETIME     NOT NULL COMMENT '报名截止时间',
    `max_participants`     INT          NOT NULL DEFAULT 0 COMMENT '招募人数，0表示不限',
    `current_participants` INT          NOT NULL DEFAULT 0 COMMENT '已报名人数',
    `service_hours`        DECIMAL(5, 1) NOT NULL DEFAULT 0.0 COMMENT '可认定志愿时长（小时）',
    `status`               TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：0草稿 1报名中 2进行中 3已结束 4已取消',
    `created_at`           DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`           DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`              TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    KEY `idx_community_id` (`community_id`),
    KEY `idx_organizer_id` (`organizer_id`),
    KEY `idx_status_start` (`status`, `start_time`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '志愿活动表';

-- ------------------------------------------------------------
-- 5. 活动报名表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `activity_signup` (
    `id`            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `activity_id`   BIGINT       NOT NULL COMMENT '活动ID',
    `user_id`       BIGINT       NOT NULL COMMENT '志愿者用户ID',
    `signup_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '报名时间',
    `status`        TINYINT      NOT NULL DEFAULT 0 COMMENT '状态：0待审核 1已通过 2已拒绝 3已取消',
    `checkin_time`  DATETIME              DEFAULT NULL COMMENT '签到时间',
    `checkout_time` DATETIME              DEFAULT NULL COMMENT '签退时间',
    `service_hours` DECIMAL(5, 1) NOT NULL DEFAULT 0.0 COMMENT '实际认定时长（小时）',
    `remark`        VARCHAR(255)          DEFAULT NULL COMMENT '备注',
    `created_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`       TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_activity_user` (`activity_id`, `user_id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '活动报名表';

-- ------------------------------------------------------------
-- 6. 志愿服务时长记录表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `service_record` (
    `id`          BIGINT        NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`     BIGINT        NOT NULL COMMENT '志愿者用户ID',
    `activity_id` BIGINT        NOT NULL COMMENT '活动ID',
    `hours`       DECIMAL(5, 1) NOT NULL DEFAULT 0.0 COMMENT '认定时长（小时）',
    `record_date` DATE          NOT NULL COMMENT '记录日期',
    `status`      TINYINT       NOT NULL DEFAULT 1 COMMENT '状态：0待确认 1已确认',
    `remark`      VARCHAR(255)  DEFAULT NULL COMMENT '备注',
    `created_at`  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`     TINYINT       NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_activity` (`user_id`, `activity_id`),
    KEY `idx_record_date` (`record_date`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '志愿服务时长记录表';

-- ------------------------------------------------------------
-- 7. 公告表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `announcement` (
    `id`           BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `title`        VARCHAR(100) NOT NULL COMMENT '公告标题',
    `content`      TEXT                  DEFAULT NULL COMMENT '公告内容',
    `publisher_id` BIGINT       NOT NULL COMMENT '发布人（用户ID）',
    `community_id` BIGINT                DEFAULT NULL COMMENT '所属社区ID',
    `status`       TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：0草稿 1已发布 2已下线',
    `published_at` DATETIME              DEFAULT NULL COMMENT '发布时间',
    `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `deleted`      TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0未删除 1已删除',
    PRIMARY KEY (`id`),
    KEY `idx_community_id` (`community_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '公告表';
