# Production patch image: the image production ran on ECS (built from 2dc864ae on 2025-02-20,
# copied unchanged into the Incubator's Azure registry), with one file replaced.
#
# backend/app/modules/deps.py carries the Cognito credential fallback from main (2c993428 and
# follow-ups): with COGNITO_ACCESS_ID/COGNITO_ACCESS_KEY empty, boto3 uses the default credential
# chain, which on Azure is the credential sidecar. Everything else -- the frontend bundle, the
# Python packages, the OS layers -- is byte-for-byte what production already runs.
#
# Used instead of app.Dockerfile because a full rebuild no longer works: .dockerignore excludes
# package-lock.json, so npm resolves the newest packages, and today's @types/node doesn't compile
# with this commit's TypeScript. See hackforla/incubator#321.
FROM hflaincubator.azurecr.io/home-unite-us/fullstack:2dc864ae50.20250220-172003

COPY ./backend/app/modules/deps.py /opt/huu/app/modules/deps.py
