# Deployment Verification Checklist

## Application
- [ ] Flask application files are present.
- [ ] Python virtual environment is configured.
- [ ] Required Python packages are installed.
- [ ] Environment variables are loaded securely.

## Services
- [ ] Gunicorn systemd service is active.
- [ ] Nginx service is active.
- [ ] Nginx reverse proxy is configured.
- [ ] Application responds through HTTP.

## Security
- [ ] Application runs under the dedicated service user.
- [ ] SSH key authentication is verified.
- [ ] UFW allows only required network ports.
- [ ] Application port is not publicly exposed.

## Monitoring
- [ ] Monitoring script executes successfully.
- [ ] CPU, memory and disk usage are recorded.
- [ ] Application health endpoint is checked.
- [ ] Timestamped logs are generated.
