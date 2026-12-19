#!/bin/bash
cd ~/proj1
git pull
docker build -t ifeelyourighthereinmymeowmeow/proj1:v1 .
docker run --name proj1 -p 3500:80 -d ifeelyourighthereinmymeowmeow/proj1:v1
sleep 2
curl -f localhost:3500
if [ $? -eq 0 ]
then
	echo "test passed"
	docker stop proj1
	docker rm proj1
	docker push ifeelyourighthereinmymeowmeow/proj1:v1
	kubectl set image deployment proj1 project1=ifeelyourighthereinmymeowmeow/proj1:v1
else
	echo "test failed"
fi 
