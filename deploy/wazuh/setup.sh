#!/bin/bash
# Telecharge le deploiement officiel Wazuh et genere les certificats
set -e
cd "$(dirname "$0")"
sudo sysctl -w vm.max_map_count=262144
[ -d .wazuh-docker-src ] || git clone https://github.com/wazuh/wazuh-docker.git -b v4.14.1 --depth=1 .wazuh-docker-src
cd .wazuh-docker-src/single-node
docker compose -f generate-indexer-certs.yml run --rm generator
docker compose up -d
