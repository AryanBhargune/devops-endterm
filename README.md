# DevOps Server Monitor

## 1. Project Overview

DevOps Server Monitor is a Flask-based web application deployed on an Ubuntu Linux server. The project demonstrates server preparation, application deployment, reverse proxy configuration, security, monitoring, automation, and Git version control.

The application provides a homepage, application information endpoint, and health-check endpoint.

## 2. Technology Stack

- Operating System: Ubuntu 24.04 LTS
- Backend: Python and Flask
- Application Server: Gunicorn
- Web Server / Reverse Proxy: Nginx
- Process Management: systemd
- Security: SSH key authentication and UFW firewall
- Monitoring: Bash shell script
- Version Control: Git and GitHub

## 3. Architecture

```text
                 User / Web Browser
                         |
                         | HTTP Request
                         v
                    Nginx :80
                         |
                         | Reverse Proxy
                         v
                 Gunicorn :5000
                   (127.0.0.1)
                         |
                         v
                    Flask App
                         |
              -----------------------
              |          |          |
              v          v          v
              /        /health    /info
```

Gunicorn runs the Flask application as a background service managed by systemd. Nginx receives incoming HTTP requests and forwards them to Gunicorn through localhost.

## 4. Project Structure

```text
devops-endterm/
├── app/
│   ├── app.py
│   └── requirements.txt
├── config/
├── docs/
├── nginx/
│   └── devops-app
├── scripts/
│   └── monitor.sh
├── systemd/
│   └── devops-app.service
├── setup.sh
├── .gitignore
└── README.md
```

## 5. Server Configuration

A dedicated Linux service user named `devops` runs the application. Application files are stored under `/opt/devops-app`.

The systemd service manages the Gunicorn process and automatically restarts it if it fails.

Environment variables are stored separately in:

`/etc/devops-app/devops-app.env`

## 6. Deployment

The deployment uses:

- Python virtual environment for dependency isolation.
- Gunicorn as the production application server.
- systemd for background process management.
- Nginx as a reverse proxy.

The `setup.sh` script automates package installation, directory creation, application deployment, dependency installation, and service configuration.

To run the setup on a fresh Ubuntu server:

```bash
chmod +x setup.sh
sudo ./setup.sh
```

Review the SSH and firewall configuration before exposing the server to a network.

## 7. Security Configuration

- Dedicated non-login service user.
- SSH public-key authentication.
- Password-based SSH login disabled.
- Root SSH login disabled.
- UFW firewall configured to allow SSH (22), HTTP (80), and HTTPS (443).
- Gunicorn listens only on `127.0.0.1:5000`, not directly on the public network.
- Environment configuration is separated from application code.

Port 443 is allowed through the firewall for HTTPS traffic; TLS termination is not configured in this deployment.

## 8. Monitoring and Automation

The monitoring script is located at:

`scripts/monitor.sh`

It checks:

- Disk usage.
- Memory usage.
- CPU usage.
- Application health through `/health`.

The script records timestamped results and displays warnings when resource usage exceeds configured thresholds.

## 9. Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Application homepage |
| `/health` | Application health status |
| `/info` | Application information |

## 10. Troubleshooting

A failure was deliberately introduced by stopping the application service.

The Nginx server returned `502 Bad Gateway` because the Gunicorn application process was unavailable.

The issue was diagnosed using systemd status and logs. The application was restarted, and the `/health` endpoint returned a healthy response.

## 11. Git Workflow

The project uses Git for version control. Development work is organized into separate feature branches, merged into the main branch through pull requests, and documented through meaningful commits.

The final stable release is tagged `v1.0`.

## 12. Conclusion

This project demonstrates a basic production-style deployment workflow using Linux, Python, Nginx, Gunicorn, systemd, SSH, UFW, shell scripting, and Git. It provides a reproducible foundation for deploying and monitoring a web application.
