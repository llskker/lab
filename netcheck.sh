#!/bin/bash
#含参数的

#设置默认值
TARGET_IP="8.8.8.8"
INTERFACE="ens33"

#处理命令行参数
while [[ $# -gt 0 ]]; do
  case $1 in 
      -i|-interface)
          INTERFACE="$2"
          shift 2 #消耗2个参数：选项和值
          ;;
    -t|target)
       TARGET_IP="$2"
       shift 2
       ;;
    *)
       echo "unknown option: $1"
       echo "usage: $0 [-i interface] [-t D.ip]"
       exit 1
       ;;
  esac
done

echo "interface: $INTERFACE"
echo "testtaget: $TARGET_IP"
echo ""   ##输出一个空行

#检查指定的网络接口是否存在
if ! ip link show $INTERFACE &> /dev/null;
then
    echo "error:interface $INTERFACE no exist"
    exit 1
fi 
#执行检查
echo "==interface $INTERFACE status=="
ip addr show $INTERFACE
echo ""

echo "===connecting test==="
#使用‘-I’指定从该接口发出ping包，某些环境可能需要sudo权限
ping -c 4 -I $INTERFACE $TARGET_IP

