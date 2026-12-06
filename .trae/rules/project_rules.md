# 社区志愿活动平台 - 项目规则

## 1. 项目背景
- 毕业论文题目：基于 SpringBoot 的面向社区公共服务的志愿活动组织平台设计与实现
- 代码会话开工前必须先读 `docs/项目进展.md`
- 每完成一个模块，必须在该文件「二、进展记录」追加记录，并同步更新表清单、接口清单

## 2. 技术栈（不得擅自更换）
- 后端：Spring Boot 3.3.5 + JDK 17 + Maven + MyBatis-Plus 3.5.7 + MySQL 8 + JWT（jjwt 0.12.6）
- 前端：Vue 3 + Vite + Element Plus + Axios + Vue Router + Pinia + ECharts
- 后端端口 8080，前端端口 5173，前端通过 `/api` 代理到后端

## 3. 目录结构
```
code/
  server/                 后端 Maven 工程
    src/main/java/com/volunteer/platform/
      controller/         接口层
      service/            业务接口 + impl/ 实现
      mapper/             数据访问层
      entity/             数据库实体
      dto/                请求参数对象
      vo/                 响应视图对象
      config/             配置类
      interceptor/        拦截器
      util/               工具类
      common/             统一返回、常量、异常
      annotation/         自定义注解（如角色权限）
    src/main/resources/application.yml
  web/                    前端 Vite 工程
  sql/                    建库建表与初始化脚本
```

## 4. 后端规范
- 包名统一 `com.volunteer.platform`
- 接口统一前缀 `/api`，统一返回 `Result<T>`（code=200 成功，code=500 业务失败，code=401 未登录）
- 分页参数统一 `page`、`pageSize`，分页结果用 MyBatis-Plus `Page`
- Controller 只做参数接收与结果返回，业务逻辑放 Service
- Mapper 接口必须标注 `@Mapper`（项目未开启全局 MapperScan）
- 密码必须使用 BCrypt 加密存储，禁止明文或 MD5
- 需要限制角色的接口用 `@RequireRole({"ADMIN"})` 标注，角色值为 ADMIN / COMMUNITY / VOLUNTEER
- 表名小写下划线、字段小写下划线，实体用驼峰并加 `@TableName`
- 所有表包含公共字段：`id` BIGINT 自增、`created_at`、`updated_at`、`deleted`（0 未删 / 1 已删）
- 日期时间统一用 `LocalDateTime`，Jackson 输出格式 `yyyy-MM-dd HH:mm:ss`

## 5. 前端规范
- 使用 `<script setup>` 组合式 API
- 页面放 `src/views`，公共组件放 `src/components`，接口请求放 `src/api`
- 请求统一走 `src/utils/request.js` 封装的 Axios 实例，自动携带 JWT
- 样式优先使用 Element Plus 组件，不自造重复组件

## 6. 协作与约束
- 一次只做一个模块：先给表结构和接口清单，确认后再写代码
- 不修改 `docs/毕设参考/`、`docs/项目进展.md` 以外未经允许的文档，不改 `任务书`、`湖北大学本科毕业论文（设计）文档规范`
- 不提交密码、`.env`、`target/`、`node_modules/`
- 新增依赖必须先说明用途和版本，不引入未约定的框架
- Git 提交信息格式：`feat(模块): 说明`、`fix(模块): 说明`、`docs: 说明`
