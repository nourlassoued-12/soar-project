#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[ -d .shuffle-src ] || git clone https://github.com/Shuffle/Shuffle .shuffle-src
cd .shuffle-src
git checkout -q 9d11d6940e2507319a1340e5281e85ee25382bdb -- docker-compose.yml .env
sed -i 's|- 9200:9200|- "127.0.0.1:9201:9200"|' docker-compose.yml
sed -i 's|- SHUFFLE_SWARM_CONFIG=run|#&|' docker-compose.yml
mkdir -p shuffle-database
sudo chown -R 1000:1000 shuffle-database
docker compose up -d
