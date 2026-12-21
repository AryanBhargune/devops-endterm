# Troubleshooting and Recovery

## Problem: Application Unavailable

A controlled failure was introduced by stopping the application service:

    sudo systemctl stop devops-app

When a request was sent to Nginx, the server returned:

    HTTP 502 Bad Gateway

## Diagnosis

The following commands were used:

    sudo systemctl status devops-app
    sudo systemctl is-active nginx
    sudo journalctl -u devops-app -n 20 --no-pager

The application service was inactive, while Nginx remained active.

## Resolution

The application service was restarted:

    sudo systemctl start devops-app

Its status was checked:

    sudo systemctl status devops-app

The health endpoint was tested:

    curl http://localhost/health

The application returned a healthy status.

## Learning

A 502 Bad Gateway error can occur when a reverse proxy cannot communicate with its backend application. Checking both the proxy and application services helps identify the cause.

## Git Merge Conflict Resolution

A merge conflict was deliberately created by modifying
docs/merge-conflict-demo.md differently in the main and
feature/conflict-demo branches.

When the feature branch was merged with main, Git detected
conflicting changes in the same file.

Resolution:
1. Opened the conflicting file.
2. Reviewed both versions.
3. Replaced the conflict markers with the final content.
4. Staged and committed the resolved file.
5. Merged the resolved feature branch into main.

The merge completed successfully.
