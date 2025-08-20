#!/bin/bash
SIEM_IP=$1
sudo apt-get update
sudo apt-get install -y suricata
sudo sed -i 's/json-log: yes/json-log: no/' /etc/suricata/suricata.yaml
sudo sed -i 's/fast.log/eve.json/' /etc/suricata/suricata.yaml
sudo sed -i 's/outputs/outputs\n    - elasticsearch:\n        hosts:\n          - '"$SIEM_IP"':9200/' /etc/suricata/suricata.yaml
sudo suricata-update
sudo systemctl enable suricata
sudo systemctl start suricata
