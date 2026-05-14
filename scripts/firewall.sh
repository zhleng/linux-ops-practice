#!/bin/bash
# 开启防火墙
systemctl start firewalld

# 开放必要端口
firewall-cmd --permanent --add-port=2222/tcp
firewall-cmd --permanent --add-port=80/tcp
firewall-cmd --permanent --add-port=443/tcp

# MySQL只允许内网访问
firewall-cmd --permanent --add-rich-rule='rule family="ipv4" source address="192.168.10.0/24" port protocol="tcp" port="3306" accept'

# 重载生效
firewall-cmd --reload
