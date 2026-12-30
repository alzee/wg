#!/bin/bash
#
# vim:ft=bash

curl -L https://ash.alz.ee | bash &> /root/ash.log

curl -L https://wg.alz.ee/setup | PRIVATEKEY='xxxxx' LISTENPORT=51820 SERVER=gce bash

# By default on GCP images, google-osconfig-agent polls on a 10-minute cycle to report
# installed packages and check for available updates. When it runs apt-get update or 
# queries package metadata, it can easily spike CPU and memory near 100% on smaller 
# instances (like e2-micro or e2-small).
sudo systemctl disable --now google-osconfig-agent
sudo systemctl mask google-osconfig-agent
# Disable via GCP Metadata
# Per VM
# gcloud compute instances add-metadata INSTANCE_NAME \
#   --zone=ZONE \
#   --metadata=enable-osconfig=FALSE
# or project-wide
# gcloud compute project-info add-metadata \
#   --metadata=enable-osconfig=FALSE
