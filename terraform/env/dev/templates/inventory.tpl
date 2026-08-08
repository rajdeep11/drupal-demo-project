[drupal_servers]
${ec2_public_ip}

[drupal_servers:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/Downloads/test-key-pair.pem
ansible_python_interpreter=/usr/bin/python3