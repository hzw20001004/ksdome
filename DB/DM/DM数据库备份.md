# 查看环境
echo $DM_HOME
ps -ef | grep dmserver | grep -v grep

# 创建 /home/dmdba/dm8_dexp_multi.sh


# 文件授权
chmod +x /home/dmdba/dm8_dexp_multi.sh
chown dmdba:dinstall /home/dmdba/dm8_dexp_multi.sh

# 手工触发测试
su - dmdba -s /bin/bash /home/dmdba/dm8_dexp_multi.sh
ls -lh /dmbak/dm8_dexp/

# 加入定时任务
(crontab -l 2>/dev/null; echo "0 2 * * * su - dmdba -s /bin/bash /home/dmdba/dm8_dexp_multi.sh") | crontab -
crontab -l


明天来看备份是否多了起来  有就没问题了

# 扩容磁盘
查看磁盘
lsblk
安装工具
yum install -y cloud-utils-growpart

LC_ALL=en_US.UTF-8 growpart /dev/vdb 1
resize2fs /dev/vdb1
lsblk /dev/vdb
df -h /data
lsblk






