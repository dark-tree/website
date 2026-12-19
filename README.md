## Mail Managment
```bash
# Add email account
sudo docker compose exec mailserver setup email add <address>

# List accounts
sudo docker compose exec mailserver setup email list

# Change password
sudo docker compose exec mailserver setup email update <address>
```

## Docker Managment
```bash
# Update with minimal downtime
sudo docker compose build && sudo docker compose up -d

# Stop running containers
sudo docker compose down

# Show running containers
sudo docker compose ps

# Enter a specific container
sudo docker exec -it <container> /bin/bash
```
