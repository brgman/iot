#!/bin/sh
set -eu

SERVER_IP="192.168.56.110"

if ! command -v curl >/dev/null 2>&1; then
    apt-get update -y
    apt-get install -y curl
fi

curl -sfL https://get.k3s.io | \
    INSTALL_K3S_EXEC="server \
        --node-ip=${SERVER_IP} \
        --advertise-address=${SERVER_IP} \
        --tls-san=${SERVER_IP} \
        --flannel-iface=eth1 \
        --write-kubeconfig-mode=644" \
    sh -

while [ ! -s /var/lib/rancher/k3s/server/node-token ]; do
    sleep 2
done

mkdir -p /vagrant/confs
cp /var/lib/rancher/k3s/server/node-token /vagrant/confs/node-token
