# DevOps Monitor

## Project Overview
A Flask-based DevOps application for monitoring server health, resource usage, and deployment status through a centralized dashboard.

## Architecture
1. Client sends an HTTP request.
2. Nginx listens on port 80.
3. Nginx forwards requests to Gunicorn at 127.0.0.1:8000.
4. Gunicorn runs Flask using three workers.
5. Flask responds to the client.

## Project Structure
- app/: Flask application
- scripts/: Monitoring script
- config/: Configuration files
- docs/: Documentation
- setup.sh: Automated deployment
- requirements.txt: Python dependencies

## Endpoints
- / : Application homepage
- /health : JSON health-check endpoint

## Deployment
Run `chmod +x setup.sh` and then `sudo ./setup.sh` on a compatible Ubuntu environment.

The setup script installs dependencies, creates a dedicated service user, configures Gunicorn and sets up Nginx.

## Monitoring
Run `sudo bash scripts/monitor.sh`.

The script checks CPU, memory, disk usage and application health. It records timestamped reports and warns when resource usage exceeds 80%.

## Environment Configuration
`APP_NAME` is configured in `/etc/default/devops-monitor`.

## Network and Security
Nginx listens on HTTP port 80 and forwards requests to Gunicorn on localhost port 8000. SSH key authentication and firewall rules were tested separately in Oracle VirtualBox Ubuntu.

## Troubleshooting
The application was deliberately stopped to demonstrate an Nginx 502 Bad Gateway response. Restarting the systemd service restored application health.

## Testing
The deployment was tested using curl, systemctl, ss, ping and dig in WSL Ubuntu. SSH and firewall configuration were tested in Oracle VirtualBox Ubuntu.

## Version
Initial project version: 1.0
