# Runbook

A URL shortener application running in Azure App Service, specifically as asp-waypoint-crusu. In this specific
version it uses the school account subscription and all the resources are located in the premade "CiprianRusu" resource group.

Application's manual - [Waypoint Manual](waypoint.md)

Application's hyperlink - https://app-waypoint-crusu.azurewebsites.net

## Deploy

<How a change goes from your computer to Azure. The commands, in order, and how you see that it worked.>
Changes reach the application through PR's open on the `main` branch. A green run which ensures a basic
level of code quality and functionality can be merged and will get automatically deployed.

A valid deployment with new changes can be noticed first through the smoke test:

`https://app-waypoint-crusu.azurewebsites.net/health` includes the currently active version of the application,
the Commit ID showing the specific deployed version.


## Roll back

<What you do when a deploy breaks the app. The commands, in order, and how you see that the previous
version is back.>
A rollback can be done by running any of the valid previous green deployments in the **Actions** tab. A triggered
rerun will show the new version in the `/health` endpoint response. 

## Logs

<Where the logs are, and how to open them.>
The application logs can be found in the Azure portal, either in the Log Stream of app-waypoint-crusu/asp-waypoint-crusu

## Last tested

2026-12-11: Deployed by triggering the last valid green deployment starting with only a valid identity.

## Evidence

<The date you rolled back, how you did it, and what `/health` showed afterwards.>