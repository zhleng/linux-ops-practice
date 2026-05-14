#!/bin/bash
BACKUP_DIR="/backup/mysql"
DATE=$(date +%Y%m%d)
DB_NAME="wordpress"

mkdir -p $BACKUP_DIR
mysqldump -uroot -p'Wordpress@123' $DB_NAME > $BACKUP_DIR/${DB_NAME}_$DATE.sql

# 删除7天前的备份
find $BACKUP_DIR -name "*.sql" -mtime +7 -delete
