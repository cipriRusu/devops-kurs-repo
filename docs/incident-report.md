# Incident report (Currently placeholders, WIP)

## Timeline
- 09:12 Pushed a3f9c21, "feat: add stats page"
- 09:15 Pipeline green. The smoke test asked /health and got 200
- 09:31 Noticed: a classmate wrote that the short links answer 500
- 09:36 Mitigated: reverted a3f9c21 and pushed
- 09:40 Pipeline green, the short links answer 200 again
- 10:05 Fixed: the stats page reads the links correctly, pushed as b7e2d04

Users were affected for 28 minutes, 19 of them before anyone noticed.

## Cause
The stats page read `link.code` on a link that could be missing. The log in App Service showed
"TypeError: Cannot read properties of undefined (reading 'code')" on every call to /links.
The pipeline let it through because the smoke test only asks /health, which still answered 200.

## What I am doing about it
- The smoke test also asks for a known link. Done, commit c41a9e0.
- A test for the stats page with an empty list of links. Done.

## AI support
I gave it the log line. It suggested a missing check for an empty value, which was right. It also
suggested that the app had run out of memory, which was wrong: the log showed the same TypeError
on every call, and nothing about memory.