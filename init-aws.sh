#!/bin/bash
#
# vim:ft=bash

curl -L https://ash.alz.ee | DEFAULT_USER=admin bash &> /root/ash.log

curl -L https://wg.alz.ee/setup | PRIVATEKEY='xxxxx' LISTENPORT=51820 SERVER=z bash
