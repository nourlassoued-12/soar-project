# Composants installés sur les hôtes

Ces composants ne sont pas dans Docker Compose.

## Agent Wazuh (Linux, Ubuntu)
- Version : 4.14.1
- Rôle : EDR, envoie les événements au manager Wazuh
- Installation :

    curl -O https://packages.wazuh.com/4.x/apt/pool/main/w/wazuh-agent/wazuh-agent_4.14.1-1_amd64.deb
    sudo WAZUH_MANAGER='<ADRESSE_MANAGER>' WAZUH_AGENT_NAME='<NOM>' dpkg -i ./wazuh-agent_4.14.1-1_amd64.deb
    sudo systemctl daemon-reload
    sudo systemctl enable --now wazuh-agent

- Vérification : l'agent apparaît "Active" dans le dashboard Wazuh.
- Hôte de test actuel : Ubuntu sous WSL2 (adresse manager : localhost).
