server-up:
	@docker compose -f server/docker-compose.yml up -d
	@docker exec -it iris-server-desktop iris session IRIS -U USER "##class(%SYSTEM.OBJ).LoadDir(\"/home/iris/src\",\"ck\",,1)"

server-down:
	@docker compose -f server/docker-compose.yml down