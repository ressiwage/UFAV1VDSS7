docker compose down -v

docker rm -f $(docker ps -aq) 2>/dev/null

docker rmi -f $(docker images -q) 2>/dev/null

docker volume rm $(docker volume ls -q) 2>/dev/null

docker builder prune -af

docker system prune -af --volumes