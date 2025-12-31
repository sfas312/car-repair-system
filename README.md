# 汽车维修管理系统

一个基于JavaWeb的汽车维修管理系统，采用三层架构设计，支持管理员、维修人员和客户三种角色。

## 项目结构

```
src/main/java/com/carrepair/
├── controller/           # 控制层
│   ├── base/
│   └── *.java
├── service/              # 业务层
│   ├── impl/
│   └── *.java
├── dao/                  # 数据访问层
│   ├── impl/
│   └── *.java
├── entity/               # 实体类
├── filter/               # 过滤器
└── utils/                # 工具类
```

## 功能模块

### 1. 客户信息管理
- 管理员：增删改查
- 客户：查看/修改自己的信息

### 2. 车辆信息管理
- 管理员/维修人员：增删改查

### 3. 维修人员信息管理
- 管理员：增删改查

### 4. 维修信息管理
- 管理员/维修人员：增删改查

### 5. 维修订单管理
- 管理员/维修人员：增删改查
- 订单主表+订单明细表设计

### 6. 零件库存管理
- 管理员/维修人员：增删改查

### 7. 客户反馈评价
- 客户：新增
- 管理员：查询/查看

## 技术架构

- **前端**: JSP + Bootstrap
- **后端**: Java Servlet
- **数据库**: MySQL
- **架构**: 三层架构（表现层、业务层、数据处理层）
- **权限控制**: Session + Filter

## 数据库配置

修改 `src/main/java/com/carrepair/utils/DBUtil.java` 中的数据库连接信息：

```java
private static final String URL = "jdbc:mysql://localhost:3306/carrepair_system?useSSL=false&serverTimezone=UTC&characterEncoding=utf8";
private static final String USERNAME = "root";
private static final String PASSWORD = "123456";
```

## 初始化数据

执行 `src/main/resources/database.sql` 文件创建数据库表结构和初始数据。

## 角色说明

- **管理员**: 用户名 `admin`，密码 `123456`
- **维修人员**: 需要由管理员创建
- **客户**: 需要由管理员创建

## 部署说明

1. 创建MySQL数据库并执行database.sql
2. 修改数据库连接配置
3. 部署到Tomcat等Web服务器
4. 访问 http://localhost:8080/项目名

## 权限控制

系统通过Filter实现基于角色的权限控制：
- 管理员：可以访问所有功能
- 维修人员：可以访问车辆、维修、订单、零件管理功能
- 客户：可以查看自己的信息和反馈功能