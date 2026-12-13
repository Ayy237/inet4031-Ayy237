# Lab 11 - Initial Security Findings

## Trivy
- Baseline security scan completed.
- HIGH finding KSV-0118 identified.
- File: week-4/web-deployment.yaml
- Issue: Default security context may allow root privileges.

## Gitleaks
- 66 commits scanned.
- No secrets detected.
- Results saved in gitleaks-before.json.

## kube-score
- Kubernetes configuration scanned.
- Critical findings include:
  - Missing resource requests and limits.
  - Missing container security context.
  - Use of latest image tag.
  - Missing matching NetworkPolicy.

## Checkov
- Terraform/OpenTofu configuration scanned.
- Passed checks: 58
- Failed checks: 31
- Skipped checks: 0

## Next Steps
1. Review high-risk configuration findings.
2. Identify fixes that can be implemented safely.
3. Run security scans again after changes.
4. Document remaining risks and supporting evidence.

## Final Security Results

- Database and web containers are configured to run as non-root.
- Web container privilege escalation is disabled.
- Web container Linux capabilities are dropped.
- CPU and memory requests and limits are configured.
- Database network access is restricted through NetworkPolicies.
- Unauthorized database connection testing failed as expected.
- RBAC tests denied the three tested privileged operations.
- PostgreSQL monitoring returned pg_up 1.
- Application health returned HTTP 200.
- Automated evidence collection completed successfully.
- Restricted pod security audit and warning labels are configured.

## Final Scan Results

Trivy reported zero misconfigurations in the exported final
deployment manifests.

Kube-score reported nine critical check entries in the final
deployment scan. Remaining findings include image pull policies,
low database UID/GID, writable root filesystems, ephemeral
storage limits, and NetworkPolicy coverage.

The baseline and final scan scopes differ, so the results
cannot be treated as a direct numerical reduction in findings.
The final deployment-only scan did not include the existing
NetworkPolicy manifests.

## Conclusion

The application remains operational after security hardening.
Several security controls were improved and verified through
runtime testing. Remaining findings require further remediation
and compatibility testing.

## Final CI Security Gate Verification

The initial GitHub security gate identified four missing CPU
and memory resource checks in the PostgreSQL exporter.

The exporter configuration was updated with:
- CPU request: 50m
- CPU limit: 250m
- Memory request: 64Mi
- Memory limit: 128Mi

The changes were applied successfully using OpenTofu.
All three application workloads were running and ready.
The final OpenTofu plan reported no changes.

All four GitHub CI checks passed on pull request #25
after the exporter fix.

The earlier Trivy and Kube-score results represent scans
performed before this final exporter adjustment. Passing
the targeted CI security gate does not mean all broader
security findings have been resolved.
