# Operations Runbook

## 1. Service Management

The application runs as a systemd service under the dedicated `devops` user.

Check application status:

    sudo systemctl status devops-app

Start the application:

    sudo systemctl start devops-app

Stop the application:

    sudo systemctl stop devops-app

Restart the application:

    sudo systemctl restart devops-app

## 2. Nginx Management

Check Nginx status:

    sudo systemctl status nginx

Validate Nginx configuration:

    sudo nginx -t

Reload Nginx:

    sudo systemctl reload nginx

## 3. Application Health

Check the application health endpoint:

    curl http://localhost/health

A healthy application should return HTTP 200.

## 4. Resource Monitoring

Run the monitoring script:

    sudo /opt/devops-app/scripts/monitor.sh

The script checks CPU, memory, disk usage, and application health.

## 5. View Monitoring Logs

    sudo tail -n 20 /var/log/devops-app/monitor.log

## 6. Troubleshooting

If the application is unavailable:

1. Check the application service.
2. Check the Nginx service.
3. Review application logs using journalctl.
4. Restart the application if necessary.
5. Verify the health endpoint again.

Example:

    sudo journalctl -u devops-app -n 30 --no-pager
