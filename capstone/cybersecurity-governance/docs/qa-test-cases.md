# Lab 11 - Security QA Test Cases

| Test ID | Test Case | Expected Result | Status |
|---|---|---|---|
| QA-01 | Run Gitleaks | Scan repository for exposed secrets | Pass |
| QA-02 | Run Trivy | Identify Kubernetes security issues | Pass |
| QA-03 | Run kube-score | Identify configuration weaknesses | Pass |
| QA-04 | Run Checkov | Produce infrastructure security findings | Pass |
| QA-05 | Verify evidence files | All baseline reports are saved | Pass |
| QA-06 | Verify CI checks | Required GitHub checks pass | Pass |

## Results

- Gitleaks scanned 66 commits and found no leaks.
- Trivy identified security configuration issues.
- kube-score identified missing security settings.
- Checkov reported 58 passed and 31 failed checks.
- GitHub PR #23 passed its required checks.

Note: Pass means the test was executed and produced
the expected report, not that the system is free of
security vulnerabilities.

## Final Security Validation

| Test ID | Test Case | Actual Result | Status |
|---|---|---|---|
| QA-07 | Database non-root execution | UID 999 | Pass |
| QA-08 | Web non-root execution | UID 10001 | Pass |
| QA-09 | Authorized database connection | Connection successful | Pass |
| QA-10 | Unauthorized database connection | Exit code 1 | Pass |
| QA-11 | PostgreSQL exporter | pg_up 1 | Pass |
| QA-12 | Default account access to secrets | Denied | Pass |
| QA-13 | Default account deletion of pods | Denied | Pass |
| QA-14 | Default account creation of deployments | Denied | Pass |
| QA-15 | Application health | HTTP 200 | Pass |
| QA-16 | Automated evidence collection | Report generated | Pass |
| QA-17 | Pod security audit and warning | Labels configured | Pass |
| QA-18 | Database health | Accepting connections | Pass |
| QA-19 | Clean environment rebuild | Not yet verified | Pending |
