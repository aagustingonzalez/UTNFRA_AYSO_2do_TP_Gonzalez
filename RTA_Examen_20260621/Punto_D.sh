#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202406/ansible || exit 1

ansible-playbook -i inventory/hosts playbook.yml
