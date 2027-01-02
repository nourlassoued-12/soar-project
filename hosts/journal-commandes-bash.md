# Journalisation des commandes (hôte WSL surveillé)

Dans le shell surveillé :

    export PROMPT_COMMAND='logger -t cmdlog -- "$(history 1 | sed "s/^ *[0-9]* *//")"'

Règle Wazuh : deploy/wazuh/local_rules.xml (id 100100), à ajouter à /var/ossec/etc/rules/local_rules.xml.

Intégration vers n8n, dans wazuh_manager.conf :

    <integration>
      <name>shuffle</name>
      <hook_url>http://host.docker.internal:5678/webhook/wazuh-wf2</hook_url>
      <rule_id>100100</rule_id>
      <alert_format>json</alert_format>
    </integration>
