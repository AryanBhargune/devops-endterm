# API Reference

## Base URL

The application is accessed through the Nginx web server:

http://localhost

## Available Endpoints

### 1. Homepage
- Route: /
- Method: GET
- Purpose: Displays the application homepage.

### 2. Health Check
- Route: /health
- Method: GET
- Purpose: Checks whether the application is responding.
- Expected response: HTTP 200 with a healthy status.

### 3. Application Information
- Route: /info
- Method: GET
- Purpose: Returns application version, environment, hostname, and framework.

## Testing

Use curl to test the endpoints:

    curl http://localhost/
    curl http://localhost/health
    curl http://localhost/info
