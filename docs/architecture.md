# DevOps Monitor - System Architecture

## Overview
The DevOps Monitor application is a Flask-based web application deployed on Ubuntu using Gunicorn and Nginx.

## Architecture Components

1. **Client:** Sends HTTP requests using a web browser or curl.
2. **Nginx:** Receives requests on port 80 and acts as a reverse proxy.
3. **Gunicorn:** Runs the Flask application on 127.0.0.1:8000.
4. **Flask Application:** Provides the home page and health-check endpoint.
5. **Environment Configuration:** Stores application settings outside the source code.
6. **Systemd:** Manages the application as a background service.
7. **Monitoring Script:** Checks CPU, memory, disk usage and application health.

## Request Flow

Client -> Nginx -> Gunicorn -> Flask Application

The Flask application sends its response back through Gunicorn and Nginx to the client.

## Deployment and Monitoring

The application runs under a dedicated service account named `devopsapp`. Systemd manages the service, while the monitoring script records system metrics and health-check results in a log file.
