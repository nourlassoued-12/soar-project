# Intégration Wazuh vers Shuffle

À ajouter dans wazuh_manager.conf (remplacer WEBHOOK_ID, ne jamais publier la vraie valeur) :

    <integration>
      <name>shuffle</name>
      <hook_url>http://host.docker.internal:3001/api/v1/hooks/WEBHOOK_ID</hook_url>
      <rule_id>5712</rule_id>
      <alert_format>json</alert_format>
    </integration>

Puis redémarrer wazuh.manager. Si la configuration n'est pas recopiée, copier
/wazuh-config-mount/etc/ossec.conf vers /var/ossec/etc/ossec.conf et redémarrer.
Dans WF1, l'IP se lit avec $exec.all_fields.data.srcip
