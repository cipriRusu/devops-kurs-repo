# Incident report (Currently placeholders, WIP)

## Timeline

> Given that the application has never actually run in production, the described timeline is semi-fictional. The case itself is not and I have personally spent time figuring out the solution

- 17:30 Cleaned up "main:production" environment and preparing the environment for next module [Cleaned run](https://github.com/cipriRusu/devops-kurs-repo/actions/runs/40899506820) 
- 18:00 After cleaning up all the resources and running all the cleanup scripts, Azure logins have been constantly failing
- 18:20 After retriggering the run several times I created several PRs to retrigger logins and the pipeline several times and checked out the logs
- 18:45 Constantly encountering the same error related to the subject not being found: subject claim - `:environment:production`
- 19:00 After reviewing the steps thoroughly I've noticed that an empty `production` enviornment was being recreated every time it was removed.
- 19:15 The cause has been confirmed by the extra pipeline step which was searching/creating the production environment
- 19:30 Created the PR to fix the issue and update the existing pipeline [Updated PR](https://github.com/cipriRusu/devops-kurs-repo/pull/49/changes)
- 19:40 Upcoming builds/runs worked without issues.

Users were affected for N/A minutes, N/A of them before anyone noticed.

## Cause
Every deployment contained the same error, which hinted the solution but in a different way:

> `Error: AADSTS700213: No matching federated identity record found for presented assertion subject 'xxxxxxxxxxxxxxxxx:environment:production'. Check your federated identity credential Subject, Audience and Issuer against the presented assertion. https://learn.microsoft.com/entra/workload-id/workload-identity-federation Trace ID: xxxxxxxxxxxxxxxxxxx`

The federated identity didn't find the specific `environment:production` despite cleaning up the repository properly. As long as the environment is required by the pipeline itself, like:

```yaml
deploy:
    name: Deploy
    needs: build-and-test
    environment: production
    runs-on: ubuntu-latest
```
After removing the environment requirement from the pipeline, the automated creation of the environment dissapeared and the federated credential already present in Azure became valid again.

## What I am doing about it
- Retriggered the run several time to exclude a faulty run and made sure the run is idempotent.
- Created several runs to make sure different code changes trigger a same error [Test run](https://github.com/cipriRusu/devops-kurs-repo/actions/runs/43462810350)

## AI support
After providing the specific Azure login error (provided above) the suggestion was valid but also predictable given the context: Recreating the production environment
and providing all the necessary values would fix the issue. But given our situation, the pipeline update was simpler and much more quicker.