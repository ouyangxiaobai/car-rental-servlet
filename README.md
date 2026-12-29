# 汽车租赁与门店管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/46647) · [GitHub](https://github.com/ouyangxiaobai/car-rental-servlet) · [Gitee](https://gitee.com/asdfasdasdfe/car-rental-servlet)

项目提供车型浏览、租车日期选择、门店及车辆信息管理。与校园电动车租赁项目采用相近的工程结构，数据库连接默认指向 carrental1。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 汽车租赁首页

![汽车租赁首页](docs/1.png)

### 租赁日期选择

![租赁日期选择](docs/2.png)

### 预订结果

![预订结果](docs/3.png)

### 车辆管理

![车辆管理](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 16 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE carrental1 CHARACTER SET utf8mb4;
USE carrental1;
SOURCE schema.sql;
~~~

## 部署应用

将 src 设为源码目录、WebRoot 设为 Web 根目录。在 [DBUtil](src/com/cuc/util/DBUtil.java) 检查连接地址，设置 DB_USERNAME 和 DB_PASSWORD 环境变量。部署至 Tomcat 8.5 后访问 member/welcome.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/CarRentalOnline`，访问 `http://localhost:8080/CarRentalOnline/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

新增测试门店和车辆，选择租用日期并生成模拟订单。在管理端按门店查询，确认所选车型和日期。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
commons-dbcp-1.3.jar
commons-pool-1.5.4.jar
gson-2.2.4-javadoc.jar
gson-2.2.4-sources.jar
gson-2.2.4.jar
jstl.jar
log4j-1.2.14.jar
mysql-connector-java-5.0.8-bin.jar
quartz-1.8.6.jar
slf4j-api-1.6.0.jar
slf4j-log4j12-1.6.0.jar
standard.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
