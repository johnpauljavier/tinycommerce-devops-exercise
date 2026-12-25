Incident Response: Intermittent Nginx Health Check Failures

Scenario

At approximately 2:00 AM, monitoring alerts report intermittent failures of the Nginx health checks for the TinyCommerce application. My priority would be to determine the customer impact, identify the failing component, and restore service safely while preserving enough evidence for root cause analysis.

Detection and Initial Assessment

I would acknowledge the alert and review the monitoring dashboard to establish when the failures started, how frequently they occur, and whether they affect one instance or the entire application. I would check whether customers are experiencing failed requests or increased response times.

I would also review available metrics, including CPU, memory, disk usage, network activity, and application availability. This helps distinguish an Nginx problem from an underlying host or application issue.

First Three Actions

1. Assess impact and establish the scope.

I would verify the health-check failures from the monitoring system and, where possible, test the application endpoint independently. I would determine whether Nginx is unavailable, returning errors, or responding while its upstream application is failing. I would record the incident start time and notify the appropriate team if customer impact is confirmed.

2. Investigate Nginx, the application, and host health.

I would inspect the Nginx service and recent logs:

sudo systemctl status nginx
sudo journalctl -u nginx --since "30 minutes ago"
sudo nginx -t
curl -I http://localhost

I would also inspect the application service, its logs, and relevant system resources. I would look for connection errors, upstream timeouts, configuration problems, resource exhaustion, or unexpected process restarts. I would avoid restarting services before collecting relevant evidence.

3. Apply the safest recovery action.

Based on the findings, I would address the identified failure. For example, if the application process has stopped, I would restore it and verify that Nginx can reach its upstream service. If an invalid Nginx configuration is responsible, I would correct it and validate it before reloading Nginx. I would avoid unnecessary changes and follow the established rollback procedure if a recent deployment caused the issue.

Recovery and Verification

After mitigation, I would verify the Nginx service status, test the local health endpoint, and confirm that external health checks are consistently passing. I would monitor error rates, response times, and application availability to ensure the recovery is stable rather than temporary.

Communication and Follow-up

I would provide concise incident updates describing the impact, investigation findings, mitigation, and current service status. Once resolved, I would document the timeline, confirmed root cause, recovery actions, and lessons learned. Follow-up improvements could include better alert thresholds, monitoring of Nginx upstream health, resource-capacity checks, and deployment safeguards to reduce the likelihood of recurrence.
