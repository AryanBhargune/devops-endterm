# System Architecture

## Overview

The application is deployed on Ubuntu 24.04 using Flask, Gunicorn, Nginx, and systemd.

## Request Flow

1. A user sends an HTTP request from a browser.
2. The request reaches the Ubuntu server through its network interface.
3. Nginx listens on port 80.
4. Nginx forwards the request to Gunicorn at 127.0.0.1:5000.
5. Gunicorn passes the request to the Flask application.
6. Flask processes the request and returns a response.
7. The response travels back through Gunicorn and Nginx to the browser.

## Components

| Component | Responsibility |
|---|---|
| Ubuntu | Host operating system |
| Flask | Application logic |
| Gunicorn | Python application server |
| Nginx | HTTP server and reverse proxy |
| systemd | Background process management |
| SSH | Secure remote administration |
| UFW | Firewall management |
| Bash | Monitoring and setup automation |
| Git | Version control |

## Network Ports

| Port | Service | Purpose |
|---|---|---|
| 22 | SSH | Secure administration |
| 80 | HTTP | Web traffic |
| 443 | HTTPS | Reserved for secure web traffic |
| 5000 | Gunicorn | Internal application traffic only |

Gunicorn listens on localhost, so external clients access the application through Nginx rather than connecting directly to port 5000.
