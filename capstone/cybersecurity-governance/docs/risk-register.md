# Cybersecurity Governance Risk Register

Author: Abdullahi Yusuf

## Risk Assessment

Risk levels are qualitative estimates based on
likelihood and potential impact.

| ID | Risk | Impact | Initial Likelihood | Before Risk | Mitigation | Residual Likelihood | After Risk |
|---|---|---|---|---|---|---|---|
| R1 | Exposed credentials | High | Medium | High | Gitleaks scanning and Kubernetes Secrets | Low | Medium |
| R2 | Unauthorized database access | High | High | High | Database NetworkPolicies and connection testing | Low | Medium |
| R3 | Root container execution | High | High | High | Non-root database and web execution | Low | Medium |
| R4 | Resource exhaustion | High | Medium | High | CPU and memory requests and limits | Low | Medium |
| R5 | Excessive RBAC permissions | High | Medium | High | Least privilege and permission testing | Low | Medium |
| R6 | Container privilege escalation | High | Medium | High | Web privilege escalation disabled and capabilities dropped | Medium | High |
| R7 | Writable root filesystem | High | Medium | High | Identified through security scanning; compatibility testing pending | Medium | High |
| R8 | Unpinned container images | High | Medium | High | Identified through Kube-score; image pinning pending | Medium | High |
| R9 | Ephemeral storage exhaustion | Medium | Medium | Medium | Storage limits identified as a future improvement | Medium | Medium |
| R10 | Incomplete PodSecurity enforcement | High | Medium | High | Restricted audit and warning labels enabled | Medium | High |
| R11 | Application failure after VM restart | High | Medium | High | Controlled database and web deployment restarts; connectivity verified | Medium | High |

## Supporting Evidence

- control-matrix.md
- ../evidence/findings-summary.md
- ../evidence/rbac-test.txt
- ../evidence/networkpolicy-test.txt
- ../evidence/kube-score-after.txt
- ../evidence/security-policies.txt
- ../evidence/automated-evidence.txt

## Conclusion

Security improvements reduced several identified
risks while maintaining application functionality.
Remaining risks require additional testing and
remediation. Successful security checks do not
mean that every security risk has been eliminated.
