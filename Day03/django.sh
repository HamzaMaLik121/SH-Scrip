#!/bin/bash

clone_code(){
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

install_requirement(){
	sudo apt-get update
	sudo apt-get install -y nginx docker.io docker-compose-v2

}

required_restart_permission(){
	#sudo systemctl enable nginx
	#sudo systemctl enable docker
	sudo chown "$USER" /var/run/docker.sock
}
deploy(){
	docker build -t notes-app .
	docker compose up -d
}

echo "code deployed successfully"
if ! clone_code; then 
	echo "the code already exists"
	cd django-notes-app
fi
if ! install_requirement; then
	echo "installed failed"
	exit 1
fi
if ! required_restart_permission; then
	echo "permission denied"
	exit 1
fi
if ! deploy; then
	echo "deploy failed"
	exit 1
fi
