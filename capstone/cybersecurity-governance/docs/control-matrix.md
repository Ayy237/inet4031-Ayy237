# Final Security Control Matrix

| ID | Security Control | Evidence | Status |
|---|---|---|---|
| 1 | Secret scanning | gitleaks-before.json | Baseline Pass |
| 2 | Container security context | web-security-after.txt | Improved |
| 3 | CPU resource limits | security-policies.txt | Pass |
| 4 | Memory resource limits | security-policies.txt | Pass |
| 5 | Image tag security | kube-score-after.txt | Open |
| 6 | Database NetworkPolicy | networkpolicy-test.txt | Pass |
| 7 | Infrastructure security | checkov-before.txt | Review Required |
| 8 | Automated evidence collection | automated-evidence.txt | Pass |
| 9 | Non-root database execution | db-security-after.txt | Pass |
| 10 | Read-only root filesystem | kube-score-after.txt | Open |
| 11 | Privilege escalation prevention | web-security-after.txt | Web Pass |
| 12 | RBAC least privilege | rbac-test.txt | Pass for tested permissions |
| 13 | Container capability restrictions | web-security-after.txt | Web Pass |
| 14 | Ephemeral storage limits | kube-score-after.txt | Open |
| 15 | Application availability | automated-evidence.txt | Pass |
| 16 | Pod security audit and warning | security-policies.txt | Pass |
| 17 | Non-root web execution | web-security-after.txt | Pass |

## Remaining Risks

- Read-only root filesystems require additional compatibility testing.
- PostgreSQL uses non-root UID 999, which is below the kube-score recommendation.
- Ephemeral storage limits require further configuration.
- Image pull policies and image version pinning require review.
- Database NetworkPolicies were verified through runtime testing.
- Web NetworkPolicy coverage requires further review.
- Pod security audit and warning are enabled, but restricted enforcement is not enabled.
