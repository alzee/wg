#!/bin/bash
#
# vim:ft=bash

curl -L https://ash.alz.ee | bash &> /root/ash.log

curl -L https://wg.alz.ee/setup | PRIVATEKEY='xxxxx' LISTENPORT=51820 SERVER=gce bash
