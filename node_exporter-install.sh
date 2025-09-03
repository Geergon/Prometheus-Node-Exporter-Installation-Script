#!/bin/bash

NODE_EXPORTER_VERSION="1.9.1"

if [ "$EUID" -ne 0 ] || [ -z "$SUDO_USER" ]; then
  echo "Please run this script with 'sudo'"
  exit 1
fi

cd /tmp || exit
wget https://github.com/prometheus/node_exporter/releases/download/v"$NODE_EXPORTER_VERSION"/node_exporter-"$NODE_EXPORTER_VERSION".linux-amd64.tar.gz
tar -xf node_exporter-"$NODE_EXPORTER_VERSION".linux-amd64.tar.gz
cd node_exporter-"$NODE_EXPORTER_VERSION".linux-amd64 || exit

mv node_exporter /usr/bin/
rm -rf /tmp/node*

useradd -rs /bin/false node_exporter
chown node_exporter:node_exporter /usr/bin/node_exporter

cat <<EOF >/etc/systemd/system/node_exporter.service
[Unit]
Description=Prometheus Node Exporter
After=network.target

[Service]
User=node_exporter
Group=node_exporter
Type=simple
Restart=on-failure
ExecStart=/usr/bin/node_exporter

[Install]
WantedBy=multi-user.target
EOF

getenforce && semanage fcontext -a -t bin_t "/usr/bin/prometheus" && restorecon -Rv /usr/bin/prometheus

firewall-cmd --permanent --zone=public --add-port=9100/tcp
firewall-cmd --reload

systemctl daemon-reload
systemctl enable --now node_exporter.service
systemctl status node_exporter --no-pager
node_exporter --version
