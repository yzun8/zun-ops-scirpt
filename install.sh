#!/bin/bash

clear
echo "======================================"
echo "   欢迎使用 ZUN 运维优化脚本"
echo "--------------------------------------"
echo " 海外服务器 | 高防服务器 | CDN"
echo " 支持24小时测试"
echo " TG: @你的TG账号"
echo "======================================"
sleep 2

echo "开始更新系统..."
apt update -y && apt upgrade -y

echo "安装常用工具..."
apt install -y curl wget sudo vim

echo "开启BBR加速..."
echo "net.core.default_qdisc=fq" >> /etc/sysctl.conf
echo "net.ipv4.tcp_congestion_control=bbr" >> /etc/sysctl.conf
sysctl -p

echo "设置时区..."
timedatectl set-timezone Asia/Kuala_Lumpur

echo "优化完成！"
echo "--------------------------------------"
echo " 由 ZUN 提供技术支持"
echo " TG:@WXVX_yuzun"
echo "--------------------------------------"
