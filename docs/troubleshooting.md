# Troubleshooting Report

## Issue: Nginx Returned 502 Bad Gateway

### Symptom
The application health endpoint returned a 502 Bad Gateway response when accessed through Nginx.

### Investigation
The Gunicorn application service was stopped. Nginx was still running but could not connect to the backend application at 127.0.0.1:8000.

### Resolution
The application service was restarted using systemd:

`sudo systemctl restart devops-monitor`

### Verification
The health endpoint was tested again:

`curl http://127.0.0.1/health`

The application returned a healthy status in JSON format.

## Lesson Learned
Nginx depends on the backend Gunicorn service. Monitoring service status and checking application health help identify deployment failures.
