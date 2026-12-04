# Sql 基础语法 Dome

>创建数据库
```sql
终极登录方法（分步，绝对成功）
disql /nolog
conn SYSDBA/"*******"@localhost:4236

```

达梦数据库导入
先导入表

解决字符大小扩大  VARCHAR(10 CHAR) VARCHAR(10)
再导数据

disql SYSDBA/"Dameng123"@localhost:3435


查询最大的10个表
SELECT
OWNER,
TABLE_NAME,
ROUND(TABLE_USED_PAGES(OWNER, TABLE_NAME) * PAGE() / 1048576.0, 2) AS REAL_USED_MB,
TABLE_ROWCOUNT(OWNER, TABLE_NAME) AS ROWS
FROM DBA_TABLES
ORDER BY REAL_USED_MB DESC
LIMIT 10;

