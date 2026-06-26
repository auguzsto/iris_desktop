server-up:
	@docker compose -f server/docker-compose.yml up --build -d
	@docker exec iris-server-desktop bash /tmp/init.sh 

server-down:
	@docker compose -f server/docker-compose.yml down