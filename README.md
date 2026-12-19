## Mail Managment
```bash
# Add email account
sudo docker compose exec mailserver setup email add maks@darktree.net

# List accounts
sudo docker compose exec mailserver setup email list

# Change password
sudo docker compose exec mailserver setup email update maks@darktree.net
```

## Docker Managment
```bash
# Update with minimal downtime
sudo docker compose build && sudo docker compose up -d

# Stop running containers
sudo docker compose down

# Show running containers
sudo docker compose ps
```
