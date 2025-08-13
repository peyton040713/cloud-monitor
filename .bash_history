/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --storage.path=/var/lib/alertmanager   --web.listen-address=:9093   --cluster.listen-address=""
ss -lntp | grep 9093
netstat -tulnp|grep alertmanager
kill -9 4637
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --storage.path=/var/lib/alertmanager   --web.listen-address=:9093   --cluster.listen-address=""
systemctl enable --now alertmanager
systemctl status alertmanager
ss -lntp | grep 9093
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Test","severity":"critical"},"annotations":{"summary":"强制 测试"}}]'
# 重新发送
curl -X POST http://localhost:9093/api/v2/alerts 
clear
curl -X DELETE http://localhost:9093/api/v2/alerts
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Test","severity":"critical"},"annotations":{"summary":"强制 测试"}}]'
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Test","severity":"critical"},"annotations":{"summary":"强制 测试"}}]'
curl -s http://localhost:9093/api/v2/alerts | jq .
journalctl -u alertmanager -f
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{
        "labels": {
          "alertname": "TestDing",
          "severity": "critical",
          "instance": "test-node"
        },
        "annotations": {
          "summary": "【监控】强制 测试钉钉告警"
        },
        "startsAt": "'$(date -u +%Y-%m-%dT%H:%M:%S.%3NZ)'"
      }]'
journalctl -u alertmanager -f
curl -s http://localhost:9093/api/v2/alerts | jq .
sed -i 's/group_interval: .*/group_interval: 0s/' /etc/alertmanager/alertmanager.yml
sed -i 's/group_wait: .*/group_wait: 0s/' /etc/alertmanager/alertmanager.yml
systemctl reload alertmanager
systemctl restart alertmanager
# 清空旧告警（可选）
curl -X DELETE http://localhost:9093/api/v2/alerts
# 发送
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"TestNow","severity":"critical"},"annotations":{"summary":"立即推送测试"}}]'
systemctl status alertmanager
sed -i 's/group_interval: 0s/group_interval: 1s/' /etc/alertmanager/alertmanager.yml
sed -i 's/group_wait: 0s/group_wait: 1s/'   /etc/alertmanager/alertmanager.yml
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --check-config
systemctl start alertmanager
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"TestNow","severity":"critical"},"annotations":{"summary":"立即推送测试"}}]'
journalctl -u alertmanager -f
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"TestNow","severity":"critical"},"annotations":{"summary":"立即推送测试"}}]'
journalctl -u alertmanager -f
clear
grep 'url:' /etc/alertmanager/alertmanager.yml | cat -A
# 备份
cp /etc/alertmanager/alertmanager.yml /etc/alertmanager/alertmanager.yml.bak
# 用引号+无空格
sed -i 's|url:.*|url: "https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129"|' /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"TestSpace","severity":"critical"},"annotations":{"summary":"空格修复测试"}}]'
journalctl -u alertmanager -f
sed -i 's|url:.*|url: https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129|'   /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"URL 修复，马上收到！"}}]'
journalctl -u alertmanager -f
cat >/etc/alertmanager/alertmanager.yml <<'EOF'
global:
  smtp_smarthost: 'localhost:587'
  smtp_from: 'alertmanager@example.com'

route:
  group_by: ['alertname']
  group_wait: 1s
  group_interval: 1s
  repeat_interval: 1h
  receiver: dingding
  routes:
    - match: {}
      receiver: dingding

receivers:
  - name: dingding
    webhook_configs:
      - url: 'https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129'
        send_resolved: true
EOF

systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"CleanURL","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
journalctl -u alertmanager -f
cat >/etc/alertmanager/alertmanager.yml <<'EOF'
global:
  smtp_smarthost: 'localhost:587'
  smtp_from: 'alertmanager@example.com'

route:
  group_by: ['alertname']
  group_wait: 1s
  group_interval: 1s
  repeat_interval: 1h
  receiver: dingding
  routes:
    - match: {}
      receiver: dingding

receivers:
  - name: dingding
    webhook_configs:
      - url: https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129
        send_resolved: true
EOF

systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Done","severity":"critical"},"annotations":{"summary":"钉钉终于收到啦！"}}]'
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Done","severity":"critical"},"annotations":{"summary":"钉钉终于收到啦！"}}]'
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Done","severity":"critical"},"annotations":{"summary":"钉钉终于收到啦！"}}]'
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Done","severity":"critical"},"annotations":{"summary":"钉钉终于收到啦！"}}]'
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"Done","severity":"critical"},"annotations":{"summary":"钉钉终于收到啦！"}}]'
journalctl -u alertmanager -f
cat /etc/alertmanager/alertmanager.yml
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --check-config
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
journalctl -u alertmanger -f
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
journalctl -u alertmanager -f
curl -X POST https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129   -H 'Content-Type: application/json'   -d '{"msgtype":"text","text":{"content":"测试"}}'
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --log.level=debug
systemctl start firewall
systemctl start firewalls
ss -lntp | grep 9094
kill -9 128
kill -9 6172
systemctl restart alertmanager
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
journalctl -u alertmanager -f
curl -X POST https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129   -H 'Content-Type: application/json'   -d '{"msgtype":"text","text":{"content":"测试"}}'
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
curl -X POST http://localhost:9093/api/v2/alerts   -H 'Content-Type: application/json'   -d '[{"labels":{"alertname":"FinalTest","severity":"critical"},"annotations":{"summary":"钉钉收到啦！"}}]'
curl -X POST https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129   -H 'Content-Type: application/json'   -d '{"msgtype":"text","text":{"content":"测试"}}'
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --log.level=debug
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --log.level=debug
systemctl stop alertmanager
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager   --config.file=/etc/alertmanager/alertmanager.yml   --log.level=debug
cat /etc/alertmanager/alertmanager.yml
date
curl -I https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129
firewall-cmd --list-all
nslookup oapi.dingtalk.com
yum install nslookup
yum install -y bind-utils
nslookup oapi.dingtalk.com
curl -v https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129
telnet oapi.dingtalk.com 443
journalctl -u alertmanager -30
journalctl -u alertmanager 
journalctl -u alertmanager -f
stress -cpu 6 -timeout 180 &
stress --cpu 6 --timeout 180 &
top
systemctl status alertmanager
systemctl start alertmanager
systemctl status alertmanager
stress --cpu 6 --timeout 180 &
top
curl oapi.dingtalk.com
ping oapi.dingtalk.com
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
-l
systemctl status alertmanager -l
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
vim /etc/alertmanager/alertmanager.yml
vim
vim /etc/alertmanager/templates/dingding.tmpl
vim /etc/alertmanager/alertmanager.yml
curl -X POST 'https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129' -H 'Content-Type: application/json' -d '{
    "msgtype": "text",
    "text": {
        "content": "测试消息：来自Alertmanager的告警通知"
    }
}'
cat /etc/alertmanager/alertmanager.yml
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
# 查看 Alertmanager 日志文件
tail -f /var/log/alertmanager/alertmanager.log
systemctl restart alertmanager
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
vim /etc/alertmanager/alertmanager.yml
systemctl status alertmanager
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
stress --cpu 6 --timeout 180 &
top
vim /etc/alertmanager/templates/dingding.tmpl
sudo vim /etc/alertmanager/templates/dingding.tmpl
sudo chmod 755 /etc/alertmanager/templates/
ls /etc/alertmanager
mkdir /templates
touch dingding.tmpl
ls
mv dingding.tmpl /etc/alertmanager/templates
cd /etc/alertmanager/templates
mv /etc/alertmanager/templates dingding.tmpl
mkdir -p /etc/alertmanager/templates
mv /etc/alertmanager/dingding.tmpl ./templates/dingding.tmpl
mv /etc/alertmanager/dingding.tmpl ./templates/
cd /etc/alertmanager/dingding.tmpl 
cd /etc/alertmanager/templates 
ls
find /backend -name dingding.tmpl
find /opt/cloud_monitor/backend/ -name dingding.tmpl
mv /opt/cloud_monitor/backend/dingding.tmpl /etc/alertmanager/templates/
ls
vim dingding.tmpl
systemctl restart alertmanager
systemctl status alertmanager
curl -X POST 'https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129' -H 'Content-Type: application/json' -d '{"msgtype": "text","text": {"content": "测试消息"}}'
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
systemctl restart alertmanager
systemctl status alertmanager
tail -f /var/log/alertmanager/alertmanager.log
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
alertmanager --config.file=/etc/alertmanager/alertmanager.yml --config.check
cd ~
alertmanager --config.file=/etc/alertmanager/alertmanager.yml --config.check
/opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager --config.file=/etc/alertmanager/alertmanager.yml --config.check
alertmanager --version
vim ~/.bashrc
vim ~/.bash_profile
source ~/.bash_profile
cd /opt/cloud_monitor/alertmanager
ls
cloud_monitor
cd /opt/cloud_monitor
ls
cd /opt
ls
cd /opt/cloud_monitor/
ls
cd /opt/cloud_monitor/prometheus
ls
prometheus.yml
ls -a /opt/
ls /etc/
cd /etc
ls
find /etc/ -name alertmanager
find /etc/ -name alertmanager.yml
vim /etc/alertmanager/alertmanager.yml
cd ~
ls
exit
ls
pwd
/bash
cd /opt/cloud_monitor
ls
ls -a
cat /etc/prometheus/prometheus.yml
whereis find
whereis pip3
systemctl start firewall
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ls
alertmanager --config.file=/path/to/alertmanager.yml --log.level=debug
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
journalctl -u alertmanager -f
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
"labels": {
"alertname": "TestAlert",
"severity": "critical"
},
"annotations": {
"description": "This is a test alert from Alertmanager",
"summary": "Test alert"
},
"startsAt": "2024-07-25T14:45:00Z",
"generatorURL": "http://localhost:9090/graph"
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
"labels": {
"alertname": "TestAlert11",
"severity": "critical"
},
"annotations": {
"description": "This is a test alert from Alertmanager",
"summary": "Test alert"
},
"startsAt": "2024-07-25T14:45:00Z",
"generatorURL": "http://localhost:9090/graph"
cat /etc/alertmanager/alertmanager.yml
cat /etc/prometheus/prometheus.yml
cat /etc/alertmanager/ruels/alert.rules.yml
ls /etc/alertmanager/ruels
ls /etc/alertmanager/ruels/
cd /etc/alertmanager
ls
find /etc/ -name alert.rules.yml
cat /etc/prometheus/rules/alert.rules.yml
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
cat /etc/alertmanager/alertmanager.yml
journalctl -u alertmanager -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
cat /etc/alertmanager/alertmanager.yml
docker pull prometheus-webhook-dingtalk
docker pull timonwong/prometheus-webhook-dingtalk:latest
docker --version
docker pull timonwong/prometheus-webhook-dingtalk:latest
docker pull prometheus-webhook-dingtalk:latest
cd /opt/prometheus
cd /opt/prometheus/
cd /opt/prometheus
cd /opt
ls

cd /opt/cloud_monitor/prometheus/dingtalk
cd /cloud_monitor/prometheus/dingtalk
wget -c https://github.com/timonwong/prometheus-webhook-dingtalk/releases/download/v1.4.0/prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
tar -vxzf prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
mv prometheus-webhook-dingtalk-1.4.0.linux-amd64 /usr/local/prometheus-webhook-dingtalk
cd /usr/local/prometheus-webhook-dingtalk
AI写代码
ls
cd /usr/local/prometheus-webhook-dingtalk
cd /usr/lib/systemd/system
vim prometheus-webhook-dingtalk.service
systemctl daemon-reload
systemctl enable prometheus-webhook-dingtalk
systemctl status prometheus-webhook-dingtalk
systemctl start prometheus-webhook-dingtalk.service
systemctl status prometheus-webhook-dingtalk
cd /opt/cloud_monitor/prmetheus
cd /opt/cloud_monitor/prometheus
ls
cd /data/prometheus/dingtalk/prometheus-webhook-dingtalk-1.4.0.linux-amd64
ls
cd /opt/cloud_monitor/prometheus/dingtalk
cd /opt/cloud_monitor/prometheus
ls
find ~ -name prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
find ~/ -name prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
cd prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
cd /data/prometheus/dingtalk/prometheus-webhook-dingtalk-1.4.0.linux-amd64
 cd /cloud_monitor/prometheus/dingtalk
ls
cd prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
cd prometheus-webhook-dingtalk-1.4.0.linux-amd64
cd /usr/local/prometheus-webhook-dingtalk
ls
nohup ./prometheus-webhook-dingtalk --ding.profile=“ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=aceff59d093d2589ff07e2fff33544d48a928dc6ad2b1dbcb42b08669d33a046” 2>&1 1>prometheus-webhook-dingtalk.out &
————————————————
版权声明：本文为CSDN博主「k.o.b.e-24」的原创文章，遵循CC 4.0 BY-SA版权协议，转载请附上原文出处链接及本声明。
原文链接：https://blog.csdn.net/manba_24/article/details/123022200
nohup ./prometheus-webhook-dingtalk --ding.profile=“ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=aceff59d093d2589ff07e2fff33544d48a928dc6ad2b1dbcb42b08669d33a046” 2>&1 1>prometheus-webhook-dingtalk.out &
nohup ./prometheus-webhook-dingtalk --ding.profile="ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=aceff59d09d2589ff07e2fff33544d48a928dc6ad2b1dbcb42b08669d33a046" 2>&1 1>prometheus-webhook-dingtalk.out &
ps aux | grep prometheus-webhook-dingtalk
exit
mkdir -p /opt/cloud_monitor/grafana
ls
#!/bin/bash
# 恢复默认环境变量
export PATH=/bin:/usr/bin:/usr/local/bin:/sbin:/usr/sbin:/usr/local/sbin
# 检查并修复基础工具包
if command -v yum &> /dev/null; then     yum clean all;     yum reinstall coreutils -y; elif command -v apt-get &> /dev/null; then     apt-get update;     apt-get install --reinstall coreutils -y; else     echo "无法检测到包管理器，请手动检查和修复基础工具包"; fi
# 验证基础命令是否可用
echo "验证基础命令是否可用："
mkdir -p /opt/cloud_monitor/grafana
ls /opt/cloud_monitor/
vim /etc/prometheus/prometheus.yml
vim /etc/alertmanager/alertmanager.yml
cd /opt/cloud_monitor/prometheus
ls
cd /opt/cloud_monitor
ls
ls /etc/prometheus
find ~ -name dingtalk
ls /data/prometheus/dingtalk
ls /data/prometheus
prometheus-webhook-dingtalk --version
mkdir -p /data/prometheus/dingtalk
cd /data/prometheus/dingtalk
wget https://github.com/timonwong/prometheus-webhook-dingtalk/releases/download/v1.4.0/prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
wget -c https://github.com/timonwong/prometheus-webhook-dingtalk/releases/download/v1.4.0/prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
tar -vxzf prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
mv prometheus-webhook-dingtalk-1.4.0.linux-amd64 /usr/local/prometheus-webhook-dingtalk
cd /usr/local/prometheus-webhook-dingtalk
cd /usr/lib/systemd/system
vim prometheus-webhook-dingtalk.service
systemctl daemon-reload
systemctl enable prometheus-webhook-dingtalk
systemctl start prometheus-webhook-dingtalk.service
systemctl status prometheus-webhook-dingtalk
cd /data/prometheus/dingtalk/prometheus-webhook-dingtalk-1.4.0.linux-amd64
cd /opt
nohup ./prometheus-webhook-dingtalk --ding.profile=“ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129” 2>&1 1>prometheus-webhook-dingtalk.out &
cd /data/prometheus/dingtalk
ls
cd prometheus-webhook-dingtalk-1.4.0.linux-amd64.tar.gz
./prometheus-webhook-dingtalk --ding.profile=“ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129”
cd /usr/local
ls
cd /prometheus
cd /prometheus-wehook-dingtalk
cd /prometheus-webhook-dingtalk
cd /usr/local/prometheus-webhook-dingtalk
ls
cd /prometheus-webhook-dingtalk-1.4.0.linux-amd64
./prometheus-webhook-dingtalk --ding.profile=“ops_dingding=https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129”
netstat -tulnp|grep 8060
curl -H "Content-Type: application/json" -d '{"msgtype":"text","text":{"content":"prometheus alert test"}}' https://oapi.dingtalk.com/robot/send?access_token=703f3821e0c781acc1202a5a72709c84826b3f53b22fd037f71a27342012a129
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
systemctl status alertmanager
systemctl restart alertmanager
systemctl status alertmanager
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
curl http://localhost:8060/metrics
journalctl -u alertmanager -f
vim /etc/alertmanager/templates/dingding.tmpl
systemctl restart alertmanager
systemctl status alertmanager
sudo chmod 644 /etc/alertmanager/templates/dingding.tmpl
sudo systemctl restart alertmanager
systemctl status alertmanager
vim /etc/alertmanager/alertmanager.yml
vim config.yml
vim templates.tmpl
systemctl restart prometheus-webhook-dingtalk
systemctl restart alertmanager
systemctl status alertmanager
systemctl status prometheus-webhook-dingtalk
curl -X POST http://localhost:9093/api/v2/alerts -H 'Content-Type: application/json' -d '[{
  "labels": {
    "alertname": "TestAlert",
    "severity": "critical"
  },
  "annotations": {
    "description": "This is a test alert from Alertmanager",
    "summary": "Test alert"
  },
  "startsAt": "2024-07-25T14:45:00Z",
  "generatorURL": "http://localhost:9090/graph"
}]'
curl http://localhost:8060/metrics
systemctl status prometheus-webhook-dingtalk
journalctl -u prometheus-webhook-dingtalk -f
vim prometheus-webhook-dingtalk.yml
ls
vim config.yml
cd prometheus-webhook-dingtalk
cat config.yml
vim config.yml
cat /etc/alertmanager/alertmanager.yml
systemctl restart prometheus-webhook-dingtalk
systemctl status prometheus-erbhook-dingtalk
systemctl status prometheus-webhook-dingtalk
curl http://localhost:8060/metrics
curl -X POST http://localhost:8060/dingtalk/webhook/send -H 'Content-Type: application/json' -d '{
  "alerts": [
    {
      "status": "firing",
      "labels": {
        "alertname": "TestAlert",
        "severity": "critical"
      },
      "annotations": {
        "summary": "Test alert",
        "description": "This is a test alert from Alertmanager"
      },
      "startsAt": "2024-07-25T14:45:00Z",
      "generatorURL": "http://localhost:9090/graph"
    }
  ]
}'
journalctl -u prometheus-webhook-dingtalk -f
vim /usr/local/prometheus-webhook-dingtalk/config.example.yml
rm /usr/local/prometheus-webhook-dingtalk/config.example.yml
systemctl restart prometheus-webhook-dingtalk
systemctl status prometheus-webhook-dingtalk
journalctl -u prometheus-webhook-dingtalk -f
sudo vi /usr/lib/systemd/system/prometheus-webhook-dingtalk.service
sudo systemctl daemon-reload
sudo systemctl restart prometheus-webhook-dingtalk
systemctl status prometheus-webhook-dingtalk
journalctl -u prometheus-webhook-dingtalk -f
vim /usr/local/prometheus-webhook-dingtalk/config.yml
vim  /path/to/templates.tmpl
sudo vim  /path/to/templates.tmpl
ls
ls /etc/prometheus
ls /etc/prometheus/rules
ls
vim templates.tmpl
ls
cd ./
cd  /.
ls
cd prometheus-webhook-dingtalk
cd usr
ls
cd local
ls
cd prometheus-webhook-dingtalk
ls
vim config.yml
systemctl restart prometheus-webhook-dingtalk
systemctl status prometheus-webhook-dingtalk
journalctm -u prometheus-webhook-dingtalk -f
journalctl -u prometheus-webhook-dingtalk -f
vim config.yml
sudo systemctl restart prometheus-webhook-dingtalk
systemctl status prometheus-webhook-dingtalk
curl -X POST http://localhost:8060/dingtalk/webhook/send -H 'Content-Type: application/json' -d '{
  "alerts": [
    {
      "status": "firing",
      "labels": {
        "alertname": "TestAlert",
        "severity": "critical"
      },
      "annotations": {
        "summary": "Test alert",
        "description": "This is a test alert from Alertmanager"
      },
      "startsAt": "2024-07-25T14:45:00Z",
      "generatorURL": "http://localhost:9090/graph"
    }
  ]
}'
journalctl -u prometheus-webhook-dingtalk -f
vim /etc/alertmanager/alertmanager.yml
systemctl restart alertmanager
systemctl status alertmanager
curl -X POST http://localhost:8060/dingtalk/ops_dingding/send -H 'Content-Type: application/json' -d '{
  "alerts": [
    {
      "status": "firing",
      "labels": {
        "alertname": "TestAlert",
        "severity": "critical"
      },
      "annotations": {
        "summary": "Test alert",
        "description": "This is a test alert from Alertmanager"
      },
      "startsAt": "2024-07-25T14:45:00Z",
      "generatorURL": "http://localhost:9090/graph"
    }
  ]
}'
stress --cpu 6 --timeout 180&
top
systemctl status prometheus
ps -ef | grep node_exporter
stress --cpu 6 --timeout 180&
top
ls /opt/cloud_monitor/prometheus
ls /etc/prometheus
cat alert.rules
ls alert.rules
cd /etc/prometheus/rules
ls
cat alert.rules.yml
vim alert.rules.yml
systemctl restart alertmanager
systemctl restart prometheus
systemctl status alertmanager
systemctl status prometheus
curl -X POST http://localhost:9090/-/reload
promtool check rules alert.rules.yml
curl -X POST http://localhost:9090/-/reload
vim alert.rules.yml
promtool check rules alert.rules.yml
curl -X POST http://localhost:9090/-/reload
cd /opt/cloud_monitor
ls
cd node_exporter
ls
cd node_exporter-1.8.2.linux-amd64
ls
cd ./
cd ../
cd data
ls
cd ../
cat nohup.out
vim /etc/prometheus/prometheus.yml
cat /etc/prometheus/prometheus.yml
cat /etc/prometheus/alert.rules.yml
ls /opt/cloud_monitor/prometheus
ls /etc/ prometheus
ls /etc/prometheus
cd /etc/prometheus/rules
ls
cat alert.rules.yml
vim alert.rules.yml
vim /etc/prometheus/prometheus.yml
cat /etc/prometheus/rules/alert.rule.yml
cat /etc/prometheus/rules/alert.rules.yml
promtool check rules alert.rules.yml
curl -X POST http://localhost:9090/-/reload
sudo systemctl restart prometheus
sudo systemctl status prometheus
systemctl status backend
systemctl status node_exporter
journalctl -u backend -f
cd /opt/clou_monitor/backend
cd /opt/cloud_monitor/backend
ls
cat cloud_monitor.log
vim /etc/prometheus/prometheus.yml
sudo systemctl restart prometheus
sudo systemctl status prometheus
vim /opt/cloud_monitor/backend/app.py
vim /etc/prometheus/prometheus.yml
sudo systemctl restart prometheus
sudo systemctl status prometheus
cat /etc/prometheus/prometheus
cat /etc/prometheus/prometheus.yml
ss -lntp | grep -E '9100|5002|9093'
gunicorn -w 4 -b 0.0.0.0:8000 app:app
sudo systemctl restart prometheus
sudo systemctl restart alertmanager
sudo systemctl restart node_exporter
ss -lntp | grep 5002
# 假设你用的是 Python Flask exporter
export FLASK_APP=myapp.py
flask run --host=0.0.0.0 --port=5002 &
gunicorn -w 4 -b 0.0.0.0:5002 app:app
cat /etc/prometheus/rules/alert.rules.yml
cat /etc/prometheus/prometheus.yml
cat /etc/prometheus/rules/alert_rules.yml
vim /etc/prometheus/prometheus.yml
sudo chown prometheus:prometheus /etc/prometheus/rules/alert.rules.yml
sudo chmod 644 /etc/prometheus/rules/alert.rules.yml
sudo systemctl restart prometheus
sudo systemctl status prometheus
stress --cpu 6 --timeout 180&
top
cd /opt/cloud_monitor
ls
cd /etc/prometheus
ls
cd /etc/alertmanger
ls /etc
mkdir -p /opt/cloud_monitor/config
ls
cd rules
ls
ls /usr
ls /tmp
ls /local
ls /usr/local
sudo systemctl stop prometheus alertmanager
sudo cp -a /etc/prometheus/* /opt/cloud_monitor/config/prometheus/
cd /opt/cloud_monitor/config
mkdir -p prometheus
sudo cp -a /etc/prometheus/* /opt/cloud_monitor/config/prometheus/
sudo diff -r /etc/prometheus /opt/cloud_monitor/config/prometheus
mkdir alertmanager
sudo cp -a /etc/alertmanager/* /opt/cloud_monitor/config/alertmanager/
vim /etc/systemd/system/prometheus.service
vim /etc/systemd/system/alertmanager.service
sudo systemctl daemon-reload
sudo systemctl restart prometheus alertmanager
cd /etc
ls
ls /usr
ls /opt
systemctl start prometheus
cd /opt/cloud_monitor
ls
cd /confi
cd /config
ls
cd docker
ls
cd ../
ls
cd config
ls
cd /prometheus
cat prometheus
ls /prometheus
cd /alertmanager
cat /prometheus/prometheus.yml
cd /opt/cloud_monitor/config/prometheus
ls
vim alert.rules
vim prometheus.yml
sudo systemctl restart prometheus
sudo systemctl status prometheus
sudo journalctl -u prometheus -n 50 --no-pager
sudo vi /etc/systemd/system/prometheus.service
sudo systemctl daemon-reload
sudo systemctl restart prometheus
sudo systemctl status prometheus
ls /usr/local
ls /usr/local/prometheus-webhookk-dingtalk
ls /usr/local/etc
cd /etc
ls
ls /usr/local/prometheus-webhook-dingtalk/
sudo mv /usr/local/prometheus-webhook-dingtalk /opt/cloud_monitor/
sudo vi /etc/systemd/system/prometheus-webhook-dingtalk.service
sudo systemctl daemon-reload
sudo systemctl enable prometheus-webhook-dingtalk
sudo systemctl start  prometheus-webhook-dingtalk
systemctl daemon-reload
systemctl status prometheus-webhook-dingtalk
stress --cpu 6 --timeout 180 &
top
vim /opt/cloud_monitor/config/alertmanager.yml
ls /opt/cloud_monitor/config
ls /opt/cloud_monitor/config/alertmanager
cat /opt/cloud_monitor/config/alertmanager/alertmanager.yml
systemctl status alertmanager
journalctl -u alertmanager -f
sudo vi /etc/systemd/system/alertmanager.service
sudo systemctl daemon-reload
sudo systemctl restart alertmanager
systemctl status alertmanager
ls /opt/cloud_monitor/config/alertmanager
ls /opt/cloud_monitor/alertmanager
ls /opt/cloud_monitor/alertmanager/data
sudo vi /etc/systemd/system/alertmanager.service
ls /opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64
cat /opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager.yml
rm /opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanager.yml
rm /opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64/alertmanagersudo vi /etc/systemd/system/alertmanager.service
sudo vi /etc/systemd/system/alertmanager.service
sudo systemctl daemon-reload
sudo systemctl restart alertmanager
systemctl status alertmanager
stress --cpu 6 --timeout 180 &
top
curl -s 127.0.0.1:9100/metrics | grep node_cpu_seconds_total
stress --cpu 6 --timeout 180 &
cat /opt/cloud_monitor/config/prometheus/alert.rules
vim /opt/cloud_monitor/config/prometheus/alert.rules
curl -X POST http://localhost:9090/-/reload
stress --cpu 6 --timeout 180 &
curl 'http://localhost:9090/api/v1/query?query=100-(avg(rate(node_cpu_seconds_total{mode="idle"}[30s]))*100)'
curl 'http://localhost:9090/api/v1/query?query=100-(avg(rate(node_cpu_seconds_total%7Bmode%3D%22idle%22%7D%5B30s%5D))*100)'
vim /opt/cloud_monitor/config/promentheus/alert.rules
vim /opt/cloud_monitor/config/promentheus/rules/alert.rules
vim /opt/cloud_monitor/config/promentheus/rules/alert.rule
ls /opt/cloud_monitor/prometheus
ls /opt/cloud_monitor/alertmanager
ls /opt/cloud_monitor/config
ls /opt/cloud_monitor/config/alertmanager
ls /opt/cloud_monitor/config/prometheus
vim /opt/cloud_monitor/config/prometheus/alert.rules
curl -X POST http://localhost:9090/-/reload
stress --cpu 6 --timeout 180 &
vim /opt/cloud_monitor/config/prometheus/alert.rules
systemctl restart prometheus
stress --cpu 6 --timeout 180 &
systemctl status prometheus
vim /etc/systemd/system/prometheus.service
ls /usr/local/bin
sudo systemctl restart prometheus
systemctl status prometheus
sudo systemctl daemon-reload
sudo systemctl restart prometheus
systemctl status prometheus
journalctl -u alertmanager -f
journalctl -u prometheus -f
vim /opt/cloud_monitor/config/prometheus/alert.rules
sudo systemctl restart prometheus
systemctl status prometheus
ournalctl -u prometheus -f
journalctl -u prometheus -f
vim /opt/cloud_monitor/config/prometheus/alert.rules
sudo systemctl restart prometheus
systemctl status prometheus
stress --cpu 6 --timeout 180 &
mkdir -p /path/to/prometheus-alertmanager-dingtalk
cd /path/to/prometheus-alertmanager-dingtalk
ls /opt
ls /opt/config

ls /opt/cloud_monitor
ls /opt/cloud_monitor/prometheus-webhook-dingtalk
ls /opt/cloud_monitor/config
ls /opt/cloud_monitor/config/alertmanager
ls /opt/cloud_monitor/config/prometheus
cd ~
mkdir -p jingxiang
cd jingxiang
vim dockerfile-p
vim dockerfile-a
vim dockerfile-ding
vim docker-compose.yml
docker-compose up -d --build
mkdir -p prometheus alertmanager prometheus-webhook-dingtalk
cp /opt/cloud_monitor/prometheus-webhook-dingtalk/config.yml prometheus-webhook-dingtalk/
cp /opt/cloud_monitor/prometheus-webhook-dingtalk/templates.tmpl prometheus-webhook-dingtalk/
cp /opt/cloud_monitor/config/alertmanager/alertmanager.yml alertmanager/
cp /opt/cloud_monitor/config/prometheus/prometheus.yml prometheus/
cp /opt/cloud_monitor/config/prometheus/alert.rules.yml prometheus/
ls /opt/cloud_monitor/config/prometheus
cp /opt/cloud_monitor/config/prometheus/alert.rules. prometheus/
cp /opt/cloud_monitor/config/prometheus/alert.rules prometheus/
vim dockerfile-p
cd prometheus
tee Dockerfile <<-'EOF'
FROM prom/prometheus:latest

COPY prometheus.yml /etc/prometheus/prometheus.yml
COPY alert.rules.yml /etc/prometheus/rules/alert.rules.yml
EOF

cd ..
ls
rm {dockerfile-p,dockerfile-a,dockerfile-ding}
cd alertmanager
tee Dockerfile <<-'EOF'
FROM prom/alertmanager:latest

COPY alertmanager.yml /etc/alertmanager/alertmanager.yml
EOF

cd ..
cd prometheus-webhook-dingtalk
tee Dockerfile <<-'EOF'
FROM timonwong/prometheus-webhook-dingtalk:latest

COPY config.yml /etc/prometheus-webhook-dingtalk/config.yml
COPY templates.tmpl /etc/prometheus-webhook-dingtalk/templates.tmpl
EOF

cd ..
tee docker-compose.yml <<-'EOF'
version: '3'

services:
  prometheus:
    build:
      context: ./prometheus
    volumes:
      - ./prometheus/prometheus.yml:/etc/prometheus/prometheus.yml
      - ./prometheus/alert.rules.yml:/etc/prometheus/rules/alert.rules.yml
    ports:
      - "9090:9090"

  alertmanager:
    build:
      context: ./alertmanager
    volumes:
      - ./alertmanager/alertmanager.yml:/etc/alertmanager/alertmanager.yml
    ports:
      - "9093:9093"

  prometheus-webhook-dingtalk:
    build:
      context: ./prometheus-webhook-dingtalk
    volumes:
      - ./prometheus-webhook-dingtalk/config.yml:/etc/prometheus-webhook-dingtalk/config.yml
      - ./prometheus-webhook-dingtalk/templates.tmpl:/etc/prometheus-webhook-dingtalk/templates.tmpl
    ports:
      - "8060:8060"
EOF

docker-compose up -d --build
ping registry-1.docker.io
sudo mkdir -p /etc/docker
sudo tee /etc/docker/daemon.json <<-'EOF'
{
  "registry-mirrors": ["https://<your-mirror-address>"]
}
EOF

sudo systemctl daemon-reload
sudo systemctl restart docker
docker pull prom/prometheus:latest
docker pull prom/alertmanager:latest
docker pull timonwong/prometheus-webhook-dingtalk:latest
ls
pwd
cd /opt
ls
ls -f
cd /opt/cloud_monitor
ls
cat /config/prometheus/prometheus.yml
echo 'export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin' >> ~/.bashrc
source ~/.bashrc
cat /config/prometheus/prometheus.yml
ls
set +o history;
ssh-keygen -t ed25519 -C "1732606118@qq.com"
sudo yum install -y openssh-clients
echo 'export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin' >> ~/.bashrc
source ~/.bashrc
