#!/bin/bash
DM_HOME="/home/dmdbms"
BAK_DIR="/data/backup"
KEEP_DAYS=60
PWD_VAL='"Dameng@123"'

export LD_LIBRARY_PATH="${DM_HOME}/bin:${LD_LIBRARY_PATH}"
export PATH="${DM_HOME}/bin:${PATH}"

# 格式：别名,ip,port,schema
DB_LIST=(
"czfz,20.12.192.2,3435,CZFZ"
"work_wps,20.12.192.2,3435,WORK_WPS"
)

mkdir -p "${BAK_DIR}"

for item in "${DB_LIST[@]}"; do
  db_alias=$(echo "$item" | cut -d',' -f1)
  db_ip=$(echo "$item" | cut -d',' -f2)
  db_port=$(echo "$item" | cut -d',' -f3)
  schema_str=$(echo "$item" | cut -d',' -f4)

  conn_str="SYSDBA/${PWD_VAL}@${db_ip}:${db_port}"
  DATE=$(date +%Y%m%d_%H%M%S)
  DMP_FILE="${BAK_DIR}/${db_alias}_${DATE}.dmp"
  LOG_FILE="${BAK_DIR}/${db_alias}_${DATE}.log"

  echo "===== 开始备份 ${db_alias} ====="
  if [ -n "${schema_str}" ]; then
    dexp USERID="${conn_str}" \
    FILE="${DMP_FILE}" \
    LOG="${LOG_FILE}" \
    SCHEMAS="${schema_str}" \
    COMPRESS=Y \
    PARALLEL=1 \
    TABLE_PARALLEL=1
  else
    dexp USERID="${conn_str}" \
    FILE="${DMP_FILE}" \
    LOG="${LOG_FILE}" \
    FULL=Y \
    COMPRESS=Y \
    PARALLEL=1 \
    TABLE_PARALLEL=1
  fi
  ret=$?
  if [ ${ret} -ne 0 ]; then
    echo "【ERROR】${db_alias} 导出异常，返回码：${ret}"
  else
    echo "【OK】${db_alias} 导出脚本执行返回码 0，仍需核对日志有无警告"
  fi
done

find "${BAK_DIR}" -type f -name "*.dmp" -mtime +${KEEP_DAYS} -delete
find "${BAK_DIR}" -type f -name "*.log" -mtime +${KEEP_DAYS} -delete
