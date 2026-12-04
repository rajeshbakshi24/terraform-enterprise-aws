# Operations

## Before a change

1. Confirm the intended environment and scope.
2. Run local tests and review the CI results.
3. Record the previous known-good revision.

## During a change

Observe health signals and logs. Stop the rollout if error rates rise or dependencies fail.

## Recovery

Use the last validated revision; for infrastructure, review the reverse change in a new plan rather than blindly reverting state. Verify health and document the incident.

## Evidence

Record timestamps, test results and measured outcomes. Terraform AWS Network Foundation is a sample project; it does not claim a production deployment.
