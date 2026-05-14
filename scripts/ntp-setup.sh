#!bin/bash

yum install ntp -y
systemctl start ntpd
systemctl enable ntpd

# 配置阿里云NTP服务器
echo "server ntp1.aliyun.com iburst" >> /etc/ntp.conf
echo "server ntp2.aliyun.com iburst" >> /etc/ntp.conf

systemctl restart ntpd
