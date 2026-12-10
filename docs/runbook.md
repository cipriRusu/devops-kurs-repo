# Runbook

A URL shortener application running in Azure App Service as asp-waypoint-crusu. In this specific
version it uses the school account subscription and all the resources are located in the premade "CiprianRusu" resource group.

Application's manual - [Waypoint manual](waypoint.md)

Application's hyperlink - [Waypoint link](https://app-waypoint-crusu.azurewebsites.net)

## Deploy

Changes reach the application through PR's open on the `main` branch. A green run which ensures a basic
level of code quality and functionality can be merged and will get automatically deployed.

[https://app-waypoint-crusu.azurewebsites.net/health](https://app-waypoint-crusu.azurewebsites.net/health) includes the currently active version of the application,
the Commit ID showing the currently deployed version.


## Roll back

A rollback can be done by running any of the valid previous green deployments in the **Actions** tab. 
A triggered rerun will show the new version in the `/health` endpoint response.

## Logs

The application logs can be found in the Azure portal, either in the **Log Stream** of 

app-waypoint-crusu -> Log Stream example:

| | | | |
|---|---|---|---|
|21:35:49.042|	Application	Info|	app-waypoint-crusu| GET /health 304|
|21:37:35.174|	Application	Info|	app-waypoint-crusu| GET / 200|
|21:37:42.686|	Application	Info|	app-waypoint-crusu| GET /health 304|

Or in the Observability Log module stream which tracks the logs and allows for **KQL Querying** (Query projection example):

| | | | | | |
|---|---|---|---|---|---|
|12/10/2026, 2:34:37.206 PM| GET | /health | 80 | app-waypoint-crusu.azurewebsites.net | 503 |
|12/10/2026, 9:37:35.175 PM| GET | /       | 80 | app-waypoint-crusu.azurewebsites.net | 200 |


## Last tested

2026-12-10: Deployed by triggering the last valid green deployment starting with only a valid identity.

[Last valid deployment](https://github.com/cipriRusu/devops-kurs-repo/actions/runs/48573876864)
returns a valid response:

```json
{
  "status": "healthy",
  "version": "1.0.0",
  "commit": "ca77edcee7c072b88903ca0e8a58e9419b8bd002"
}
```

## Evidence

Earlier valid deployment [Previous version rollback](https://github.com/cipriRusu/devops-kurs-repo/actions/runs/44297440711)

2026-12-10: Deployed an earlier version (green deployment) which returned a valid earlier version, `/health` returning:

```json
{
  "status": "healthy",
  "version": "1.0.0",
  "commit": "03e778872027db4ecb9c0e5d8082aed958905b37"
}
```